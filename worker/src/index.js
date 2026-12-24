// TravelBuddy backend (WP-03): a Cloudflare Worker.
//
//   GET  /health            what is configured (no secret values)
//   GET  /v1/config         remote config the app reads at start (feature flags, live model)
//   POST /v1/install        a signed install token for this phone
//   POST /v1/live/token     a locked, short-lived Gemini Live token for one conversation with Lina
//   POST /v1/face/token     a short-lived Simli session token: Lina's video face for one conversation
//   POST /v1/travel/stays/search   stays from Agoda's affiliate programme for a city, dates and guests (WP-39)
//
// Every answer is JSON and never cached.  No secret is ever put in an answer or an error message.

import { FaceError, faceIdOf, faceRequest, mintFaceToken } from './face.js';
import { installOf, newInstall } from './install.js';
import { StaysError, searchStays } from './stays_agoda.js';
import { checkLanguage, mintToken, tokenRequest } from './live.js';
import { Usage, give, take } from './limits.js';
import { SchemaError, pickTools } from './schema.js';

// The Durable Object class must be exported by the Worker's main module.
export { Usage };

export const VERSION = '0.1.0';
const MAX_BODY = 64 * 1024;
const VOICE = /^[A-Za-z][A-Za-z_-]{1,39}$/;

function json(status, body) {
  return new Response(JSON.stringify(body), {
    status,
    headers: { 'content-type': 'application/json; charset=utf-8', 'cache-control': 'no-store' },
  });
}

const problem = (status, error, message) => json(status, { error, message });

function intVar(v, fallback) {
  const n = Number.parseInt(v ?? '', 10);
  return Number.isFinite(n) && n >= 0 ? n : fallback;
}

// Live conversation is off unless LIVE_ENABLED is exactly "true": the caps are Abhishek's numbers to set
// first (worker/wrangler.toml).  Missing caps mean zero, never a default chosen in code.
export function settings(env) {
  return {
    liveEnabled: env.LIVE_ENABLED === 'true',
    model: env.LIVE_MODEL || 'gemini-4-live',
    dailyCap: intVar(env.DAILY_TOKEN_CAP, 0),
    installCap: intVar(env.INSTALL_DAILY_TOKENS, 0),
    ipTokenCap: intVar(env.IP_DAILY_TOKENS, 0),
    ipInstallCap: intVar(env.IP_DAILY_INSTALLS, 0),
    faceEnabled: env.FACE_ENABLED === 'true',
    faceDailyCap: intVar(env.FACE_DAILY_SESSIONS, 0),
    faceInstallCap: intVar(env.FACE_INSTALL_DAILY_SESSIONS, 0),
    faceSeconds: Math.min(intVar(env.FACE_SESSION_SECONDS, 0), 1800),
    staysEnabled: env.STAYS_ENABLED === 'true',
    staysDailyCap: intVar(env.STAYS_DAILY_SEARCHES, 0),
    staysInstallCap: intVar(env.STAYS_INSTALL_DAILY_SEARCHES, 0),
  };
}

// The caller's network, from Cloudflare's cf-connecting-ip: an IPv4 address as it is, an IPv6 address by
// its /64 prefix (one subscriber holds a whole /64, so per-address limits must count the prefix), one
// shared bucket when it is missing or unreadable.
export function networkOf(ip) {
  if (typeof ip !== 'string' || ip.length === 0 || ip.length > 64) return 'unknown';
  if (!ip.includes(':')) return /^\d{1,3}(\.\d{1,3}){3}$/.test(ip) ? ip : 'unknown';
  const v4 = ip.match(/^::ffff:(\d{1,3}(\.\d{1,3}){3})$/i);
  if (v4) return v4[1];
  const halves = ip.toLowerCase().split('::');
  if (halves.length > 2) return 'unknown';
  const head = halves[0] ? halves[0].split(':') : [];
  const tail = halves.length === 2 && halves[1] ? halves[1].split(':') : [];
  const fill = halves.length === 2 ? 8 - head.length - tail.length : 0;
  const groups = [...head, ...Array(Math.max(fill, 0)).fill('0'), ...tail];
  if (groups.length !== 8 || fill < 0 || !groups.every((g) => /^[0-9a-f]{1,4}$/.test(g))) return 'unknown';
  return `${groups.slice(0, 4).map((g) => Number.parseInt(g, 16).toString(16)).join(':')}::/64`;
}

const addressOf = (request) => networkOf(request.headers.get('cf-connecting-ip'));

