// Check-in timer (SOL-01, decision 11): the traveler sets "check in by 23:00"; if it is not answered within the
// grace period, the server e-mails their safety contact once, with the last known location, its time and
// accuracy, and the plan.  Only the server can do this when the phone is off, lost or out of signal.
//
// * The contact confirms their address once, from an e-mail, before any check-in can name them; every e-mail
//   carries a link that stops all TravelBuddy e-mail to that address.  Confirm and stop links open a page with a
//   button (a POST): e-mail scanners that open links cannot confirm or stop anything.
// * Each check-in is one Durable Object with an alarm at due + grace.  Answered or cancelled: everything is
//   deleted and nothing is sent.  Alerted: kept 24 hours so the traveler's phone can see it was sent, then
//   deleted.  Sharing ends when the check-in ends.
// * Off unless CHECKIN_ENABLED is exactly "true", the CHECKINS binding exists and an e-mail provider key is set
//   (EMAIL_API_KEY, a Worker secret; the provider account is Abhishek's).  SMS is never claimed: "not available".
//
// Discreet SOS (WSF-01): the traveler's hidden trigger shares their position with the same confirmed contact
// for a limited time (15, 30 or 60 minutes).  One e-mail goes out at once with a link to a page that shows the
// last position the phone sent (while the app is open) and when sharing ends.  Ending it (or a false trigger the
// traveler cancels) deletes everything and sends nothing more; the page then says sharing has ended.  Nothing
// dials emergency services.  Each SOS is one Durable Object ("sos:<id>") with an alarm at its end.
//
// E-mail goes through one small sender, so the provider is a server change.  The first adapter is Resend's HTTP
// API (POST https://api.resend.com/emails); the sender address is support@radarsuite.org (decision 11).

const enc = new TextEncoder();
const EMAIL = /^[^\s@]{1,64}@[^\s@]{1,190}\.[^\s@]{2,24}$/;
const ID = /^[A-Za-z0-9_-]{22}$/;
const SECRET = /^[A-Za-z0-9_-]{43}$/;
const KEY = /^[0-9a-f]{32}$/;
export const MIN_LEAD_MS = 5 * 60 * 1000;
export const MAX_LEAD_MS = 24 * 3600 * 1000;
export const KEEP_AFTER_ALERT_MS = 24 * 3600 * 1000;
export const CONTACT_TTL_MS = 365 * 24 * 3600 * 1000;
export const SOS_MINUTES = [15, 30, 60];

export class CheckInError extends Error {
  constructor(status, code, message) {
    super(message);
    this.status = status;
    this.code = code;
  }
}

const bad = (message) => new CheckInError(400, 'bad-checkin', message);

function b64url(bytes) {
  let s = '';
  for (const b of new Uint8Array(bytes)) s += String.fromCharCode(b);
  return btoa(s).replaceAll('+', '-').replaceAll('/', '_').replaceAll('=', '');
}

export const randomToken = (n = 32) => b64url(crypto.getRandomValues(new Uint8Array(n)));

export async function sha256hex(text) {
  const d = await crypto.subtle.digest('SHA-256', enc.encode(text));
  return [...new Uint8Array(d)].map((b) => b.toString(16).padStart(2, '0')).join('');
}

/** The contact's storage key: never the address itself in a URL. */
export const contactKey = async (email) => (await sha256hex(`contact:${email}`)).slice(0, 32);

function same(a, b) {
  if (typeof a !== 'string' || typeof b !== 'string' || a.length !== b.length) return false;
  let d = 0;
  for (let i = 0; i < a.length; i++) d |= a.charCodeAt(i) ^ b.charCodeAt(i);
  return d === 0;
}

// ---- Checks ---------------------------------------------------------------------------------------------------

