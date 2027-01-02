// SOL-01: the check-in timer.  Stand-ins for the Durable Objects (with their alarms) and for the e-mail
// provider; the clock is moved by hand.
import assert from 'node:assert/strict';
import test from 'node:test';

import { handle } from '../src/index.js';
import { CheckIn, alertEmail, contactKey } from '../src/checkin.js';
import { NOW, env as baseEnv, req } from './helpers.js';

class AlarmStorage {
  constructor() {
    this.data = new Map();
    this.alarmAt = null;
  }
  async get(k) {
    return this.data.has(k) ? structuredClone(this.data.get(k)) : undefined;
  }
  async put(k, v) {
    this.data.set(k, structuredClone(v));
  }
  async delete(k) {
    this.data.delete(k);
  }
  async deleteAll() {
    this.data.clear();
  }
  async setAlarm(t) {
    this.alarmAt = t;
  }
  async deleteAlarm() {
    this.alarmAt = null;
  }
}

/** Every Durable Object by name, run one request at a time, with the clock and the mail of the test. */
class FakeCheckIns {
  constructor(world) {
    this.world = world;
    this.objects = new Map();
  }
  idFromName(name) {
    return name;
  }
  object(name) {
    if (!this.objects.has(name)) {
      const storage = new AlarmStorage();
      const o = new CheckIn({ storage }, this.world.env, { fetch: this.world.mail.fetch, now: () => this.world.now });
      this.objects.set(name, { o, storage, queue: Promise.resolve() });
    }
    return this.objects.get(name);
  }
  get(name) {
    const x = this.object(name);
    return {
      fetch: (url, init) => {
        const run = x.queue.then(() => x.o.fetch(new Request(url, init)));
        x.queue = run.catch(() => {});
        return run;
      },
    };
  }
  /** Runs every alarm that is due, as Cloudflare would. */
  async tick() {
    for (const [, x] of this.objects) {
      if (x.storage.alarmAt !== null && x.storage.alarmAt <= this.world.now) {
        x.storage.alarmAt = null;
        await x.o.alarm();
      }
    }
  }
}

function fakeMail() {
  const sent = [];
  let failing = false;
  return {
    sent,
    fail(v) {
      failing = v;
    },
    async fetch(url, init) {
      assert.equal(url, 'https://api.resend.com/emails');
      const body = JSON.parse(init.body);
      if (failing) return new Response('{}', { status: 500 });
      sent.push({ to: body.to[0], from: body.from, subject: body.subject, text: body.text,
        auth: init.headers.authorization });
      return Response.json({ id: 'em_1' });
    },
  };
}

function world(over = {}) {
  const w = { now: NOW, mail: fakeMail() };
  w.env = baseEnv({ CHECKIN_ENABLED: 'true', EMAIL_API_KEY: 'test-email-key-not-real', CHECKIN_INSTALL_DAILY: '5',
    ...over });
  w.env.CHECKINS = new FakeCheckIns(w);
  w.ask = async (method, path, body, token) => {
    const res = await handle(req(method, path, { body, token }), w.env, { now: () => w.now });
    return { status: res.status, json: res.headers.get('content-type')?.includes('json') ? await res.json() : null,
      text: res.headers.get('content-type')?.includes('html') ? await res.text() : null };
  };
  w.form = async (path, fields) => {
    const res = await handle(new Request(`https://travelbuddy.test${path}`, { method: 'POST',
      headers: { 'content-type': 'application/x-www-form-urlencoded' },
      body: new URLSearchParams(fields).toString() }), w.env, { now: () => w.now });
    return res.text();
  };
  w.register = async () => (await w.ask('POST', '/v1/install')).json.token;
  return w;
}

const contact = { email: 'Mum@Example.com', contactName: 'Rita', travelerName: 'Nusrat' };
const linkOf = (text, kind) => new URL(new RegExp(`(https://\\S+/v1/checkin/${kind}\\?\\S+)`).exec(text)[1]);

async function confirmed(w, t) {
  const r = await w.ask('POST', '/v1/checkin/contact', contact, t);
  assert.deepEqual(r.json, { confirmed: false, stopped: false, sent: true });
  const link = linkOf(w.mail.sent.at(-1).text, 'confirm');
  const html = await w.form('/v1/checkin/confirm', { c: link.searchParams.get('c'), t: link.searchParams.get('t') });
  assert.match(html, /Confirmed/);
}

