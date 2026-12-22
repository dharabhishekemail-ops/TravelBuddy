// Budget guard (WP-03): how many live sessions may start today, for everyone together, per install and per
// network address, and how many installs one address may register.  Counted in one Durable Object, which
// handles one request at a time with strongly consistent storage: parallel requests cannot read the same
// count, and there is no per-key write limit to trip over (unlike Workers KV).  The Google Cloud quota
// (RELEASE_SETUP E2) stays the hard stop behind it.

export function dayKey(now = Date.now()) {
  return new Date(now).toISOString().slice(0, 10);
}

/**
 * The Durable Object.  State: { day, counts: { key: n } }, reset when the UTC day changes.
 *   POST /take  { day, entries: [{ key, cap }] }  all or nothing: { ok: true } or { ok: false, key }
 *   POST /give  { day, keys: [key] }              gives sessions back (Google refused to issue them)
 */
export class Usage {
  constructor(ctx) {
    this.storage = ctx.storage;
  }

  async fetch(request) {
    const url = new URL(request.url);
    const body = await request.json();
    let state = (await this.storage.get('usage')) ?? { day: body.day, counts: {} };
    if (state.day !== body.day) state = { day: body.day, counts: {} };
    if (url.pathname === '/take') {
      for (const { key, cap } of body.entries) {
        if ((state.counts[key] ?? 0) >= cap) return Response.json({ ok: false, key });
      }
      for (const { key } of body.entries) state.counts[key] = (state.counts[key] ?? 0) + 1;
      await this.storage.put('usage', state);
      return Response.json({ ok: true, counts: Object.fromEntries(body.entries.map(({ key }) =>
        [key, state.counts[key]])) });
    }
    if (url.pathname === '/give') {
      for (const key of body.keys) if ((state.counts[key] ?? 0) > 0) state.counts[key] -= 1;
      await this.storage.put('usage', state);
      return Response.json({ ok: true });
    }
    return new Response('not found', { status: 404 });
  }
}

function stub(ns) {
  return ns.get(ns.idFromName('global'));
}

async function call(ns, path, body) {
  const res = await stub(ns).fetch(`https://usage${path}`, {
    method: 'POST',
    headers: { 'content-type': 'application/json' },
    body: JSON.stringify(body),
  });
  if (!res.ok) throw Object.assign(new Error('usage counter unavailable'), { status: 503 });
  return res.json();
}

/** Takes one from each entry's allowance, or none: { ok: true, counts } or { ok: false, key }. */
export function take(ns, entries, now = Date.now()) {
  return call(ns, '/take', { day: dayKey(now), entries });
}

export function give(ns, keys, now = Date.now()) {
  return call(ns, '/give', { day: dayKey(now), keys });
}