const REFUSED = {
  all: [429, 'daily-cap', 'Live conversation has reached today\'s limit. Try again tomorrow.'],
  install: [429, 'install-cap', 'This phone has used today\'s live conversations.'],
  ip: [429, 'address-cap', 'Too many requests from this network today.'],
  face: [429, 'daily-cap', 'Lina\'s video face has reached today\'s limit. Try again tomorrow.'],
  faceinstall: [429, 'install-cap', 'This phone has used today\'s video face sessions.'],
  stays: [429, 'daily-cap', 'Stay searches have reached today\'s limit. Try again tomorrow.'],
  staysinstall: [429, 'install-cap', 'This phone has used today\'s stay searches.'],
};

function refused(key) {
  const [status, error, message] = REFUSED[key.split(':')[0]];
  return problem(status, error, message);
}

async function readJson(request) {
  const length = Number(request.headers.get('content-length') ?? '0');
  if (length > MAX_BODY) return { error: problem(413, 'too-large', 'Request body is too large.') };
  const text = await request.text();
  if (text.length > MAX_BODY) return { error: problem(413, 'too-large', 'Request body is too large.') };
  try {
    const body = JSON.parse(text || '{}');
    if (body === null || typeof body !== 'object' || Array.isArray(body)) throw new Error();
    return { body };
  } catch {
    return { error: problem(400, 'bad-json', 'Request body must be a JSON object.') };
  }
}

async function liveToken(request, env, deps) {
  const s = settings(env);
  if (!s.liveEnabled) return problem(503, 'live-off', 'Live conversation is switched off for now.');
  if (!env.GEMINI_API_KEY || !env.INSTALL_SIGNING_KEY || !env.USAGE) {
    return problem(503, 'not-configured', 'The server is not set up for live conversation yet.');
  }
  const auth = request.headers.get('authorization') ?? '';
  const install = auth.startsWith('Bearer ')
    ? await installOf(env.INSTALL_SIGNING_KEY, auth.slice(7), deps.now())
    : null;
  if (!install) return problem(401, 'no-install', 'Register this install (again).');

  const { body, error } = await readJson(request);
  if (error) return error;
  let picked;
  try {
    picked = pickTools(body.actions);
  } catch (e) {
    if (e instanceof SchemaError) return problem(400, 'bad-actions', e.message);
    throw e;
  }
  if (!checkLanguage(body.language)) return problem(400, 'bad-language', 'language must be a BCP 47 tag.');
  if (body.voice !== undefined && (typeof body.voice !== 'string' || !VOICE.test(body.voice))) {
    return problem(400, 'bad-voice', 'voice must be a preset voice name.');
  }

  const now = deps.now();
  const entries = [
    { key: 'all', cap: s.dailyCap },
    { key: `install:${install}`, cap: s.installCap },
    { key: `ip:${addressOf(request)}:live`, cap: s.ipTokenCap },
  ];
  let taken;
  try {
    taken = await take(env.USAGE, entries, now);
  } catch {
    return problem(503, 'counter-unavailable', 'Live conversation is busy. Try again in a moment.');
  }
  if (!taken.ok) return refused(taken.key);
  const req = tokenRequest({ model: s.model, tools: picked.tools, language: body.language,
    voice: body.voice }, now);
  try {
    const minted = await mintToken(env.GEMINI_API_KEY, req, deps.fetch);
    return json(200, {
      ...minted,
      left: s.installCap - taken.counts[`install:${install}`],
      missing: picked.missing,
    });
  } catch (e) {
    await give(env.USAGE, entries.map((x) => x.key), now).catch(() => {});
    return problem(e.status ?? 502, 'model-unavailable', e.message);
  }
}

async function installFrom(request, env, deps) {
  const auth = request.headers.get('authorization') ?? '';
  return auth.startsWith('Bearer ')
    ? installOf(env.INSTALL_SIGNING_KEY, auth.slice(7), deps.now())
    : null;
}

async function faceToken(request, env, deps) {
  const s = settings(env);
  if (!s.faceEnabled) return problem(503, 'face-off', 'Lina\'s video face is switched off for now.');
  const faceId = faceIdOf(env);
  if (!env.SIMLI_API_KEY || !env.INSTALL_SIGNING_KEY || !env.USAGE || !faceId || s.faceSeconds < 30) {
    return problem(503, 'not-configured', 'The server is not set up for the video face yet.');
  }
  const install = await installFrom(request, env, deps);
  if (!install) return problem(401, 'no-install', 'Register this install (again).');
  const now = deps.now();
  const entries = [
    { key: 'face', cap: s.faceDailyCap },
    { key: `faceinstall:${install}`, cap: s.faceInstallCap },
    { key: `ip:${addressOf(request)}:face`, cap: s.ipTokenCap },
  ];
  let taken;
  try {
    taken = await take(env.USAGE, entries, now);
  } catch {
    return problem(503, 'counter-unavailable', 'The video face is busy. Try again in a moment.');
  }
  if (!taken.ok) return refused(taken.key);
  try {
    const minted = await mintFaceToken(env.SIMLI_API_KEY, faceRequest({ faceId, seconds: s.faceSeconds }),
      deps.fetch);
    return json(200, { ...minted, left: s.faceInstallCap - taken.counts[`faceinstall:${install}`] });
  } catch (e) {
    await give(env.USAGE, entries.map((x) => x.key), now).catch(() => {});
    if (e instanceof FaceError) return problem(e.status, 'face-unavailable', e.message);
    throw e;
  }
}