const due = (minutes) => new Date(NOW + minutes * 60000).toISOString();

test('off until switched on with an e-mail key and the Durable Object; config says so, SMS never claimed', async () => {
  for (const over of [{ CHECKIN_ENABLED: 'false' }, { EMAIL_API_KEY: '' }, { CHECKIN_ENABLED: 'yes' }]) {
    const w = world(over);
    const t = await w.register();
    assert.equal((await w.ask('POST', '/v1/checkin/start', {}, t)).json.error, 'checkin-off');
    const cfg = (await w.ask('GET', '/v1/config')).json;
    assert.deepEqual(cfg.checkin, { enabled: false, email: false, sms: false, push: false });
  }
  const on = world();
  assert.deepEqual((await on.ask('GET', '/v1/config')).json.checkin, { enabled: true, email: true, sms: false,
    push: false });
  assert.equal((await on.ask('GET', '/health')).json.configured.email, true);
});

test('the contact confirms once, through a page with a button: opening the link changes nothing', async () => {
  const w = world();
  const t = await w.register();
  // Not confirmed: a check-in cannot name them.
  const early = await w.ask('POST', '/v1/checkin/start', { ...contact, dueAt: due(60), zone: 'Asia/Dhaka' }, t);
  assert.equal(early.json.error, 'contact-not-confirmed');

  const r = await w.ask('POST', '/v1/checkin/contact', contact, t);
  assert.deepEqual(r.json, { confirmed: false, stopped: false, sent: true });
  const mail = w.mail.sent.single ?? w.mail.sent[0];
  assert.equal(mail.to, 'mum@example.com');
  assert.equal(mail.from, 'TravelBuddy <support@radarsuite.org>');
  assert.equal(mail.auth, 'Bearer test-email-key-not-real');
  assert.match(mail.subject, /Nusrat asks you to be their safety contact/);
  assert.match(mail.text, /Stop all TravelBuddy e-mail/);
  assert.ok(!mail.text.includes('mum@example.com'), 'the address is not in its own links');

  // A scanner opening the link sees a page; nothing is confirmed.
  const link = linkOf(mail.text, 'confirm');
  const page = await w.ask('GET', `${link.pathname}${link.search}`);
  assert.match(page.text, /<form method="post">/);
  let st = await w.ask('POST', '/v1/checkin/contact/status', { email: contact.email }, t);
  assert.deepEqual(st.json, { confirmed: false, stopped: false });
  // A wrong token changes nothing.
  assert.match(await w.form('/v1/checkin/confirm', { c: link.searchParams.get('c'), t: 'x'.repeat(43) }), /not valid/);
  // The button confirms.
  assert.match(await w.form('/v1/checkin/confirm', { c: link.searchParams.get('c'),
    t: link.searchParams.get('t') }), /Confirmed/);
  st = await w.ask('POST', '/v1/checkin/contact/status', { email: contact.email }, t);
  assert.deepEqual(st.json, { confirmed: true, stopped: false });
  // Asking again sends nothing more.
  const again = await w.ask('POST', '/v1/checkin/contact', contact, t);
  assert.deepEqual(again.json, { confirmed: true, stopped: false, sent: false });
  assert.equal(w.mail.sent.length, 1);
});

test('confirmation e-mails to strangers are few: per phone, per address and per network', async () => {
  const w = world();
  const t = await w.register();
  for (const n of [1, 2]) {
    assert.equal((await w.ask('POST', '/v1/checkin/contact', contact, t)).status, 200, `ask ${n}`);
  }
  const third = await w.ask('POST', '/v1/checkin/contact', contact, t);
  assert.equal(third.status, 429);
  assert.equal(w.mail.sent.length, 2);
  // Names are letters only: no links in a mail to someone who never agreed.
  const link = await w.ask('POST', '/v1/checkin/contact', { ...contact, email: 'a@b.cd',
    travelerName: 'see http://x.y' }, t);
  assert.equal(link.json.error, 'bad-checkin');
});

