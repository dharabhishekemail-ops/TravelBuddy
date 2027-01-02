// GRP-01: a trip shared across phones.  Stand-ins for the Durable Objects (with their alarms); the clock is moved
// by hand.
import assert from 'node:assert/strict';
import test from 'node:test';

import { handle } from '../src/index.js';
import { SharedTrip, parseInvite } from '../src/group.js';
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

class FakeGroups {
  constructor(world) {
    this.world = world;
    this.objects = new Map();
  }
  idFromName(name) {
    return name;
  }
  get(name) {
    if (!this.objects.has(name)) {
      const storage = new AlarmStorage();
      this.objects.set(name, { o: new SharedTrip({ storage }, this.world.env, { now: () => this.world.now }), storage,
        queue: Promise.resolve() });
    }
    const x = this.objects.get(name);
    return {
      fetch: (url, init) => {
        const run = x.queue.then(() => x.o.fetch(new Request(url, init)));
        x.queue = run.catch(() => {});
        return run;
      },
    };
  }
  async tick() {
    for (const [, x] of this.objects) {
      if (x.storage.alarmAt !== null && x.storage.alarmAt <= this.world.now) {
        x.storage.alarmAt = null;
        await x.o.alarm();
      }
    }
  }
}

function world(over = {}) {
  const w = { now: NOW };
  w.env = baseEnv({ GROUPS_ENABLED: 'true', ...over });
  w.env.GROUPS = new FakeGroups(w);
  w.ask = async (path, body, token) => {
    const res = await handle(req('POST', path, { body, token }), w.env, { now: () => w.now });
    return { status: res.status, json: await res.json() };
  };
  w.register = async () => (await w.ask('/v1/install')).json.token;
  return w;
}

const kyoto = {
  trip: { title: 'Kyoto', destination: 'JP', start: '2027-04-12', end: '2027-04-18' },
  plan: { summary: 'Temples in the morning.' },
  'traveler:t1': { name: 'Nusrat' },
  'expense:e1': { title: 'Taxi', amount: 3000, currency: 'JPY', paidBy: 't1', splitAmong: ['t1'] },
};

async function shared(w) {
  const a = await w.register();
  const s = await w.ask('/v1/group/share', { name: 'Nusrat', items: kyoto }, a);
  assert.equal(s.status, 200, JSON.stringify(s.json));
  const b = await w.register();
  const j = await w.ask('/v1/group/join', { name: 'Rita', invite: s.json.invite }, b);
  assert.equal(j.status, 200, JSON.stringify(j.json));
  const A = { groupId: s.json.groupId, memberId: s.json.memberId, secret: s.json.secret };
  const B = { groupId: j.json.groupId, memberId: j.json.memberId, secret: j.json.secret };
  return { a, b, A, B, s: s.json, j: j.json };
}

test('off by the switch: nothing shared or joined; config and health say so', async () => {
  const w = world({ GROUPS_ENABLED: 'false' });
  const t = await w.register();
  assert.equal((await w.ask('/v1/group/share', { name: 'A', items: kyoto }, t)).json.error, 'group-off');
  assert.equal((await w.ask('/v1/group/join', { name: 'A', invite: 'x' }, t)).json.error, 'group-off');
  const on = world();
  const cfg = await handle(req('GET', '/v1/config'), on.env, { now: () => on.now });
  assert.deepEqual((await cfg.json()).groups, { enabled: true });
  const h = await handle(req('GET', '/health'), on.env, { now: () => on.now });
  assert.equal((await h.json()).configured.groups, true);
});