const nameOk = (v) => typeof v === 'string' && v.trim().length >= 1 && v.trim().length <= 60 &&
  /^[\p{L}\p{M}' .-]+$/u.test(v.trim());

export function checkEmail(v) {
  if (typeof v !== 'string' || !EMAIL.test(v.trim())) throw bad('email is not an address.');
  return v.trim().toLowerCase();
}

function checkName(v, what) {
  if (!nameOk(v)) throw bad(`${what} must be a name in letters.`);
  return v.trim();
}

function checkZone(v) {
  if (typeof v !== 'string' || v.length > 64) throw bad('zone must be a time zone name.');
  try {
    new Intl.DateTimeFormat('en', { timeZone: v });
  } catch {
    throw bad('zone must be a time zone name.');
  }
  return v;
}

export function checkLocation(v) {
  if (v === undefined || v === null) return null;
  const ok = (n, lo, hi) => typeof n === 'number' && Number.isFinite(n) && n >= lo && n <= hi;
  if (typeof v !== 'object' || !ok(v.lat, -90, 90) || !ok(v.lng, -180, 180) || !ok(v.accuracy, 0, 100000) ||
      typeof v.at !== 'string' || Number.isNaN(Date.parse(v.at))) {
    throw bad('location must be { lat, lng, accuracy, at }.');
  }
  return { lat: v.lat, lng: v.lng, accuracy: Math.round(v.accuracy), at: new Date(Date.parse(v.at)).toISOString() };
}

/** { email, contactName, travelerName }: a contact to confirm. */
export function checkContact(body) {
  return {
    email: checkEmail(body.email),
    contactName: checkName(body.contactName, 'contactName'),
    travelerName: checkName(body.travelerName, 'travelerName'),
  };
}

function checkDue(v, now) {
  const t = typeof v === 'string' ? Date.parse(v) : NaN;
  if (Number.isNaN(t)) throw bad('dueAt must be a time.');
  if (t < now + MIN_LEAD_MS) throw bad('dueAt must be at least 5 minutes from now.');
  if (t > now + MAX_LEAD_MS) throw bad('dueAt must be within 24 hours.');
  return t;
}

/** A new check-in: the contact, the time, the grace, the plan, the zone and the last location. */
export function checkStart(body, now) {
  const contact = checkContact(body);
  const grace = body.graceMinutes ?? 15;
  if (!Number.isInteger(grace) || grace < 5 || grace > 120) throw bad('graceMinutes must be 5-120.');
  const plan = body.plan ?? '';
  if (typeof plan !== 'string' || plan.length > 300 || /[\u0000-\u0008\u000b-\u001f]/.test(plan)) {
    throw bad('plan must be at most 300 characters of text.');
  }
  return {
    ...contact,
    dueAt: checkDue(body.dueAt, now),
    graceMs: grace * 60000,
    plan: plan.trim(),
    zone: checkZone(body.zone ?? 'UTC'),
    location: checkLocation(body.location),
  };
}

/** A discreet SOS: the contact, how long to share, the zone and the first position. */
export function checkSos(body, now) {
  const contact = checkContact(body);
  if (!SOS_MINUTES.includes(body.minutes)) throw bad('minutes must be 15, 30 or 60.');
  return {
    ...contact,
    endsAt: now + body.minutes * 60000,
    zone: checkZone(body.zone ?? 'UTC'),
    location: checkLocation(body.location),
  };
}

/** { id, secret } naming a check-in, as its start answer gave them. */
export function checkHandle(body) {
  if (typeof body.id !== 'string' || !ID.test(body.id)) throw bad('id is not a check-in.');
  if (typeof body.secret !== 'string' || !SECRET.test(body.secret)) throw bad('secret is not a check-in secret.');
  return { id: body.id, secret: body.secret };
}

export { checkDue, KEY as CONTACT_KEY, SECRET as SECRET_FORMAT };

// ---- E-mail ---------------------------------------------------------------------------------------------------

/** Sends one plain-text e-mail.  True when the provider accepted it. */
export async function sendEmail(env, f, { to, subject, text }) {
  if (!env.EMAIL_API_KEY) return false;
  const from = env.EMAIL_FROM || 'TravelBuddy <support@radarsuite.org>';
  try {
    const res = await f('https://api.resend.com/emails', {
      method: 'POST',
      headers: { authorization: `Bearer ${env.EMAIL_API_KEY}`, 'content-type': 'application/json' },
      body: JSON.stringify({ from, to: [to], subject, text }),
    });
    return res.ok;
  } catch {
    return false;
  }
}

function when(ms, zone) {
  return new Intl.DateTimeFormat('en-GB', {
    timeZone: zone, weekday: 'short', day: 'numeric', month: 'short', hour: '2-digit', minute: '2-digit',
    timeZoneName: 'short',
  }).format(new Date(ms));
}

export function confirmEmail({ contactName, travelerName, confirmUrl, stopUrl }) {
  return {
    subject: `${travelerName} asks you to be their safety contact`,
    text: [
      `Hello ${contactName},`,
      '',
      `${travelerName} uses TravelBuddy, a travel app, and added this address as their safety contact. If they ` +
        'set a check-in and do not answer it in time, you will get one e-mail with their last known location, ' +
        'its time and their plan. Nothing else is sent.',
      '',
      `To agree, open this link and press Confirm: ${confirmUrl}`,
      '',
      `If ${travelerName} presses their discreet SOS, you will get one e-mail with a link to their location, ` +
        'for up to an hour.',
      '',
      'If you do not know them or do not want this, ignore this e-mail: nothing will be sent to you.',
      `Stop all TravelBuddy e-mail to this address: ${stopUrl}`,
    ].join('\n'),
  };
}

export function alertEmail(c, { stopUrl, now }) {
  const loc = c.location;
  const lines = [
    `Hello ${c.contactName},`,
    '',
    `${c.travelerName} set a check-in with TravelBuddy for ${when(c.dueAt, c.zone)} and asked that you be told if ` +
      'they did not answer it.',
    '',
    `They have not checked in, ${Math.round(c.graceMs / 60000)} minutes after that time.`,
  ];
  // A phone that went quiet before the due time is said apart from the missed check-in (SAF-04).
  if (c.lastSeen < c.dueAt) {
    lines.push(`No contact from their phone since ${when(c.lastSeen, c.zone)}: it may be off, out of battery or ` +
      'out of signal.');
  } else {
    lines.push(`Their phone was last in contact at ${when(c.lastSeen, c.zone)}.`);
  }
  lines.push('');
  if (loc) {
    lines.push(`Last known location, at ${when(Date.parse(loc.at), c.zone)}, accurate to about ${loc.accuracy} m:`,
      `https://www.google.com/maps/search/?api=1&query=${loc.lat},${loc.lng}`);
  } else {
    lines.push('No location was shared.');
  }
  if (c.plan) lines.push('', `Their plan: ${c.plan}`);
  lines.push('',
    'What to do: try calling or messaging them. If you think they are in danger, call the emergency number of ' +
      'the country they are in.',
    '',
    `This is the only e-mail about this check-in. Sent ${when(now, c.zone)}.`,
    `Stop all TravelBuddy e-mail to this address: ${stopUrl}`);
  return { subject: `${c.travelerName} has not checked in`, text: lines.join('\n') };
}

/** The one e-mail of a discreet SOS: who, the link to the live page, until when, and what to do. */
export function sosEmail(c, { viewUrl, stopUrl, now }) {
  const loc = c.location;
  const lines = [
    `Hello ${c.contactName},`,
    '',
    `${c.travelerName} pressed the discreet SOS in TravelBuddy. They may feel unsafe and be unable to call.`,
    '',
    `Their location, updated while TravelBuddy is open on their phone, until ${when(c.endsAt, c.zone)}:`,
    viewUrl,
  ];
  if (loc) {
    lines.push('', `Where they were at ${when(Date.parse(loc.at), c.zone)}, accurate to about ${loc.accuracy} m:`,
      `https://www.google.com/maps/search/?api=1&query=${loc.lat},${loc.lng}`);
  }
  lines.push('',
    'What to do: try calling or messaging them. If you think they are in danger, call the emergency number of ' +
      'the country they are in.',
    '',
    `This is the only e-mail about this SOS. Sent ${when(now, c.zone)}.`,
    `Stop all TravelBuddy e-mail to this address: ${stopUrl}`);
  return { subject: `${c.travelerName} pressed their SOS`, text: lines.join('\n') };
}

// ---- The Durable Object ---------------------------------------------------------------------------------------

/**
 * One contact (named "contact:<key>") or one check-in (named "checkin:<id>").  Internal requests only, from
 * the Worker: POST with a JSON body.
 */
export class CheckIn {
  constructor(ctx, env, deps = {}) {
    this.storage = ctx.storage;
    this.env = env;
    this.fetchFn = deps.fetch ?? ((...a) => fetch(...a));
    this.now = deps.now ?? Date.now;
  }

  async fetch(request) {
    const path = new URL(request.url).pathname;
    const body = await request.json();
    const handler = {
      '/contact/request': () => this.contactRequest(body),
      '/contact/status': () => this.contactStatus(),
      '/contact/confirm': () => this.contactConfirm(body),
      '/contact/stop': () => this.contactStop(body),
      '/contact/usable': () => this.contactUsable(),
      '/start': () => this.start(body),
      '/ping': () => this.ping(body),
      '/extend': () => this.extend(body),
      '/end': () => this.end(body),
      '/status': () => this.status(body),
      '/sos/start': () => this.sosStart(body),
      '/sos/ping': () => this.sosPing(body),
      '/sos/end': () => this.sosEnd(body),
      '/sos/view': () => this.sosView(body),
    }[path];
    if (!handler) return new Response('not found', { status: 404 });
    return Response.json(await handler());
  }

  // -- contact --

  async contactRequest({ email, contactName, travelerName, baseUrl, key }) {
    const now = this.now();
    let c = await this.storage.get('contact');
    if (c?.stopped) return { confirmed: false, stopped: true, sent: false };
    if (c?.confirmed) {
      c.touched = now;
      await this.storage.put('contact', c);
      return { confirmed: true, stopped: false, sent: false };
    }
    const token = randomToken();
    c = { email, confirmed: false, stopped: false, tokenHash: await sha256hex(token),
      stopHash: c?.stopHash, touched: now };
    let stop = null;
    if (!c.stopHash) {
      stop = randomToken();
      c.stopHash = await sha256hex(stop);
    }
    await this.storage.put('contact', c);
    if (stop) await this.storage.put('stopToken', stop);
    const stopToken = stop ?? await this.storage.get('stopToken');
    const mail = confirmEmail({
      contactName, travelerName,
      confirmUrl: `${baseUrl}/v1/checkin/confirm?c=${key}&t=${token}`,
      stopUrl: `${baseUrl}/v1/checkin/stop?c=${key}&t=${stopToken}`,
    });
    const sent = await sendEmail(this.env, this.fetchFn, { to: email, ...mail });
    await this.storage.setAlarm(now + CONTACT_TTL_MS);
    return { confirmed: false, stopped: false, sent };
  }

  async contactStatus() {
    const c = await this.storage.get('contact');
    return { confirmed: Boolean(c?.confirmed), stopped: Boolean(c?.stopped), known: Boolean(c) };
  }

  async contactConfirm({ token }) {
    const c = await this.storage.get('contact');
    if (!c || c.stopped || !same(await sha256hex(token ?? ''), c.tokenHash ?? '')) return { ok: false };
    c.confirmed = true;
    c.touched = this.now();
    await this.storage.put('contact', c);
    return { ok: true };
  }

  async contactStop({ token }) {
    const c = await this.storage.get('contact');
    if (!c || !same(await sha256hex(token ?? ''), c.stopHash ?? '')) return { ok: false };
    // Kept as stopped, with no address: nothing can be sent to it again, and nothing about it is kept.
    await this.storage.put('contact', { stopped: true, stopHash: c.stopHash, confirmed: false });
    await this.storage.delete('stopToken');
    return { ok: true };
  }

  async contactUsable() {
    const c = await this.storage.get('contact');
    const ok = Boolean(c?.confirmed && !c.stopped);
    if (ok) {
      // A check-in naming them is a use: the year before they are forgotten starts again.
      c.touched = this.now();
      await this.storage.put('contact', c);
    }
    return { ok, stopToken: (await this.storage.get('stopToken')) ?? null };
  }

  // -- check-in --

  async start(c) {
    if (await this.storage.get('checkin')) return { ok: false, error: 'exists' };
    const now = this.now();
    const record = { ...c, secretHash: await sha256hex(c.secret), lastSeen: now, state: 'active', sentAt: null };
    delete record.secret;
    await this.storage.put('checkin', record);
    await this.storage.setAlarm(c.dueAt + c.graceMs);
    return { ok: true, state: 'active', dueAt: c.dueAt };
  }

  async own(secret) {
    const c = await this.storage.get('checkin');
    if (!c || !same(await sha256hex(secret ?? ''), c.secretHash)) return null;
    return c;
  }

  async ping({ secret, location }) {
    const c = await this.own(secret);
    if (!c) return { ok: false, error: 'gone' };
    if (c.state !== 'active') return { ok: true, ...view(c) };
    c.lastSeen = this.now();
    if (location) c.location = location;
    await this.storage.put('checkin', c);
    return { ok: true, ...view(c) };
  }

  async extend({ secret, dueAt }) {
    const c = await this.own(secret);
    if (!c) return { ok: false, error: 'gone' };
    if (c.state !== 'active') return { ok: false, error: 'alerted', ...view(c) };
    c.dueAt = dueAt;
    c.lastSeen = this.now();
    await this.storage.put('checkin', c);
    await this.storage.setAlarm(dueAt + c.graceMs);
    return { ok: true, ...view(c) };
  }

  async end({ secret }) {
    const c = await this.own(secret);
    if (!c) return { ok: false, error: 'gone' };
    const was = view(c);
    await this.storage.deleteAlarm();
    await this.storage.deleteAll();
    return { ok: true, ended: true, wasAlerted: was.state === 'alerted', sentAt: was.sentAt };
  }

  async status({ secret }) {
    const c = await this.own(secret);
    if (!c) return { ok: false, error: 'gone' };
    return { ok: true, ...view(c) };
  }

  // -- discreet SOS --

  async sosStart(c) {
    if (await this.storage.get('sos')) return { ok: false, error: 'exists' };
    const now = this.now();
    const record = { ...c, secretHash: await sha256hex(c.secret), viewHash: await sha256hex(c.viewToken),
      sentAt: null, lastSeen: now };
    delete record.secret;
    delete record.viewToken;
    await this.storage.put('sos', record);
    await this.storage.setAlarm(c.endsAt);
    const sent = await this.contactStillAgrees(c.key) && await sendEmail(this.env, this.fetchFn,
      { to: c.email, ...sosEmail(c, { viewUrl: c.viewUrl, stopUrl: c.stopUrl, now }) });
    record.sentAt = sent ? now : null;
    await this.storage.put('sos', record);
    return { ok: true, ...sosView(record) };
  }

  async sosOwn(secret) {
    const c = await this.storage.get('sos');
    if (!c || !same(await sha256hex(secret ?? ''), c.secretHash)) return null;
    return c;
  }

  async sosPing({ secret, location }) {
    const c = await this.sosOwn(secret);
    if (!c || c.endsAt <= this.now()) return { ok: false, error: 'gone' };
    c.lastSeen = this.now();
    if (location) c.location = location;
    await this.storage.put('sos', c);
    return { ok: true, ...sosView(c) };
  }

  async sosEnd({ secret }) {
    const c = await this.sosOwn(secret);
    if (!c) return { ok: false, error: 'gone' };
    await this.storage.deleteAlarm();
    await this.storage.deleteAll();
    return { ok: true, ended: true };
  }

  /** What the contact's page shows; only with the link's own token. */
  async sosView({ token }) {
    const c = await this.storage.get('sos');
    if (!c || c.endsAt <= this.now() || !same(await sha256hex(token ?? ''), c.viewHash)) return { ok: false };
    return { ok: true, travelerName: c.travelerName, zone: c.zone, endsAt: c.endsAt, lastSeen: c.lastSeen,
      location: c.location ?? null };
  }

  /** The contact has not pressed Stop since the check-in began; asked live.  Unanswered: still sent (safety). */
  async contactStillAgrees(key) {
    const ns = this.env.CHECKINS;
    if (!ns || !key) return true;
    try {
      const res = await ns.get(ns.idFromName(`contact:${key}`)).fetch('https://checkin/contact/usable', {
        method: 'POST', headers: { 'content-type': 'application/json' }, body: '{}',
      });
      if (!res.ok) return true;
      return (await res.json()).ok === true;
    } catch {
      return true;
    }
  }

  async alarm() {
    const now = this.now();
    const contact = await this.storage.get('contact');
    if (contact) {
      // A contact nobody has used for a year is forgotten.
      if (contact.stopped) return;
      if ((contact.touched ?? 0) + CONTACT_TTL_MS <= now) await this.storage.deleteAll();
      else await this.storage.setAlarm((contact.touched ?? now) + CONTACT_TTL_MS);
      return;
    }
    if (await this.storage.get('sos')) {
      // Sharing ends on time: nothing is kept.
      await this.storage.deleteAll();
      return;
    }
    const c = await this.storage.get('checkin');
    if (!c) return;
    if (c.state === 'alerted') {
      if (c.sentAt === null || c.alertedAt + KEEP_AFTER_ALERT_MS <= now) await this.storage.deleteAll();
      return;
    }
    if (now < c.dueAt + c.graceMs) {
      await this.storage.setAlarm(c.dueAt + c.graceMs);
      return;
    }
    // Once: the state changes before the e-mail, so a retried alarm cannot send it twice.
    c.state = 'alerted';
    c.alertedAt = now;
    await this.storage.put('checkin', c);
    const mail = alertEmail(c, { stopUrl: c.stopUrl, now });
    const sent = await this.contactStillAgrees(c.key) &&
      await sendEmail(this.env, this.fetchFn, { to: c.email, ...mail });
    c.sentAt = sent ? now : null;
    c.emailFailed = !sent;
    await this.storage.put('checkin', c);
    await this.storage.setAlarm(now + KEEP_AFTER_ALERT_MS);
  }
}

/** What the traveler's phone may see: never the contact's address or the location back. */
function view(c) {
  return {
    state: c.state,
    dueAt: new Date(c.dueAt).toISOString(),
    graceMinutes: Math.round(c.graceMs / 60000),
    sentAt: c.sentAt ? new Date(c.sentAt).toISOString() : null,
    emailFailed: Boolean(c.emailFailed),
  };
}

/** What the traveler's phone sees of its SOS. */
function sosView(c) {
  return { endsAt: new Date(c.endsAt).toISOString(), sentAt: c.sentAt ? new Date(c.sentAt).toISOString() : null };
}

/** The contact's live page: the last position, its time, and until when; it reloads itself every 30 seconds. */
export function sosPage(v, now) {
  const head = '<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" ' +
    'content="width=device-width,initial-scale=1"><meta name="robots" content="noindex">' +
    (v ? '<meta http-equiv="refresh" content="30">' : '') +
    '<style>body{font:17px/1.5 system-ui,sans-serif;max-width:34em;margin:3em auto;padding:0 1.2em;' +
    'color:#1c1b1f;background:#f6f1ea}h1{font-size:1.5em}a.b{display:inline-block;padding:.7em 1.4em;' +
    'border-radius:2em;background:#1c1b1f;color:#fff;text-decoration:none}small{color:#5d5a60}</style>';
  const headers = { 'content-type': 'text/html; charset=utf-8', 'cache-control': 'no-store',
    'referrer-policy': 'no-referrer', 'x-frame-options': 'DENY' };
  if (!v) {
    return new Response(`${head}<title>Sharing has ended</title></head><body><h1>Sharing has ended</h1><p>This ` +
      'location is no longer shared: the time ran out or the traveler stopped it. Nothing is kept.</p>' +
      '</body></html>', { headers });
  }
  const name = esc(v.travelerName);
  let body = `<h1>${name}'s location</h1>`;
  if (v.location) {
    const l = v.location;
    body += `<p>At ${esc(when(Date.parse(l.at), v.zone))}, accurate to about ${l.accuracy} m.</p>` +
      `<p><a class="b" href="https://www.google.com/maps/search/?api=1&amp;query=${l.lat},${l.lng}">` +
      'Open in maps</a></p>';
  } else {
    body += '<p>Their phone has not sent a position yet.</p>';
  }
  const quiet = now - v.lastSeen > 2 * 60000;
  body += `<p>${quiet ? `No update from their phone since ${esc(when(v.lastSeen, v.zone))}: TravelBuddy may be ` +
    'closed, or the phone out of signal or battery.' : 'Their phone is sending updates.'}</p>` +
    `<p><small>Shared until ${esc(when(v.endsAt, v.zone))}. This page updates itself every 30 seconds. If you ` +
    'think they are in danger, call the emergency number of the country they are in.</small></p>';
  return new Response(`${head}<title>${name}'s location</title></head><body>${body}</body></html>`, { headers });
}

// ---- Pages for the contact's links ----------------------------------------------------------------------------

const esc = (s) => String(s).replace(/[&<>"']/g, (ch) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;',
  "'": '&#39;' }[ch]));

export function page(title, body, form) {
  const button = form
    ? `<form method="post"><input type="hidden" name="c" value="${esc(form.c)}"><input type="hidden" name="t" ` +
      `value="${esc(form.t)}"><button type="submit">${esc(form.label)}</button></form>`
    : '';
  return new Response(`<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" ` +
    'content="width=device-width,initial-scale=1"><meta name="robots" content="noindex">' +
    `<title>${esc(title)}</title><style>body{font:17px/1.5 system-ui,sans-serif;max-width:34em;margin:3em auto;` +
    'padding:0 1.2em;color:#1c1b1f;background:#f6f1ea}h1{font-size:1.5em}button{font:inherit;padding:.7em 1.4em;' +
    'border:0;border-radius:2em;background:#1c1b1f;color:#fff;cursor:pointer}</style></head><body>' +
    `<h1>${esc(title)}</h1><p>${esc(body)}</p>${button}</body></html>`, {
    headers: { 'content-type': 'text/html; charset=utf-8', 'cache-control': 'no-store',
      'referrer-policy': 'no-referrer', 'x-frame-options': 'DENY' },
  });
}