test('a missed check-in alerts the contact once, with location, accuracy, time and plan', async () => {
  const w = world();
  const t = await w.register();
  await confirmed(w, t);
  const loc = { lat: 23.7808, lng: 90.2792, accuracy: 24.6, at: new Date(NOW).toISOString() };
  const s = await w.ask('POST', '/v1/checkin/start', { ...contact, dueAt: due(60), graceMinutes: 15,
    zone: 'Asia/Dhaka', plan: 'Dinner in Gulshan, then taxi to the hotel', location: loc }, t);
  assert.equal(s.status, 200);
  assert.deepEqual(s.json.channels, { email: true, sms: false, push: false });
  const h = { id: s.json.id, secret: s.json.secret };

  // The phone keeps in touch; nothing is sent before due + grace.
  w.now = NOW + 50 * 60000;
  await w.ask('POST', '/v1/checkin/ping', { ...h, location: { ...loc, lat: 23.79 } }, t);
  w.now = NOW + 74 * 60000;
  await w.env.CHECKINS.tick();
  assert.equal(w.mail.sent.length, 1, 'only the confirmation so far');

  w.now = NOW + 75 * 60000;
  await w.env.CHECKINS.tick();
  assert.equal(w.mail.sent.length, 2);
  const alert = w.mail.sent[1];
  assert.equal(alert.to, 'mum@example.com');
  assert.equal(alert.subject, 'Nusrat has not checked in');
  assert.match(alert.text, /for Tue 22 Dec, 17:00 GMT\+6/);
  assert.match(alert.text, /15 minutes after that time/);
  assert.match(alert.text, /No contact from their phone since Tue 22 Dec, 16:50 GMT\+6/);
  assert.match(alert.text, /accurate to about 25 m/);
  assert.match(alert.text, /query=23\.79,90\.2792/);
  assert.match(alert.text, /Their plan: Dinner in Gulshan/);
  assert.match(alert.text, /emergency number/);
  assert.match(alert.text, /\/v1\/checkin\/stop\?c=[0-9a-f]{32}&t=/);

  // Once: later alarms and retries send nothing more; the phone sees it was sent.
  w.now += 60000;
  await w.env.CHECKINS.tick();
  assert.equal(w.mail.sent.length, 2);
  const st = await w.ask('POST', '/v1/checkin/status', h, t);
  assert.equal(st.json.state, 'alerted');
  assert.equal(st.json.sentAt, new Date(NOW + 75 * 60000).toISOString());
  assert.ok(!JSON.stringify(st.json).includes('example.com'), 'the phone is not sent the address back');
  // Extending after the alert is refused; ending it deletes everything.
  assert.equal((await w.ask('POST', '/v1/checkin/extend', { ...h, dueAt: new Date(w.now + 3600000).toISOString() },
    t)).json.error, 'checkin-alerted');
  const end = await w.ask('POST', '/v1/checkin/end', h, t);
  assert.equal(end.json.wasAlerted, true);
  assert.equal((await w.ask('POST', '/v1/checkin/status', h, t)).json.error, 'checkin-gone');
});

test('answered, cancelled or extended in time: nothing is sent, and the data is gone', async () => {
  const w = world();
  const t = await w.register();
  await confirmed(w, t);
  const start = async () => {
    const s = await w.ask('POST', '/v1/checkin/start', { ...contact,
      dueAt: new Date(w.now + 30 * 60000).toISOString(), zone: 'UTC' }, t);
    return { id: s.json.id, secret: s.json.secret };
  };
  const a = await start();
  assert.equal((await w.ask('POST', '/v1/checkin/end', a, t)).json.ended, true);
  const b = await start();
  // Extended before it was due: the alarm moves.
  w.now = NOW + 40 * 60000;
  const ext = await w.ask('POST', '/v1/checkin/extend', { ...b, dueAt: new Date(NOW + 90 * 60000).toISOString() }, t);
  assert.equal(ext.json.dueAt, new Date(NOW + 90 * 60000).toISOString());
  w.now = NOW + 50 * 60000;
  await w.env.CHECKINS.tick();
  assert.equal(w.mail.sent.length, 1, 'only the confirmation');
  await w.ask('POST', '/v1/checkin/end', b, t);
  w.now = NOW + 24 * 3600000;
  await w.env.CHECKINS.tick();
  assert.equal(w.mail.sent.length, 1);
  for (const [name, x] of w.env.CHECKINS.objects) {
    if (name.startsWith('checkin:')) assert.equal(x.storage.data.size, 0, `${name} kept nothing`);
  }
  // Someone else's secret cannot end or read it.
  const c = await start();
  assert.equal((await w.ask('POST', '/v1/checkin/end', { ...c, secret: 'A'.repeat(43) }, t)).json.error,
    'checkin-gone');
  assert.equal((await w.ask('POST', '/v1/checkin/status', c, t)).json.state, 'active');
});