test('shared by invitation: the joiner gets every item with who made it; the invite text is the only key', async () => {
  const w = world();
  const { s, j } = await shared(w);
  assert.match(s.invite, /^TB1-[A-Za-z0-9_-]{22}-[A-Za-z0-9_-]{16}$/);
  assert.equal(s.inviteExpiresAt, new Date(NOW + 7 * 86400000).toISOString());
  assert.deepEqual(Object.keys(j.items).sort(), Object.keys(kyoto).sort());
  assert.equal(j.items.trip.by, s.memberId);
  assert.equal(j.items.trip.v, 1);
  assert.deepEqual(j.members.map((m) => m.name), ['Nusrat', 'Rita']);
  // Kept until 30 days after the trip ends.
  assert.equal(j.expiresAt, new Date(Date.parse('2027-04-18T23:59:59Z') + 30 * 86400000).toISOString());
  // No secret of another member, no invite hash, ever.
  const text = JSON.stringify(j);
  assert.ok(!text.includes(s.secret));
  assert.ok(!text.includes('Hash'));
});

test('a change reaches the other phone with its author; only what changed since is sent', async () => {
  const w = world();
  const { a, b, A, B, s, j } = await shared(w);
  w.now += 60000;
  const r = await w.ask('/v1/group/sync', { ...B, since: j.seq,
    changes: [{ key: 'expense:e2', base: 0, data: { title: 'Dinner', amount: 9000, currency: 'JPY' } }] }, b);
  assert.deepEqual(r.json.applied, [{ key: 'expense:e2', v: 1 }]);
  assert.deepEqual(r.json.conflicts, []);
  const seen = await w.ask('/v1/group/sync', { ...A, since: s.seq, changes: [] }, a);
  assert.deepEqual(Object.keys(seen.json.items), ['expense:e2']);
  assert.equal(seen.json.items['expense:e2'].by, B.memberId);
  assert.equal(seen.json.items['expense:e2'].at, NOW + 60000);
  assert.equal(seen.json.members.find((m) => m.name === 'Rita').seenAt, NOW + 60000);
});

test('two people editing the same item: the second gets a conflict, never a silent overwrite', async () => {
  const w = world();
  const { a, b, A, B } = await shared(w);
  const mine = { ...kyoto.trip, start: '2027-04-13', end: '2027-04-19' };
  const theirs = { ...kyoto.trip, start: '2027-04-11' };
  const first = await w.ask('/v1/group/sync', { ...A, since: 0, changes: [{ key: 'trip', base: 1, data: mine }] }, a);
  assert.deepEqual(first.json.applied, [{ key: 'trip', v: 2 }]);
  const second = await w.ask('/v1/group/sync', { ...B, since: 0, changes: [{ key: 'trip', base: 1, data: theirs }] },
    b);
  assert.deepEqual(second.json.applied, []);
  assert.deepEqual(second.json.conflicts, [{ key: 'trip',
    theirs: { data: mine, v: 2, by: A.memberId, at: NOW } }]);
  // "Keep mine": sent again on the version seen; "use theirs" sends nothing.
  const kept = await w.ask('/v1/group/sync', { ...B, since: 0, changes: [{ key: 'trip', base: 2, data: theirs }] }, b);
  assert.deepEqual(kept.json.applied, [{ key: 'trip', v: 3 }]);
  // The same value sent on an old version is not a conflict.
  const same = await w.ask('/v1/group/sync', { ...A, since: 0, changes: [{ key: 'trip', base: 1, data: theirs }] }, a);
  assert.deepEqual(same.json.applied, [{ key: 'trip', v: 3 }]);
  assert.deepEqual(same.json.conflicts, []);
  // Deleting an expense someone else changed meanwhile is a conflict too.
  await w.ask('/v1/group/sync', { ...A, since: 0, changes: [{ key: 'expense:e1', base: 1,
    data: { ...kyoto['expense:e1'], amount: 3500 } }] }, a);
  const del = await w.ask('/v1/group/sync', { ...B, since: 0, changes: [{ key: 'expense:e1', base: 1, data: null }] },
    b);
  assert.equal(del.json.conflicts[0].theirs.data.amount, 3500);
});

