// GRP-01: a trip shared across phones.  One Durable Object per shared trip holds what its members share (the
// trip's details, plan, budget, travellers' names and shared costs; never wallet items, medicines, child cards or
// conversations), who made each change, and its members.  Every item has a version: a change made on an older
// version than the server's is not applied but returned as a conflict, which the traveller resolves on the phone
// (keep mine / use theirs), so nobody's edit is silently overwritten.  Joining needs an invitation code that
// expires after 7 days; leaving ends a member's access at once; the whole trip is deleted when the last member
// leaves, or 30 days after the trip ends (a year after it was shared when it has no dates).
//
// GRP-03: where everyone is, and a meeting point.  Each member chooses to show the others their position for a
// limited time (at most 12 hours), and can stop at any time; only positions still within their time are ever
// returned, with the time they were taken, so a member whose phone has gone quiet shows as last seen, never as
// present.  A meeting point (a place the member setting it stands at, a label and an optional time) is kept until
// three hours after its time (a day when it has none).  Positions and the point live apart from the shared items
// ('where'), are never versioned, and go when their time ends, when a member stops or leaves, or with the trip.
//
// GRP-04: group decisions.  A member asks the group a question with two to six options (Lina can draft them); each
// member has one vote and can change it until the vote is counted.  Members may declare needs for group choices
// (step-free access, vegetarian, vegan, halal, gluten-free); an option marked as not meeting a need a current member
// declared is ruled out, with the reason, and votes for it are not counted.  The result is worked out here, once,
// so every phone and Lina show the same count: the most votes among the options not ruled out, or a tie.  A vote
// is kept a day after it is counted (or closes); needs go when the member leaves, or with the trip.
import { randomToken, sha256hex } from './checkin.js';

export class GroupError extends Error {
  constructor(status, code, message) {
    super(message);
    this.status = status;
    this.code = code;
  }
}

const bad = (message) => new GroupError(400, 'bad-group', message);

export const INVITE_DAYS = 7;
export const KEEP_AFTER_END_DAYS = 30;
export const KEEP_UNDATED_DAYS = 365;
export const MAX_MEMBERS = 12;
export const MAX_ITEMS = 300;
const MAX_ITEM_CHARS = 4000;
const MAX_TOTAL_CHARS = 110000;
const MAX_CHANGES = 60;
const DAY = 86400000;

const GROUP_ID = /^[A-Za-z0-9_-]{22}$/;
const MEMBER_ID = /^[A-Za-z0-9_-]{16}$/;
const SECRET = /^[A-Za-z0-9_-]{43}$/;
const CODE = /^[A-Za-z0-9_-]{16}$/;
const ITEM_KEY = /^(?:trip|plan|budget|costs|(?:traveler|expense):[A-Za-z0-9_-]{1,40})$/;
const DATE = /^\d{4}-\d{2}-\d{2}$/;

/** An invitation as the traveller passes it on: the trip's id and a one-time code. */
export const inviteText = (groupId, code) => `TB1-${groupId}-${code}`;

export function parseInvite(v) {
  const m = typeof v === 'string' ? /^\s*TB1-([A-Za-z0-9_-]{22})-([A-Za-z0-9_-]{16})\s*$/.exec(v) : null;
  if (!m) throw new GroupError(400, 'group-invite-invalid', 'This invitation is not valid.');
  return { groupId: m[1], code: m[2] };
}