test('a contact who pressed Stop is never e-mailed again, not even by a check-in already running', async () => {
  const w = world();
  const t = await w.register();
  await confirmed(w, t);
  const s = await w.ask('POST', '/v1/checkin/start', { ...contact, dueAt: due(30), zone: 'UTC' }, t);
  const stop = linkOf(w.mail.sent[0].text, 'stop');
  assert.match((await w.ask('GET', `${stop.pathname}${stop.search}`)).text, /Stop all e-mail/);
  assert.match(await w.form('/v1/checkin/stop', { c: stop.searchParams.get('c'), t: stop.searchParams.get('t') }),
    /Stopped/);
  w.now = NOW + 60 * 60000;
  await w.env.CHECKINS.tick();
  assert.equal(w.mail.sent.length, 1, 'no alert after Stop');
  const st = await w.ask('POST', '/v1/checkin/status', { id: s.json.id, secret: s.json.secret }, t);
  assert.equal(st.json.sentAt, null);
  assert.equal(st.json.emailFailed, true);
  // Asking them again sends nothing, and no new check-in can name them.
  assert.deepEqual((await w.ask('POST', '/v1/checkin/contact', contact, t)).json,
    { confirmed: false, stopped: true, sent: false });
  assert.equal((await w.ask('POST', '/v1/checkin/start', { ...contact,
    dueAt: new Date(w.now + 30 * 60000).toISOString() }, t)).json.error, 'contact-not-confirmed');
  // Nothing about the address is kept after Stop.
  const key = await contactKey('mum@example.com');
  const kept = w.env.CHECKINS.objects.get(`contact:${key}`).storage.data.get('contact');
  assert.equal(kept.email, undefined);
});

test('the e-mail provider failing is seen by the phone, never shown as sent', async () => {
  const w = world();
  const t = await w.register();
  await confirmed(w, t);
  const s = await w.ask('POST', '/v1/checkin/start', { ...contact, dueAt: due(10), graceMinutes: 5 }, t);
  w.mail.fail(true);
  w.now = NOW + 15 * 60000;
  await w.env.CHECKINS.tick();
  const st = await w.ask('POST', '/v1/checkin/status', { id: s.json.id, secret: s.json.secret }, t);
  assert.equal(st.json.state, 'alerted');
  assert.equal(st.json.sentAt, null);
  assert.equal(st.json.emailFailed, true);
});

test('switched off while a check-in runs: it can still be answered, nothing new can start', async () => {
  const w = world();
  const t = await w.register();
  await confirmed(w, t);
  const s = await w.ask('POST', '/v1/checkin/start', { ...contact, dueAt: due(60) }, t);
  const h = { id: s.json.id, secret: s.json.secret };
  w.env.CHECKIN_ENABLED = 'false';
  assert.equal((await w.ask('POST', '/v1/checkin/start', { ...contact, dueAt: due(60) }, t)).json.error, 'checkin-off');
  assert.equal((await w.ask('POST', '/v1/checkin/contact', contact, t)).json.error, 'checkin-off');
  assert.equal((await w.ask('POST', '/v1/checkin/status', h, t)).json.state, 'active');
  assert.equal((await w.ask('POST', '/v1/checkin/extend', { ...h, dueAt: due(90) }, t)).status, 200);
  assert.equal((await w.ask('POST', '/v1/checkin/end', h, t)).json.ended, true);
});