test('leaving ends access at once; the others see who left; the last one out deletes the trip', async () => {
  const w = world();
  const { a, b, A, B } = await shared(w);
  assert.deepEqual((await w.ask('/v1/group/leave', B, b)).json, { left: true, deleted: false });
  const after = await w.ask('/v1/group/sync', { ...B, since: 0, changes: [] }, b);
  assert.equal(after.status, 404);
  assert.equal(after.json.error, 'group-gone');
  const still = await w.ask('/v1/group/sync', { ...A, since: 0, changes: [] }, a);
  assert.deepEqual(still.json.left.map((l) => l.name), ['Rita']);
  assert.deepEqual(still.json.members.map((m) => m.name), ['Nusrat']);
  assert.deepEqual((await w.ask('/v1/group/leave', A, a)).json, { left: true, deleted: true });
  const [x] = w.env.GROUPS.objects.values();
  assert.equal(x.storage.data.size, 0);
  assert.equal(x.storage.alarmAt, null);
});

test('invitations expire after 7 days; a new one replaces the old; a wrong secret is not a member', async () => {
  const w = world();
  const { a, A, s } = await shared(w);
  w.now += 8 * 86400000;
  const c = await w.register();
  assert.equal((await w.ask('/v1/group/join', { name: 'Ana', invite: s.invite }, c)).json.error,
    'group-invite-invalid');
  const fresh = await w.ask('/v1/group/invite', A, a);
  assert.equal(fresh.status, 200);
  assert.notEqual(fresh.json.invite, s.invite);
  assert.equal((await w.ask('/v1/group/join', { name: 'Ana', invite: fresh.json.invite }, c)).status, 200);
  assert.equal((await w.ask('/v1/group/join', { name: 'Bo', invite: s.invite }, c)).json.error,
    'group-invite-invalid');
  const wrong = await w.ask('/v1/group/sync', { ...A, secret: 'x'.repeat(43), since: 0, changes: [] }, a);
  assert.equal(wrong.json.error, 'group-gone');
  assert.equal((await w.ask('/v1/group/join', { name: 'Bo', invite: 'TB1-nope' }, c)).json.error,
    'group-invite-invalid');
});

test('deleted 30 days after the trip ends, even if nobody leaves; switched off, members still sync and leave',
  async () => {
    const w = world();
    const { a, A } = await shared(w);
    w.env.GROUPS_ENABLED = 'false';
    assert.equal((await w.ask('/v1/group/sync', { ...A, since: 0, changes: [] }, a)).status, 200);
    w.now = Date.parse('2027-04-18T23:59:59Z') + 29 * 86400000;
    await w.env.GROUPS.tick();
    const [x] = w.env.GROUPS.objects.values();
    assert.ok(x.storage.data.size > 0);
    w.now += 2 * 86400000;
    await w.env.GROUPS.tick();
    assert.equal(x.storage.data.size, 0);
    // (The install token has expired by then too: a fresh one.)
    assert.equal((await w.ask('/v1/group/sync', { ...A, since: 0, changes: [] }, await w.register())).json.error,
      'group-gone');
  });

test('inputs are checked: keys, sizes, names, member count', async () => {
  const w = world();
  const t = await w.register();
  const bad = async (body) => (await w.ask('/v1/group/share', body, t)).json.error;
  assert.equal(await bad({ name: 'A', items: { plan: {} } }), 'bad-group');
  assert.equal(await bad({ name: 'A', items: { trip: {}, wallet: {} } }), 'bad-group');
  assert.equal(await bad({ name: 'A', items: { trip: { notes: 'x'.repeat(5000) } } }), 'bad-group');
  assert.equal(await bad({ name: '<b>', items: kyoto }), 'bad-group');
  assert.equal(await bad({ name: 'http://x.y', items: kyoto }), 'bad-group');
  assert.equal((await w.ask('/v1/group/share', { name: 'A', items: kyoto })).status, 401);
  assert.deepEqual(parseInvite(' TB1-AAAAAAAAAAAAAAAAAAAAAA-BBBBBBBBBBBBBBBB\n'),
    { groupId: 'AAAAAAAAAAAAAAAAAAAAAA', code: 'BBBBBBBBBBBBBBBB' });
  // Twelve members at most.
  const s = (await w.ask('/v1/group/share', { name: 'A', items: kyoto }, t)).json;
  for (let i = 0; i < 11; i++) {
    const p = await w.register();
    assert.equal((await w.ask('/v1/group/join', { name: `P${i}`, invite: s.invite }, p)).status, 200);
  }
  const late = await w.register();
  assert.equal((await w.ask('/v1/group/join', { name: 'Late', invite: s.invite }, late)).json.error, 'group-full');
});

