// GRP-01: a trip shared across phones.  One Durable Object per shared trip holds what its members share (the
// trip's details, plan, budget, travellers' names and shared costs; never wallet items, medicines, child cards or
// conversations), who made each change, and its members.  Every item has a version: a change made on an older
// version than the server's is not applied but returned as a conflict, which the traveller resolves on the phone
// (keep mine / use theirs), so nobody's edit is silently overwritten.  Joining needs an invitation code that
// expires after 7 days; leaving ends a member's access at once; the whole trip is deleted when the last member
// leaves, or 30 days after the trip ends (a year after it was shared when it has no dates).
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
    if (g && g.expiresAt > this.now()) return this.storage.setAlarm(g.expiresAt);
    await this.storage.deleteAll();
  }
}

/** Fresh identifiers for a new shared trip, member and invitation. */
export const newGroupId = () => randomToken(16);
export const newMemberId = () => randomToken(12);
export const newSecret = () => randomToken(32);
export const newCode = () => randomToken(12);