export function checkName(v) {
  const n = typeof v === 'string' ? v.trim() : '';
  if (n.length < 1 || n.length > 40 || !/^[\p{L}\p{M}\p{N}' .-]+$/u.test(n)) {
    throw bad('name: 1 to 40 letters, digits, spaces, apostrophes, dots or hyphens.');
  }
  return n;
}

export function checkAccess(b) {
  if (!GROUP_ID.test(b?.groupId ?? '') || !MEMBER_ID.test(b?.memberId ?? '') || !SECRET.test(b?.secret ?? '')) {
    throw bad('groupId, memberId and secret are required.');
  }
  return { groupId: b.groupId, memberId: b.memberId, secret: b.secret };
}

function checkData(key, data) {
  if (data === null) return null;
  if (typeof data !== 'object' || Array.isArray(data)) throw bad(`${key}: data must be an object or null.`);
  if (JSON.stringify(data).length > MAX_ITEM_CHARS) throw bad(`${key}: too large.`);
  return data;
}

/** The items a trip is shared with: every key valid, the data objects small. */
export function checkItems(items) {
  if (typeof items !== 'object' || items === null || Array.isArray(items)) throw bad('items must be an object.');
  const keys = Object.keys(items);
  if (!keys.includes('trip')) throw bad('items must include trip.');
  if (keys.length > MAX_ITEMS) throw new GroupError(413, 'group-too-large', 'This trip is too large to share.');
  const out = {};
  for (const k of keys) {
    if (!ITEM_KEY.test(k)) throw bad(`unknown item ${k}.`);
    const d = checkData(k, items[k]);
    if (d !== null) out[k] = d;
  }
  return out;
}

export function checkChanges(v) {
  if (!Array.isArray(v) || v.length > MAX_CHANGES) throw bad(`changes: a list of at most ${MAX_CHANGES}.`);
  return v.map((c) => {
    if (!ITEM_KEY.test(c?.key ?? '')) throw bad('change: unknown key.');
    if (!Number.isInteger(c.base) || c.base < 0) throw bad('change: base must be a version.');
    return { key: c.key, base: c.base, data: checkData(c.key, c.data ?? null) };
  });
}

/** When a shared trip is deleted: 30 days after it ends, a year after sharing without dates. */
export function expiryFor(items, now) {
  const end = items.trip?.end;
  if (typeof end === 'string' && DATE.test(end)) {
    const t = Date.parse(`${end}T23:59:59Z`) + KEEP_AFTER_END_DAYS * DAY;
    // Never sooner than a day, never later than a year and a half.
    return Math.min(Math.max(t, now + DAY), now + 550 * DAY);
  }
  return now + KEEP_UNDATED_DAYS * DAY;
}

export const MAX_WHERE_HOURS = 12;
const POINT_AFTER_MEET = 3 * 3600000;
const POINT_UNTIMED = DAY;
const HOUR = 3600000;

const num = (v, lo, hi, what) => {
  if (typeof v !== 'number' || !Number.isFinite(v) || v < lo || v > hi) throw bad(`${what} out of range.`);
  return v;
};
// About a metre: no more precise than a phone's position, no less useful.
const round5 = (v) => Math.round(v * 1e5) / 1e5;

/** A position a member shows the group, with when it was taken and until when it may be shown. */
export function checkPosition(p, now) {
  if (typeof p !== 'object' || p === null) throw bad('position must be an object.');
  const lat = round5(num(p.lat, -90, 90, 'lat'));
  const lng = round5(num(p.lng, -180, 180, 'lng'));
  const acc = Math.round(num(p.acc ?? 0, 0, 100000, 'acc'));
  const until = Date.parse(p.until ?? '');
  if (!Number.isFinite(until) || until <= now) throw bad('until must be a time in the future.');
  return { lat, lng, acc, until: Math.min(until, now + MAX_WHERE_HOURS * HOUR) };
}

/** A meeting point: where, a short label, and (optionally) when. */
export function checkPoint(p, now) {
  if (typeof p !== 'object' || p === null) throw bad('point must be an object.');
  const label = typeof p.label === 'string' ? p.label.trim() : '';
  if (label.length < 1 || label.length > 80 || /[\u0000-\u001f\u007f]/.test(label)) throw bad('label: 1 to 80 characters.');
  let meetAt = null;
  if (p.meetAt !== undefined && p.meetAt !== null) {
    meetAt = Date.parse(p.meetAt);
    if (!Number.isFinite(meetAt) || meetAt < now - HOUR || meetAt > now + 2 * DAY) {
      throw bad('meetAt must be within the next two days.');
    }
  }
  return {
    lat: round5(num(p.lat, -90, 90, 'lat')),
    lng: round5(num(p.lng, -180, 180, 'lng')),
    label,
    meetAt,
  };
}

export const NEEDS = ['stepFree', 'vegetarian', 'vegan', 'halal', 'glutenFree'];
const MAX_VOTE_DAYS = 2;
const KEEP_COUNTED = DAY;

const text = (v, lo, hi, what) => {
  const t = typeof v === 'string' ? v.trim() : '';
  if (t.length < lo || t.length > hi || /[\u0000-\u001f\u007f]/.test(t)) throw bad(`${what}: ${lo} to ${hi} characters.`);
  return t;
};

/** A member's needs for group choices: a subset of NEEDS, in NEEDS' order. */
export function checkNeeds(v) {
  if (!Array.isArray(v) || v.some((n) => !NEEDS.includes(n))) throw bad(`needs: any of ${NEEDS.join(', ')}.`);
  return NEEDS.filter((n) => v.includes(n));
}

/** A question for the group: 2-6 options, each naming the needs it does not meet. */
export function checkPoll(p, now) {
  if (typeof p !== 'object' || p === null) throw bad('vote must be an object.');
  const question = text(p.question, 1, 120, 'question');
  if (!Array.isArray(p.options) || p.options.length < 2 || p.options.length > 6) throw bad('options: 2 to 6.');
  const options = p.options.map((o) => {
    if (typeof o !== 'object' || o === null) throw bad('option must be an object.');
    const note = o.note === undefined || o.note === null || o.note === '' ? null : text(o.note, 1, 120, 'note');
    return { label: text(o.label, 1, 80, 'label'), note, fails: checkNeeds(o.fails ?? []) };
  });
  const labels = new Set(options.map((o) => o.label.toLowerCase()));
  if (labels.size !== options.length) throw bad('options must differ.');
  let closesAt = null;
  if (p.closesAt !== undefined && p.closesAt !== null) {
    closesAt = Date.parse(p.closesAt);
    if (!Number.isFinite(closesAt) || closesAt <= now || closesAt > now + MAX_VOTE_DAYS * DAY) {
      throw bad('closesAt must be within the next two days.');
    }
  }
  return { question, options, closesAt };
}

const same = (a, b) => JSON.stringify(a ?? null) === JSON.stringify(b ?? null);

export class SharedTrip {
  constructor(ctx, env, deps = {}) {
    this.storage = ctx.storage;
    this.env = env;
    this.now = deps.now ?? Date.now;
  }

  async fetch(request) {
    const path = new URL(request.url).pathname;
    const body = await request.json();
    const handler = {
      '/create': () => this.create(body),
      '/join': () => this.join(body),
      '/invite': () => this.invite(body),
      '/sync': () => this.sync(body),
      '/leave': () => this.leave(body),
      '/where': () => this.where(body),
      '/point': () => this.point(body),
      '/vote': () => this.vote(body),
    }[path];
    if (!handler) return Response.json({ ok: false, error: 'unknown' }, { status: 404 });
    return Response.json(await handler());
  }

  async state() {
    return (await this.storage.get('group')) ?? null;
  }

  async save(g) {
    if (JSON.stringify(g).length > MAX_TOTAL_CHARS) return false;
    await this.storage.put('group', g);
    await this.storage.setAlarm(g.expiresAt);
    return true;
  }

  /** The member named, if the secret is theirs. */
  async member(g, memberId, secret) {
    const m = g?.members?.[memberId];
    if (!m) return null;
    return m.secretHash === (await sha256hex(`member:${secret}`)) ? m : null;
  }

  view(g, since = 0) {
    const changed = {};
    for (const [k, it] of Object.entries(g.items)) {
      if (it.seq > since) changed[k] = { data: it.data, v: it.v, by: it.by, at: it.at };
    }
    return {
      seq: g.seq,
      expiresAt: new Date(g.expiresAt).toISOString(),
      members: Object.entries(g.members).map(([id, m]) => ({ id, name: m.name, joinedAt: m.joined, seenAt: m.seen })),
      left: g.left.slice(-20),
      items: changed,
    };
  }

  async create(b) {
    if (await this.state()) return { ok: false, error: 'exists' };
    const now = this.now();
    const g = { created: now, seq: 0, members: {}, left: [], items: {}, invite: null, expiresAt: expiryFor(b.items, now) };
    g.members[b.memberId] = { name: b.name, secretHash: await sha256hex(`member:${b.secret}`), joined: now, seen: now };
    for (const [k, data] of Object.entries(b.items)) {
      g.seq += 1;
      g.items[k] = { data, v: 1, by: b.memberId, at: now, seq: g.seq };
    }
    g.invite = { hash: await sha256hex(`invite:${b.code}`), expires: now + INVITE_DAYS * DAY, by: b.memberId };
    if (!(await this.save(g))) return { ok: false, error: 'too-large' };
    return { ok: true, inviteExpiresAt: new Date(g.invite.expires).toISOString(), ...this.view(g) };
  }

  async join(b) {
    const g = await this.state();
    const now = this.now();
    if (!g || !g.invite || g.invite.expires <= now || g.invite.hash !== (await sha256hex(`invite:${b.code}`))) {
      return { ok: false, error: 'invite' };
    }
    if (Object.keys(g.members).length >= MAX_MEMBERS) return { ok: false, error: 'full' };
    g.members[b.memberId] = { name: b.name, secretHash: await sha256hex(`member:${b.secret}`), joined: now, seen: now };
    await this.save(g);
    return { ok: true, ...this.view(g) };
  }

  /** A new invitation; the one before stops working. */
  async invite(b) {
    const g = await this.state();
    if (!(await this.member(g, b.memberId, b.secret))) return { ok: false, error: 'gone' };
    const now = this.now();
    g.invite = { hash: await sha256hex(`invite:${b.code}`), expires: now + INVITE_DAYS * DAY, by: b.memberId };
    await this.save(g);
    return { ok: true, inviteExpiresAt: new Date(g.invite.expires).toISOString() };
  }

  async sync(b) {
    const g = await this.state();
    const m = await this.member(g, b.memberId, b.secret);
    if (!m) return { ok: false, error: 'gone' };
    const now = this.now();
    m.seen = now;
    const applied = [];
    const conflicts = [];
    for (const c of b.changes) {
      const cur = g.items[c.key];
      const v = cur?.v ?? 0;
      if (c.base === v || same(cur?.data, c.data)) {
        if (!same(cur?.data, c.data)) {
          const count = Object.values(g.items).filter((it) => it.data !== null).length;
          if (!cur && count >= MAX_ITEMS) {
            conflicts.push({ key: c.key, error: 'too-large' });
            continue;
          }
          g.seq += 1;
          g.items[c.key] = { data: c.data, v: v + 1, by: b.memberId, at: now, seq: g.seq };
        }
        applied.push({ key: c.key, v: g.items[c.key]?.v ?? 0 });
      } else {
        conflicts.push({ key: c.key, theirs: { data: cur?.data ?? null, v, by: cur?.by ?? null, at: cur?.at ?? null } });
      }
    }
    if (g.items.trip) g.expiresAt = expiryFor({ trip: g.items.trip.data }, now);
    if (!(await this.save(g))) return { ok: false, error: 'too-large' };
    return { ok: true, applied, conflicts, ...this.view(g, b.since) };
  }

  async leave(b) {
    const g = await this.state();
    const m = await this.member(g, b.memberId, b.secret);
    if (!m) return { ok: true, left: true };
    delete g.members[b.memberId];
    const w = await this.whereState();
    if (w.positions[b.memberId]) {
      delete w.positions[b.memberId];
      await this.saveWhere(w, g);
    }
    const v = await this.voteState();
    if (v.needs[b.memberId] || v.poll?.ballots[b.memberId] !== undefined) {
      delete v.needs[b.memberId];
      if (v.poll) delete v.poll.ballots[b.memberId];
      await this.saveVote(v, g);
    }
    if (Object.keys(g.members).length === 0) {
      await this.storage.deleteAll();
      await this.storage.deleteAlarm();
      return { ok: true, left: true, deleted: true };
    }
    g.left.push({ id: b.memberId, name: m.name, at: this.now() });
    await this.save(g);
    return { ok: true, left: true };
  }

  async alarm() {
    const g = await this.state();
    if (!g || g.expiresAt <= this.now()) return this.storage.deleteAll();
    // Positions, a meeting point and a counted vote past their time go now, not at the next visit.
    await this.saveWhere(await this.whereState(), g);
    await this.saveVote(await this.voteState(), g);
  }

  /** Sets the alarm for the first of: the trip's end, a position or point's end, a counted vote's end. */
  async arm(g) {
    const w = (await this.storage.get('where')) ?? { positions: {}, point: null };
    const v = await this.storage.get('vote');
    const ends = [...Object.values(w.positions).map((p) => p.until), ...(w.point ? [w.point.ends] : []),
      ...(v?.poll ? [pollEnds(v.poll)] : [])];
    await this.storage.setAlarm(Math.min(g.expiresAt, ...ends));
  }

  /** Positions and the meeting point, without anything past its time. */
  async whereState() {
    const w = (await this.storage.get('where')) ?? { positions: {}, point: null };
    const now = this.now();
    for (const [id, p] of Object.entries(w.positions)) if (p.until <= now) delete w.positions[id];
    if (w.point && w.point.ends <= now) w.point = null;
    return w;
  }

  /** Stores (or deletes) the positions and point, and sets the alarm for the first to end. */
  async saveWhere(w, g) {
    const ends = [...Object.values(w.positions).map((p) => p.until), ...(w.point ? [w.point.ends] : [])];
    if (ends.length === 0) await this.storage.delete('where');
    else await this.storage.put('where', w);
    await this.arm(g);
  }

  /** Members' needs and the group's vote, without a vote past its time. */
  async voteState() {
    const v = (await this.storage.get('vote')) ?? { needs: {}, poll: null };
    if (v.poll && pollEnds(v.poll) <= this.now()) v.poll = null;
    return v;
  }

  async saveVote(v, g) {
    if (!v.poll && Object.keys(v.needs).length === 0) await this.storage.delete('vote');
    else await this.storage.put('vote', v);
    await this.arm(g);
  }

  voteView(g, v) {
    const now = this.now();
    const names = (id) => g.members[id]?.name;
    const needs = Object.entries(v.needs)
      .filter(([id, n]) => g.members[id] && n.length)
      .map(([id, n]) => ({ id, name: names(id), needs: n }));
    const p = v.poll;
    if (!p) return { needs, poll: null };
    const closed = p.closedAt !== null || (p.closesAt !== null && p.closesAt <= now);
    const options = p.options.map((o, i) => {
      const ruledOut = [];
      for (const m of needs) for (const n of o.fails) if (m.needs.includes(n)) ruledOut.push({ id: m.id, name: m.name, need: n });
      const votes = Object.entries(p.ballots)
        .filter(([id, c]) => c === i && g.members[id])
        .map(([id]) => ({ id, name: names(id) }));
      return { label: o.label, note: o.note, fails: o.fails, ruledOut, votes };
    });
    // Counted: votes for options not ruled out.  The most votes wins; equal most is a tie.
    const counts = options.map((o) => (o.ruledOut.length ? 0 : o.votes.length));
    const top = Math.max(...counts);
    const leaders = top > 0 ? counts.flatMap((c, i) => (c === top ? [i] : [])) : [];
    const counted = counts.reduce((a, c) => a + c, 0);
    const voted = new Set(options.flatMap((o) => (o.ruledOut.length ? [] : o.votes.map((x) => x.id))));
    return {
      needs,
      poll: {
        id: p.id, question: p.question, by: p.by, byName: names(p.by) ?? p.byName,
        at: new Date(p.at).toISOString(),
        closesAt: p.closesAt === null ? null : new Date(p.closesAt).toISOString(),
        closed,
        closedAt: closed ? new Date(p.closedAt ?? p.closesAt).toISOString() : null,
        closedBy: p.closedBy ?? null, closedByName: p.closedBy ? (names(p.closedBy) ?? p.closedByName) : null,
        options,
        result: {
          counted,
          winner: leaders.length === 1 ? leaders[0] : null,
          tied: leaders.length > 1 ? leaders : [],
          waiting: Object.entries(g.members).filter(([id]) => !voted.has(id)).map(([id, m]) => ({ id, name: m.name })),
        },
      },
    };
  }

  /** Reads the vote, or: opens a new one, casts (or withdraws) this member's vote, counts it, sets needs. */
  async vote(b) {
    const g = await this.state();
    const m = await this.member(g, b.memberId, b.secret);
    if (!m) return { ok: false, error: 'gone' };
    const v = await this.voteState();
    const now = this.now();
    const view = () => this.voteView(g, v).poll;
    if (b.op === 'needs') {
      if (b.needs.length) v.needs[b.memberId] = b.needs;
      else delete v.needs[b.memberId];
    } else if (b.op === 'open') {
      const cur = view();
      if (cur && !cur.closed && cur.by !== b.memberId) return { ok: false, error: 'vote-changed' };
      v.poll = { id: randomToken(6), ...b.poll, by: b.memberId, byName: m.name, at: now,
        closedAt: null, closedBy: null, closedByName: null, ballots: {} };
    } else if (b.op === 'cast' || b.op === 'close') {
      const cur = view();
      if (!cur || cur.id !== b.pollId || cur.closed) return { ok: false, error: 'vote-changed' };
      if (b.op === 'close') {
        Object.assign(v.poll, { closedAt: now, closedBy: b.memberId, closedByName: m.name });
      } else if (b.option === null) {
        delete v.poll.ballots[b.memberId];
      } else {
        if (b.option >= cur.options.length || cur.options[b.option].ruledOut.length) {
          return { ok: false, error: 'vote-changed' };
        }
        v.poll.ballots[b.memberId] = b.option;
      }
    }
    await this.saveVote(v, g);
    return { ok: true, ...this.voteView(g, v) };
  }

  whereView(g, w) {
    const positions = [];
    for (const [id, p] of Object.entries(w.positions)) {
      const m = g.members[id];
      if (!m) continue;
      positions.push({ id, name: m.name, lat: p.lat, lng: p.lng, acc: p.acc,
        at: new Date(p.at).toISOString(), until: new Date(p.until).toISOString() });
    }
    const pt = w.point;
    return {
      positions,
      point: pt && {
        lat: pt.lat, lng: pt.lng, label: pt.label, meetAt: pt.meetAt === null ? null : new Date(pt.meetAt).toISOString(),
        by: pt.by, byName: g.members[pt.by]?.name ?? pt.byName, at: new Date(pt.at).toISOString(),
      },
    };
  }

  /** Shows the group where this member is (share), stops showing it (stop), or only reads. */
  async where(b) {
    const g = await this.state();
    if (!(await this.member(g, b.memberId, b.secret))) return { ok: false, error: 'gone' };
    const w = await this.whereState();
    const now = this.now();
    if (b.stop) delete w.positions[b.memberId];
    else if (b.position) w.positions[b.memberId] = { ...b.position, at: now };
    await this.saveWhere(w, g);
    return { ok: true, ...this.whereView(g, w) };
  }

  /** Sets (or clears, with null) the group's meeting point. */
  async point(b) {
    const g = await this.state();
    const m = await this.member(g, b.memberId, b.secret);
    if (!m) return { ok: false, error: 'gone' };
    const w = await this.whereState();
    const now = this.now();
    w.point = b.point && {
      ...b.point, by: b.memberId, byName: m.name, at: now,
      ends: b.point.meetAt === null ? now + POINT_UNTIMED : b.point.meetAt + POINT_AFTER_MEET,
    };
    await this.saveWhere(w, g);
    return { ok: true, ...this.whereView(g, w) };
  }
}

/** When a vote is deleted: a day after it was counted or closed (two days plus one when it never is). */
function pollEnds(p) {
  return (p.closedAt ?? p.closesAt ?? p.at + MAX_VOTE_DAYS * DAY) + KEEP_COUNTED;
}

/** Fresh identifiers for a new shared trip, member and invitation. */
export const newGroupId = () => randomToken(16);
export const newMemberId = () => randomToken(12);
export const newSecret = () => randomToken(32);
export const newCode = () => randomToken(12);