// GRP-03: where everyone is, and a meeting point.
const iso = (t) => new Date(t).toISOString();
const HOUR = 3600000;

test('GRP-03: each member opts in; positions end on time or on stop; an old one shows when it was taken', async () => {
  const w = world();
  const { a, b, A, B } = await shared(w);
  // Nobody shows anything until they choose to.
  let r = await w.ask('/v1/group/where', { ...B }, b);
  assert.equal(r.status, 200, JSON.stringify(r.json));
  assert.deepEqual(r.json.positions, []);
  r = await w.ask('/v1/group/where', { ...A, position: { lat: 35.0050123456, lng: 135.764, acc: 12,
    until: iso(w.now + HOUR) } }, a);
  assert.equal(r.status, 200, JSON.stringify(r.json));
  // Rita sees Nusrat's position, rounded to about a metre, with when it was taken and until when.
  r = await w.ask('/v1/group/where', { ...B }, b);
  assert.deepEqual(r.json.positions.map((p) => [p.name, p.lat, p.lng, p.acc, p.at, p.until]),
    [['Nusrat', 35.00501, 135.764, 12, iso(NOW), iso(NOW + HOUR)]]);
  // Twenty minutes later nothing new arrived: still the same time of taking (last seen, not present).
  w.now += 20 * 60000;
  r = await w.ask('/v1/group/where', { ...B }, b);
  assert.equal(r.json.positions[0].at, iso(NOW));
  // Past its time it is gone, from the answer and from storage (the alarm).
  w.now = NOW + HOUR + 1;
  await w.env.GROUPS.tick();
  const x = [...w.env.GROUPS.objects.values()][0];
  assert.equal(x.storage.data.has('where'), false);
  assert.deepEqual((await w.ask('/v1/group/where', { ...B }, b)).json.positions, []);
  // Stopping takes it away at once.
  await w.ask('/v1/group/where', { ...B, position: { lat: 35, lng: 135.7, until: iso(w.now + HOUR) } }, b);
  assert.equal((await w.ask('/v1/group/where', { ...A }, a)).json.positions.length, 1);
  r = await w.ask('/v1/group/where', { ...B, stop: true }, b);
  assert.deepEqual(r.json.positions, []);
  // Never longer than 12 hours, whatever the phone asks.
  r = await w.ask('/v1/group/where', { ...A, position: { lat: 35, lng: 135.7, until: iso(w.now + 48 * HOUR) } }, a);
  assert.equal(r.json.positions[0].until, iso(w.now + 12 * HOUR));
});