async function staysSearch(request, env, deps) {
  const s = settings(env);
  if (!s.staysEnabled) return problem(503, 'stays-off', 'Stay search is switched off for now.');
  if (!env.AGODA_SITE_ID || !env.AGODA_API_KEY || !env.AGODA_API_URL || !env.INSTALL_SIGNING_KEY || !env.USAGE) {
    return problem(503, 'not-configured', 'The server is not set up for stay search yet.');
  }
  const install = await installFrom(request, env, deps);
  if (!install) return problem(401, 'no-install', 'Register this install (again).');
  const { body, error } = await readJson(request);
  if (error) return error;
  const now = deps.now();
  const entries = [
    { key: 'stays', cap: s.staysDailyCap },
    { key: `staysinstall:${install}`, cap: s.staysInstallCap },
    { key: `ip:${addressOf(request)}:stays`, cap: s.ipTokenCap },
  ];
  let taken;
  try {
    taken = await take(env.USAGE, entries, now);
  } catch {
    return problem(503, 'counter-unavailable', 'Stay search is busy. Try again in a moment.');
  }
  if (!taken.ok) return refused(taken.key);
  try {
    const found = await searchStays({ siteId: env.AGODA_SITE_ID, apiKey: env.AGODA_API_KEY, base: env.AGODA_API_URL },
      body, { fetchImpl: deps.fetch, now: deps.now });
    return json(200, { ...found, left: s.staysInstallCap - taken.counts[`staysinstall:${install}`] });
  } catch (e) {
    await give(env.USAGE, entries.map((x) => x.key), now).catch(() => {});
    if (e instanceof StaysError) return problem(e.status, e.code, e.message);
    throw e;
  }
}

export async function handle(request, env, deps = {}) {
  const d = { fetch: deps.fetch ?? fetch, now: deps.now ?? Date.now };
  const url = new URL(request.url);
  const route = `${request.method} ${url.pathname}`;
  switch (route) {
    case 'GET /health':
      return json(200, {
        ok: true,
        version: VERSION,
        configured: {
          gemini: Boolean(env.GEMINI_API_KEY),
          installs: Boolean(env.INSTALL_SIGNING_KEY),
          usage: Boolean(env.USAGE),
          face: Boolean(env.SIMLI_API_KEY),
          stays: Boolean(env.AGODA_SITE_ID && env.AGODA_API_KEY && env.AGODA_API_URL),
        },
      });
    case 'GET /v1/config': {
      const s = settings(env);
      return json(200, { live: { enabled: s.liveEnabled, model: s.model }, face: { enabled: s.faceEnabled },
        stays: { enabled: s.staysEnabled } });
    }
    case 'POST /v1/install': {
      if (!env.INSTALL_SIGNING_KEY || !env.USAGE) {
        return problem(503, 'not-configured', 'Installs are not set up yet.');
      }
      // Registration is limited per network address, so a script cannot mint installs without end.
      let taken;
      try {
        taken = await take(env.USAGE, [{ key: `ip:${addressOf(request)}:install`,
          cap: settings(env).ipInstallCap }], d.now());
      } catch {
        return problem(503, 'counter-unavailable', 'Registration is busy. Try again in a moment.');
      }
      if (!taken.ok) return refused(taken.key);
      const { token } = await newInstall(env.INSTALL_SIGNING_KEY, d.now());
      return json(200, { token });
    }
    case 'POST /v1/live/token':
      return liveToken(request, env, d);
    case 'POST /v1/face/token':
      return faceToken(request, env, d);
    case 'POST /v1/travel/stays/search':
      return staysSearch(request, env, d);
    default: {
      const known = ['/health', '/v1/config', '/v1/install', '/v1/live/token', '/v1/face/token',
        '/v1/travel/stays/search'];
      return known.includes(url.pathname)
        ? problem(405, 'method', 'Method not allowed.')
        : problem(404, 'not-found', 'No such route.');
    }
  }
}

export default {
  async fetch(request, env) {
    try {
      return await handle(request, env);
    } catch {
      return problem(500, 'internal', 'Something went wrong on the server.');
    }
  },
};