test('a confirmed contact unused for a year is forgotten; using them starts the year again', async () => {
  const w = world();
  const t = await w.register();
  await confirmed(w, t);
  const key = await contactKey('mum@example.com');
  const x = w.env.CHECKINS.objects.get(`contact:${key}`);
  // Used in a check-in after 300 days: not forgotten at day 365.
  w.now = NOW + 300 * 86400000;
  const t2 = await w.register();
  const s = await w.ask('POST', '/v1/checkin/start', { ...contact, dueAt: new Date(w.now + 3600000).toISOString() },
    t2);
  assert.equal(s.status, 200);
  await w.ask('POST', '/v1/checkin/end', { id: s.json.id, secret: s.json.secret }, t2);
  w.now = NOW + 366 * 86400000;
  await w.env.CHECKINS.tick();
  assert.equal(x.storage.data.get('contact')?.confirmed, true);
  // A year after that use: forgotten.
  w.now = NOW + 666 * 86400000;
  await w.env.CHECKINS.tick();
  assert.equal(x.storage.data.size, 0);
  assert.deepEqual((await w.ask('POST', '/v1/checkin/contact/status', { email: contact.email }, await w.register()))
    .json, { confirmed: false, stopped: false });
});

test('inputs are checked: time window, grace, plan, zone, location, handles', async () => {
  const w = world();
  const t = await w.register();
  await confirmed(w, t);
  for (const bad of [{ dueAt: due(2) }, { dueAt: due(25 * 60) }, { dueAt: 'tonight' }, { dueAt: due(60),
    graceMinutes: 2 }, { dueAt: due(60), plan: 'x'.repeat(301) }, { dueAt: due(60), zone: 'Mars/Base' },
  { dueAt: due(60), location: { lat: 200, lng: 0, accuracy: 5, at: new Date(NOW).toISOString() } }]) {
    const r = await w.ask('POST', '/v1/checkin/start', { ...contact, ...bad }, t);
    assert.equal(r.json.error, 'bad-checkin', JSON.stringify(bad));
  }
  assert.equal((await w.ask('POST', '/v1/checkin/end', { id: 'x', secret: 'y' }, t)).json.error, 'bad-checkin');
  assert.equal((await w.ask('POST', '/v1/checkin/start', { ...contact, dueAt: due(60) })).json.error, 'no-install');
  // Bad links say so and change nothing.
  assert.match((await w.ask('GET', '/v1/checkin/confirm?c=zz&t=1')).text, /not valid/);
});

test('a check-in whose phone stayed in touch says when it was last heard from, not "no contact"', () => {
  const c = { contactName: 'Rita', travelerName: 'Nusrat', dueAt: NOW, graceMs: 15 * 60000, zone: 'UTC',
    lastSeen: NOW + 5 * 60000, location: null, plan: '' };
  const m = alertEmail(c, { stopUrl: 'https://x/stop', now: NOW + 15 * 60000 });
  assert.match(m.text, /last in contact at/);
  assert.ok(!m.text.includes('No contact'));
  assert.match(m.text, /No location was shared/);
  assert.ok(!m.text.includes('Their plan'));
});

// ---- WSF-01: discreet SOS ----------------------------------------------------------------------------------

const here = (lat, at) => ({ lat, lng: 135.76488, accuracy: 12, at: new Date(at).toISOString() });
const viewOf = (text) => new URL(/(https:\/\/\S+\/v1\/sos\/view\?\S+)/.exec(text)[1]);