test('GRP-03: a meeting point with its time reaches everyone; it ends 3 hours after; leaving takes a position away',
  async () => {
    const w = world();
    const { a, b, A, B } = await shared(w);
    const meetAt = iso(NOW + 2 * HOUR);
    let r = await w.ask('/v1/group/point', { ...A, point: { lat: 35.00503, lng: 135.76488, label: 'Nishiki Market, east gate', meetAt } }, a);
    assert.equal(r.status, 200, JSON.stringify(r.json));
    r = await w.ask('/v1/group/where', { ...B }, b);
    assert.deepEqual({ ...r.json.point }, { lat: 35.00503, lng: 135.76488, label: 'Nishiki Market, east gate',
      meetAt, by: A.memberId, byName: 'Nusrat', at: iso(NOW) });
    // Rita moves it; Nusrat sees who did.
    r = await w.ask('/v1/group/point', { ...B, point: { lat: 35.0037, lng: 135.7681, label: 'Shijo bridge', meetAt: null } }, b);
    assert.equal((await w.ask('/v1/group/where', { ...A }, a)).json.point.byName, 'Rita');
    // A point with no time lasts a day; with a time, three hours past it.
    w.now += 24 * HOUR + 1;
    await w.env.GROUPS.tick();
    assert.equal((await w.ask('/v1/group/where', { ...A }, a)).json.point, null);
    await w.ask('/v1/group/point', { ...A, point: { lat: 35, lng: 135.7, label: 'Station', meetAt: iso(w.now + HOUR) } }, a);
    w.now += 4 * HOUR;
    assert.equal((await w.ask('/v1/group/where', { ...B }, b)).json.point, null);
    // Cleared by anyone, at once.
    await w.ask('/v1/group/point', { ...A, point: { lat: 35, lng: 135.7, label: 'Station', meetAt: null } }, a);
    assert.equal((await w.ask('/v1/group/point', { ...B, point: null }, b)).json.point, null);
    // Leaving takes the position with it.
    await w.ask('/v1/group/where', { ...B, position: { lat: 35, lng: 135.7, until: iso(w.now + HOUR) } }, b);
    await w.ask('/v1/group/leave', { ...B }, b);
    assert.deepEqual((await w.ask('/v1/group/where', { ...A }, a)).json.positions, []);
    // A member no longer in the trip reads nothing.
    assert.equal((await w.ask('/v1/group/where', { ...B }, b)).json.error, 'group-gone');
  });

test('GRP-03: inputs are checked; switched off, nobody starts showing a position, but stopping works', async () => {
  const w = world();
  const { a, A } = await shared(w);
  const bad = async (body) => (await w.ask('/v1/group/where', { ...A, ...body }, a)).json.error;
  assert.equal(await bad({ position: { lat: 91, lng: 0, until: iso(w.now + HOUR) } }), 'bad-group');
  assert.equal(await bad({ position: { lat: 10, lng: 'x', until: iso(w.now + HOUR) } }), 'bad-group');
  assert.equal(await bad({ position: { lat: 10, lng: 10, until: iso(w.now - 1) } }), 'bad-group');
  const badPoint = async (point) => (await w.ask('/v1/group/point', { ...A, point }, a)).json.error;
  assert.equal(await badPoint({ lat: 10, lng: 10, label: '' }), 'bad-group');
  assert.equal(await badPoint({ lat: 10, lng: 10, label: 'x'.repeat(81) }), 'bad-group');
  assert.equal(await badPoint({ lat: 10, lng: 10, label: 'a\nb' }), 'bad-group');
  assert.equal(await badPoint({ lat: 10, lng: 10, label: 'Gate', meetAt: iso(w.now + 3 * 86400000) }), 'bad-group');
  assert.equal((await w.ask('/v1/group/where', { ...A, secret: 'x'.repeat(43) }, a)).json.error, 'group-gone');
  await w.ask('/v1/group/where', { ...A, position: { lat: 10, lng: 10, until: iso(w.now + HOUR) } }, a);
  w.env.GROUPS_ENABLED = 'false';
  assert.equal(await bad({ position: { lat: 10, lng: 10, until: iso(w.now + HOUR) } }), 'group-off');
  assert.equal(await badPoint({ lat: 10, lng: 10, label: 'Gate' }), 'group-off');
  const r = await w.ask('/v1/group/where', { ...A, stop: true }, a);
  assert.equal(r.status, 200);
  assert.deepEqual(r.json.positions, []);
});