test('SOS: one e-mail at once with a live page; the page follows the phone and says when it went quiet; it ends ' +
  'on time and nothing is kept', async () => {
  const w = world();
  const t = await w.register();
  await confirmed(w, t);
  const start = await w.ask('POST', '/v1/sos/start', { ...contact, minutes: 30, zone: 'Asia/Tokyo',
    location: here(35.005, NOW) }, t);
  assert.equal(start.status, 200);
  assert.equal(start.json.endsAt, new Date(NOW + 30 * 60000).toISOString());
  assert.ok(start.json.sentAt);
  const mail = w.mail.sent.at(-1);
  assert.equal(mail.to, 'mum@example.com');
  assert.equal(mail.subject, 'Nusrat pressed their SOS');
  assert.match(mail.text, /may feel unsafe and be unable to call/);
  assert.match(mail.text, /query=35.005,135.76488/);
  assert.match(mail.text, /\/v1\/checkin\/stop\?/);
  assert.doesNotMatch(mail.text, /secret/i);

  const view = viewOf(mail.text);
  let page = (await w.ask('GET', `${view.pathname}${view.search}`)).text;
  assert.match(page, /Nusrat's location/);
  assert.match(page, /query=35.005,135.76488/);
  assert.match(page, /http-equiv="refresh" content="30"/);
  assert.match(page, /phone is sending updates/);

  w.now = NOW + 60000;
  const ping = await w.ask('POST', '/v1/sos/ping', { id: start.json.id, secret: start.json.secret,
    location: here(35.01, w.now) }, t);
  assert.equal(ping.status, 200);
  page = (await w.ask('GET', `${view.pathname}${view.search}`)).text;
  assert.match(page, /query=35.01,135.76488/);

  // A wrong token shows nothing of the traveller.
  page = (await w.ask('GET', `${view.pathname}?s=${view.searchParams.get('s')}&t=${'x'.repeat(43)}`)).text;
  assert.match(page, /Sharing has ended/);
  assert.doesNotMatch(page, /Nusrat/);

  w.now = NOW + 10 * 60000;
  page = (await w.ask('GET', `${view.pathname}${view.search}`)).text;
  assert.match(page, /No update from their phone since/);

  w.now = NOW + 31 * 60000;
  await w.env.CHECKINS.tick();
  page = (await w.ask('GET', `${view.pathname}${view.search}`)).text;
  assert.match(page, /Sharing has ended/);
  const sos = w.env.CHECKINS.objects.get(`sos:${start.json.id}`);
  assert.equal(sos.storage.data.size, 0, 'nothing kept');
  assert.equal((await w.ask('POST', '/v1/sos/ping', { id: start.json.id, secret: start.json.secret }, t)).json.error,
    'checkin-gone');
  assert.equal(w.mail.sent.filter((m) => m.subject.includes('SOS')).length, 1, 'one e-mail, never a second');
});

test('SOS: stopping sends nothing and deletes everything; only a confirmed contact, only 15/30/60 minutes; off ' +
  'without the switch, but stopping still works', async () => {
  const w = world();
  const t = await w.register();
  assert.equal((await w.ask('POST', '/v1/sos/start', { ...contact, minutes: 30 }, t)).json.error,
    'contact-not-confirmed');
  await confirmed(w, t);
  const before = w.mail.sent.length;
  assert.equal((await w.ask('POST', '/v1/sos/start', { ...contact, minutes: 45 }, t)).status, 400);
  const start = await w.ask('POST', '/v1/sos/start', { ...contact, minutes: 15 }, t);
  assert.equal(w.mail.sent.length, before + 1);
  const view = viewOf(w.mail.sent.at(-1).text);
  assert.match((await w.ask('GET', `${view.pathname}${view.search}`)).text, /has not sent a position yet/);
  assert.equal((await w.ask('POST', '/v1/sos/end', { id: start.json.id, secret: 'y'.repeat(43) }, t)).json.error,
    'checkin-gone', 'someone else cannot stop it');
  w.env.CHECKIN_ENABLED = 'false';
  assert.equal((await w.ask('POST', '/v1/sos/start', { ...contact, minutes: 15 }, t)).json.error, 'checkin-off');
  const end = await w.ask('POST', '/v1/sos/end', { id: start.json.id, secret: start.json.secret }, t);
  assert.deepEqual(end.json, { ok: true, ended: true });
  assert.equal(w.mail.sent.length, before + 1, 'stopping sends nothing');
  assert.match((await w.ask('GET', `${view.pathname}${view.search}`)).text, /Sharing has ended/);
  assert.equal(w.env.CHECKINS.objects.get(`sos:${start.json.id}`).storage.data.size, 0);
});

test('SOS: a contact who pressed Stop gets nothing; the confirmation says an SOS may come', async () => {
  const w = world();
  const t = await w.register();
  await w.ask('POST', '/v1/checkin/contact', contact, t);
  assert.match(w.mail.sent.at(-1).text, /discreet SOS, you will get one e-mail with a link to their location/);
  const link = linkOf(w.mail.sent.at(-1).text, 'confirm');
  assert.match((await w.ask('GET', `${link.pathname}${link.search}`)).text, /discreet SOS/);
  await w.form('/v1/checkin/confirm', { c: link.searchParams.get('c'), t: link.searchParams.get('t') });
  const stop = linkOf(w.mail.sent.at(-1).text, 'stop');
  await w.form('/v1/checkin/stop', { c: stop.searchParams.get('c'), t: stop.searchParams.get('t') });
  assert.equal((await w.ask('POST', '/v1/sos/start', { ...contact, minutes: 15 }, t)).json.error,
    'contact-not-confirmed');
});
