// TravelBuddy backend (WP-03): a Cloudflare Worker.
//
//   GET  /health            what is configured (no secret values)
//   GET  /v1/config         remote config the app reads at start (feature flags, live model)
//   POST /v1/install        a signed install token for this phone
//   POST /v1/live/token     a locked, short-lived Gemini Live token for one conversation with Lina
//   POST /v1/face/token     a short-lived Simli session token: Lina's video face for one conversation
//   POST /v1/place          a place Lina recommends: name, address, Maps link, Google photos (off until keyed)
//   POST /v1/route          a route's line, time and distance for the in-app map (off until keyed)
//   POST /v1/travel/places          airports and cities matching what the traveler types (off until keyed)
//   POST /v1/travel/flights/search  flight offers from the provider, cheapest first (off until keyed)
//   POST /v1/travel/flights/offer   one offer re-priced just before checkout
//   POST /v1/travel/flights/book    the order, at the agreed price only, and only with a provider TEST token
//   POST /v1/travel/stays/search    hotels around a point, cheapest first (off until Duffel grants Stays)
//   POST /v1/travel/stays/rates     every room and rate of one hotel
//   POST /v1/travel/stays/quote     one rate priced just before checkout
//   POST /v1/travel/stays/book      the booking, at the quoted price only, and only with a provider TEST token
//   POST /v1/travel/flights/cancel(/confirm)  the airline's cancel terms, then the cancellation (AGT-05)
//   POST /v1/checkin/contact(/status)  a safety contact asked to confirm their address once (SOL-01)
//   GET/POST /v1/checkin/confirm|stop  the contact's own links: a page with a button
//   POST /v1/checkin/start|ping|extend|end|status  one check-in, alerting the contact once if missed
//   POST /v1/sos/start|ping|end        a discreet SOS: the contact gets one e-mail with a live page (WSF-01)
//   GET  /v1/sos/view                  that page: the last position, until sharing ends
//   POST /v1/group/share|join|invite|sync|leave  a trip shared across phones by invitation (GRP-01)
//   POST /v1/group/where|point            where members chose to show they are, and a meeting point (GRP-03)
//   POST /v1/group/vote                   the group's vote and members' needs for group choices (GRP-04)
//
// Every answer is JSON and never cached.  No secret is ever put in an answer or an error message.

import { FaceError, faceIdOf, faceRequest, mintFaceToken } from './face.js';
import { CheckIn, CheckInError, CONTACT_KEY, SECRET_FORMAT, checkContact, checkDue, checkEmail, checkHandle,
  checkLocation, checkSos, checkStart, contactKey, page, randomToken, sosPage } from './checkin.js';
import { GroupError, SharedTrip, checkAccess, checkChanges, checkItems, checkName, inviteText, newCode,
  newGroupId, newMemberId, newSecret, parseInvite, checkPosition, checkPoint, checkPoll, checkNeeds } from './group.js';
import { installOf, newInstall, orderToken, orderTokenOk } from './install.js';
import { checkLanguage, mintToken, tokenRequest } from './live.js';
import { Usage, give, take } from './limits.js';
import { SchemaError, pickTools } from './schema.js';
import { PlacesError, checkPlace, checkRoute, findPlace, findRoute } from './places.js';
import { TravelError, checkBooking, checkCancel, checkFlightSearch, checkOffer, checkPlaces, checkStayBooking, checkStayRate,
  checkStayResult, checkStaySearch, duffelStays, duffelSupply, isTestToken } from './travel.js';

// The Durable Object class must be exported by the Worker's main module.
export { CheckIn, SharedTrip, Usage };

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
    // Google Search in Lina's sessions: only "true" turns it on.  On the free-tier key Google refuses sessions
    // that carry it ("exceeded your current quota", smoke test 30-Dec-2026), so it waits for billing.
    search: env.LIVE_SEARCH === 'true',
    dailyCap: intVar(env.DAILY_TOKEN_CAP, 0),
    installCap: intVar(env.INSTALL_DAILY_TOKENS, 0),
    ipTokenCap: intVar(env.IP_DAILY_TOKENS, 0),
    ipInstallCap: intVar(env.IP_DAILY_INSTALLS, 0),
    faceEnabled: env.FACE_ENABLED === 'true',
    faceDailyCap: intVar(env.FACE_DAILY_SESSIONS, 0),
    faceInstallCap: intVar(env.FACE_INSTALL_DAILY_SESSIONS, 0),
    faceSeconds: Math.min(intVar(env.FACE_SESSION_SECONDS, 0), 1800),
    // Places (photos of what Lina recommends) and routes (the in-app map's line): Google Maps Platform, billed
    // after its free monthly allowance; off unless exactly "true" and MAPS_SERVER_KEY is set.
    placesEnabled: env.PLACES_ENABLED === 'true' && Boolean(env.MAPS_SERVER_KEY),
    placesDailyCap: intVar(env.PLACES_DAILY, 0),
    placesInstallCap: intVar(env.PLACES_INSTALL_DAILY, 0),
    routesEnabled: env.ROUTES_ENABLED === 'true' && Boolean(env.MAPS_SERVER_KEY),
    routesDailyCap: intVar(env.ROUTES_DAILY, 0),
    routesInstallCap: intVar(env.ROUTES_INSTALL_DAILY, 0),
    // Lina books (WP-39): flights through the provider; off unless exactly "true" and DUFFEL_ACCESS_TOKEN is set.
    // Booking only with a provider TEST token (an order is paid from the account balance: with a live token that
    // is real money).  Searches cost after the provider's free allowance, so they are counted per day.
    travelEnabled: env.TRAVEL_ENABLED === 'true' && Boolean(env.DUFFEL_ACCESS_TOKEN),
    travelBooking: env.TRAVEL_ENABLED === 'true' && isTestToken(env.DUFFEL_ACCESS_TOKEN),
    travelTest: isTestToken(env.DUFFEL_ACCESS_TOKEN),
    // Duffel grants Stays separately from flights, so hotels have their own switch.
    staysEnabled: env.TRAVEL_ENABLED === 'true' && env.STAYS_ENABLED === 'true' && Boolean(env.DUFFEL_ACCESS_TOKEN),
    travelSearchDailyCap: intVar(env.TRAVEL_SEARCH_DAILY, 0),
    travelSearchInstallCap: intVar(env.TRAVEL_SEARCH_INSTALL_DAILY, 0),
    travelBookInstallCap: intVar(env.TRAVEL_BOOK_INSTALL_DAILY, 0),
    // Check-in timer (SOL-01): e-mail to a confirmed contact; off unless exactly "true", the CHECKINS Durable
    // Object exists and an e-mail provider key is set.  SMS and push are not built: never claimed.
    checkinEnabled: env.CHECKIN_ENABLED === 'true' && Boolean(env.EMAIL_API_KEY) && Boolean(env.CHECKINS),
    checkinInstallCap: intVar(env.CHECKIN_INSTALL_DAILY, 0),
    // GRP-01: only "true" lets trips be shared or joined; members can always sync and leave.
    groupsEnabled: env.GROUPS_ENABLED === 'true' && Boolean(env.GROUPS),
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
  places: [429, 'daily-cap', 'Place photos have reached today\'s limit. Try again tomorrow.'],
  placesinstall: [429, 'install-cap', 'This phone has used today\'s place photos.'],
  routes: [429, 'daily-cap', 'Routes on the map have reached today\'s limit. Try again tomorrow.'],
  routesinstall: [429, 'install-cap', 'This phone has used today\'s routes on the map.'],
  travel: [429, 'daily-cap', 'Flight searches have reached today\'s limit. Try again tomorrow.'],
  travelinstall: [429, 'install-cap', 'This phone has used today\'s flight searches.'],
  bookinstall: [429, 'install-cap', 'This phone has made today\'s bookings.'],
  cancelinstall: [429, 'install-cap', 'This phone has asked for today\'s cancellations.'],
  checkininstall: [429, 'install-cap', 'This phone has set today\'s check-ins.'],
  checkinmail: [429, 'install-cap', 'This address has been asked already today. Try again tomorrow.'],
  checkincontact: [429, 'install-cap', 'This phone has asked enough contacts today.'],
  checkinping: [429, 'install-cap', 'Too many check-in updates from this phone today.'],
  sosstart: [429, 'install-cap', 'This phone has started enough SOS shares today.'],
  sosping: [429, 'install-cap', 'Too many SOS updates from this phone today.'],
  groupshare: [429, 'install-cap', 'This phone has shared enough trips today.'],
  groupjoin: [429, 'install-cap', 'Too many invitations tried today.'],
  groupsync: [429, 'install-cap', 'Too many shared-trip updates from this phone today.'],
  groupwhere: [429, 'install-cap', 'Too many location updates from this phone today.'],
  groupvote: [429, 'install-cap', 'Too many votes from this phone today.'],
  order: [409, 'booking-pending', 'This offer is already booked or being booked. Check your email before trying again.'],
};

function refused(key) {
  // Every counted key has its message; an unknown one still answers "limit reached", never a crash.
  const [status, error, message] = REFUSED[key.split(':')[0]] ?? [429, 'cap', 'Today\'s limit is reached.'];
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
  // The Interpreter: two different languages, no app functions.
  let interpret;
  if (body.mode !== undefined) {
    const langs = body.languages;
    if (body.mode !== 'interpret') return problem(400, 'bad-mode', 'mode must be "interpret".');
    if (!Array.isArray(langs) || langs.length !== 2 ||
        !langs.every((l) => l !== undefined && checkLanguage(l)) || langs[0] === langs[1]) {
      return problem(400, 'bad-language', 'languages must be two different BCP 47 tags.');
    }
    interpret = { mine: langs[0], theirs: langs[1] };
  }
  let picked = { tools: [], missing: [] };
  if (!interpret) {
    try {
      picked = pickTools(body.actions);
    } catch (e) {
      if (e instanceof SchemaError) return problem(400, 'bad-actions', e.message);
      throw e;
    }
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
    voice: body.voice, interpret, search: s.search }, now);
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

// A place or a route: install checked, counted for today (all, this install, this network), then Google.
async function maps(request, env, deps, kind) {
  const s = settings(env);
  const on = kind === 'place' ? s.placesEnabled : s.routesEnabled;
  if (!on) return problem(503, `${kind}s-off`, kind === 'place' ? 'Place photos are switched off for now.'
    : 'Routes on the map are switched off for now.');
  if (!env.INSTALL_SIGNING_KEY || !env.USAGE) {
    return problem(503, 'not-configured', 'The server is not set up for this yet.');
  }
  const install = await installFrom(request, env, deps);
  if (!install) return problem(401, 'no-install', 'Register this install (again).');
  const { body, error } = await readJson(request);
  if (error) return error;
  let checked;
  try {
    checked = kind === 'place' ? checkPlace(body) : checkRoute(body);
  } catch (e) {
    if (e instanceof PlacesError) return problem(e.status, `bad-${kind}`, e.message);
    throw e;
  }
  const now = deps.now();
  const entries = kind === 'place'
    ? [{ key: 'places', cap: s.placesDailyCap }, { key: `placesinstall:${install}`, cap: s.placesInstallCap },
      { key: `ip:${addressOf(request)}:places`, cap: s.placesInstallCap * 2 }]
    : [{ key: 'routes', cap: s.routesDailyCap }, { key: `routesinstall:${install}`, cap: s.routesInstallCap },
      { key: `ip:${addressOf(request)}:routes`, cap: s.routesInstallCap * 2 }];
  let taken;
  try {
    taken = await take(env.USAGE, entries, now);
  } catch {
    return problem(503, 'counter-unavailable', 'Busy. Try again in a moment.');
  }
  if (!taken.ok) return refused(taken.key);
  try {
    const found = kind === 'place'
      ? await findPlace(env.MAPS_SERVER_KEY, checked, deps.fetch)
      : await findRoute(env.MAPS_SERVER_KEY, checked, deps.fetch);
    return json(200, found);
  } catch (e) {
    await give(env.USAGE, entries.map((x) => x.key), now).catch(() => {});
    if (e instanceof PlacesError) return problem(e.status, 'maps-unavailable', e.message);
    throw e;
  }
}

// Lina books: install checked, counted for today, then the provider through the travel supply interface.
async function travel(request, env, deps, kind) {
  const s = settings(env);
  const stay = kind.startsWith('stays-');
  if (!s.travelEnabled) return problem(503, 'travel-off', 'Flight booking is switched off for now.');
  if (stay && !s.staysEnabled) return problem(503, 'stays-off', 'Hotel booking is switched off for now.');
  if ((kind === 'book' || kind === 'stays-book' || kind.startsWith('cancel')) && !s.travelBooking) {
    return problem(503, 'booking-off', 'Booking in TravelBuddy is not open yet. Use the airline or a booking site.');
  }
  if (!env.INSTALL_SIGNING_KEY || !env.USAGE) {
    return problem(503, 'not-configured', 'The server is not set up for this yet.');
  }
  const install = await installFrom(request, env, deps);
  if (!install) return problem(401, 'no-install', 'Register this install (again).');
  const { body, error } = await readJson(request);
  if (error) return error;
  const now = deps.now();
  const today = new Date(now).toISOString().slice(0, 10);
  let checked;
  try {
    checked = {
      places: () => checkPlaces(body),
      search: () => checkFlightSearch(body, today),
      offer: () => checkOffer(body),
      book: () => checkBooking(body, today),
      'stays-search': () => checkStaySearch(body, today),
      'stays-rates': () => checkStayResult(body),
      'stays-quote': () => checkStayRate(body),
      'stays-book': () => checkStayBooking(body),
      cancel: () => checkCancel(body, false),
      'cancel-confirm': () => checkCancel(body, true),
    }[kind]();
  } catch (e) {
    if (e instanceof TravelError) return problem(e.status, e.code, e.message);
    throw e;
  }
  // Only the phone that booked can cancel: the token from its booking answer, signed for this install.
  if (kind.startsWith('cancel') &&
      !await orderTokenOk(env.INSTALL_SIGNING_KEY, install, checked.orderId, checked.token)) {
    return problem(403, 'not-your-booking', 'This booking was made on another phone.');
  }
  // Place suggestions are free at the provider and asked letter by letter: counted only per network, loosely.
  const entries = kind === 'places'
    ? [{ key: `ip:${addressOf(request)}:travelplaces`, cap: s.travelSearchInstallCap * 40 }]
    : kind === 'book' || kind === 'stays-book'
      // One order per offer or quote, whoever asks: a retry after a lost answer, a second tap or a second
      // phone cannot buy it twice (the counter is strongly consistent; it resets with the UTC day, long
      // after an offer expires).
      ? [{ key: `bookinstall:${install}`, cap: s.travelBookInstallCap },
        { key: `order:${checked.offerId ?? checked.quoteId}`, cap: 1 }]
      : kind.startsWith('cancel')
        ? [{ key: `cancelinstall:${install}`, cap: s.travelBookInstallCap * 3 }]
        : [{ key: 'travel', cap: s.travelSearchDailyCap }, { key: `travelinstall:${install}`, cap: s.travelSearchInstallCap },
        { key: `ip:${addressOf(request)}:travel`, cap: s.travelSearchInstallCap * 2 }];
  let taken;
  try {
    taken = await take(env.USAGE, entries, now);
  } catch {
    return problem(503, 'counter-unavailable', 'Busy. Try again in a moment.');
  }
  if (!taken.ok) return refused(taken.key);
  const supply = stay
    ? (deps.stays ?? duffelStays)(env.DUFFEL_ACCESS_TOKEN, deps.fetch)
    : (deps.supply ?? duffelSupply)(env.DUFFEL_ACCESS_TOKEN, deps.fetch);
  try {
    const answer = await {
      places: async () => ({ places: await supply.places(checked) }),
      search: () => supply.searchFlights(checked),
      offer: async () => ({ offer: await supply.getOffer(checked) }),
      book: () => supply.book(checked),
      'stays-search': () => supply.searchStays(checked),
      'stays-rates': () => supply.stayRates(checked),
      'stays-quote': () => supply.quote(checked),
      'stays-book': () => supply.bookStay(checked),
      cancel: () => supply.cancelQuote(checked),
      'cancel-confirm': () => supply.cancelConfirm(checked),
    }[kind]();
    if (kind === 'book' && answer.orderId) {
      answer.cancelToken = await orderToken(env.INSTALL_SIGNING_KEY, install, answer.orderId);
    }
    return json(200, { ...answer, test: s.travelTest });
  } catch (e) {
    // A booking the provider refused is not counted against the phone; neither is a failed search.  An
    // answer that never came, or an error from the provider while ordering, may still be an order: its offer
    // stays taken (the app says to check email; a new search gives new offers).
    const refusedByProvider = e instanceof TravelError && e.code !== 'travel-unavailable';
    const back = entries.map((x) => x.key).filter((k) => refusedByProvider || !k.startsWith('order:'));
    await give(env.USAGE, back, now).catch(() => {});
    if (e instanceof TravelError) return problem(e.status, e.code, e.message);
    throw e;
  }
}

// ---- Shared trips (GRP-01) -----------------------------------------------------------------------------------

async function groupCall(env, groupId, path, body) {
  const stub = env.GROUPS.get(env.GROUPS.idFromName(`group:${groupId}`));
  const res = await stub.fetch(`https://group${path}`, {
    method: 'POST',
    headers: { 'content-type': 'application/json' },
    body: JSON.stringify(body ?? {}),
  });
  if (!res.ok) throw new GroupError(503, 'group-unavailable', 'Sharing is busy. Try again in a moment.');
  return res.json();
}

const GROUP_REFUSALS = {
  gone: [404, 'group-gone', 'You are no longer a member of this shared trip.'],
  invite: [404, 'group-invite-invalid', 'This invitation is not valid or has expired. Ask for a new one.'],
  full: [409, 'group-full', 'This shared trip already has the most members it can have.'],
  'too-large': [413, 'group-too-large', 'This trip is too large to share.'],
  exists: [409, 'group-exists', 'Try again.'],
  'vote-changed': [409, 'group-vote-changed', 'The vote has changed since you last saw it.'],
};

function groupRefused(r) {
  const [status, code, message] = GROUP_REFUSALS[r.error] ?? [503, 'group-unavailable', 'Sharing is busy.'];
  return problem(status, code, message);
}

async function group(request, env, deps, kind) {
  const s = settings(env);
  // Stopping, leaving and reading always work; starting something new needs the switch.
  const opening = kind === 'share' || kind === 'join' || kind === 'invite';
  if (!env.GROUPS || (opening && !s.groupsEnabled)) {
    return problem(503, 'group-off', 'Sharing trips is not switched on yet.');
  }
  if (!env.INSTALL_SIGNING_KEY || !env.USAGE) return problem(503, 'not-configured', 'The server is not set up for this yet.');
  const install = await installFrom(request, env, deps);
  if (!install) return problem(401, 'no-install', 'Register this install (again).');
  const { body, error } = await readJson(request);
  if (error) return error;
  const now = deps.now();
  try {
    if (kind === 'share') {
      const name = checkName(body.name);
      const items = checkItems(body.items);
      const taken = await take(env.USAGE, [{ key: `groupshare:${install}`, cap: 10 }], now);
      if (!taken.ok) return refused(taken.key);
      const groupId = newGroupId();
      const memberId = newMemberId();
      const secret = newSecret();
      const code = newCode();
      const r = await groupCall(env, groupId, '/create', { memberId, secret, name, items, code });
      if (!r.ok) return groupRefused(r);
      const { ok, ...view } = r;
      return json(200, { groupId, memberId, secret, invite: inviteText(groupId, code), ...view });
    }
    if (kind === 'join') {
      const name = checkName(body.name);
      const { groupId, code } = parseInvite(body.invite);
      // Codes cannot be guessed (96 random bits); the cap only keeps a script from trying.
      const taken = await take(env.USAGE, [{ key: `groupjoin:${install}`, cap: 20 },
        { key: `ip:${addressOf(request)}:groupjoin`, cap: 60 }], now);
      if (!taken.ok) return refused(taken.key);
      const memberId = newMemberId();
      const secret = newSecret();
      const r = await groupCall(env, groupId, '/join', { memberId, secret, name, code });
      if (!r.ok) return groupRefused(r);
      const { ok, ...view } = r;
      return json(200, { groupId, memberId, secret, ...view });
    }
    const a = checkAccess(body);
    if (kind === 'invite') {
      const code = newCode();
      const r = await groupCall(env, a.groupId, '/invite', { ...a, code });
      if (!r.ok) return groupRefused(r);
      return json(200, { invite: inviteText(a.groupId, code), inviteExpiresAt: r.inviteExpiresAt });
    }
    if (kind === 'sync') {
      const changes = checkChanges(body.changes ?? []);
      const since = Number.isInteger(body.since) && body.since >= 0 ? body.since : 0;
      const taken = await take(env.USAGE, [{ key: `groupsync:${install}`, cap: 3000 }], now);
      if (!taken.ok) return refused(taken.key);
      const r = await groupCall(env, a.groupId, '/sync', { ...a, changes, since });
      if (!r.ok) return groupRefused(r);
      const { ok, ...view } = r;
      return json(200, view);
    }
    if (kind === 'where') {
      const stop = body.stop === true;
      const position = !stop && body.position !== undefined && body.position !== null
        ? checkPosition(body.position, now) : null;
      if (position && !s.groupsEnabled) return problem(503, 'group-off', 'Sharing trips is not switched on yet.');
      // Every 30 seconds for 12 hours is 1,440: room for two trips.
      const taken = await take(env.USAGE, [{ key: `groupwhere:${install}`, cap: 3000 }], now);
      if (!taken.ok) return refused(taken.key);
      const r = await groupCall(env, a.groupId, '/where', { ...a, stop, position });
      if (!r.ok) return groupRefused(r);
      const { ok, ...view } = r;
      return json(200, view);
    }
    if (kind === 'point') {
      const point = body.point === null ? null : checkPoint(body.point, now);
      if (point && !s.groupsEnabled) return problem(503, 'group-off', 'Sharing trips is not switched on yet.');
      const taken = await take(env.USAGE, [{ key: `groupwhere:${install}`, cap: 3000 }], now);
      if (!taken.ok) return refused(taken.key);
      const r = await groupCall(env, a.groupId, '/point', { ...a, point });
      if (!r.ok) return groupRefused(r);
      const { ok, ...view } = r;
      return json(200, view);
    }
    if (kind === 'vote') {
      const op = body.op ?? 'read';
      const call = { ...a, op };
      if (op === 'open') {
        if (!s.groupsEnabled) return problem(503, 'group-off', 'Sharing trips is not switched on yet.');
        call.poll = checkPoll(body.poll, now);
      } else if (op === 'cast' || op === 'close') {
        if (typeof body.pollId !== 'string' || !/^[A-Za-z0-9_-]{8}$/.test(body.pollId)) {
          return problem(400, 'bad-group', 'pollId is required.');
        }
        call.pollId = body.pollId;
        if (op === 'cast') {
          if (body.option !== null && !(Number.isInteger(body.option) && body.option >= 0 && body.option < 6)) {
            return problem(400, 'bad-group', 'option: the number of an option, or null.');
          }
          call.option = body.option;
        }
      } else if (op === 'needs') {
        call.needs = checkNeeds(body.needs);
      } else if (op !== 'read') {
        return problem(400, 'bad-group', 'op: read, open, cast, close or needs.');
      }
      const taken = await take(env.USAGE, [{ key: `groupvote:${install}`, cap: 1000 }], now);
      if (!taken.ok) return refused(taken.key);
      const r = await groupCall(env, a.groupId, '/vote', call);
      if (!r.ok) return groupRefused(r);
      const { ok, ...view } = r;
      return json(200, view);
    }
    const r = await groupCall(env, a.groupId, '/leave', a);
    return json(200, { left: true, deleted: Boolean(r.deleted) });
  } catch (e) {
    if (e instanceof GroupError) return problem(e.status, e.code, e.message);
    throw e;
  }
}

// ---- Check-in timer (SOL-01) ----------------------------------------------------------------------------------

function checkinStub(env, name) {
  return env.CHECKINS.get(env.CHECKINS.idFromName(name));
}

async function doCall(env, name, path, body) {
  const res = await checkinStub(env, name).fetch(`https://checkin${path}`, {
    method: 'POST',
    headers: { 'content-type': 'application/json' },
    body: JSON.stringify(body ?? {}),
  });
  if (!res.ok) throw new CheckInError(503, 'checkin-unavailable', 'Check-in is busy. Try again in a moment.');
  return res.json();
}

async function checkin(request, env, deps, kind) {
  const s = settings(env);
  // The switch stops new check-ins and new contacts.  A check-in already running can still be answered,
  // extended or ended: turning the switch off must never leave a traveler unable to say they are safe.
  const opening = kind === 'start' || kind.startsWith('contact');
  if (!env.CHECKINS || (opening && !s.checkinEnabled)) {
    return problem(503, 'checkin-off', 'Check-in alerts are not switched on yet.');
  }
  if (!env.INSTALL_SIGNING_KEY || !env.USAGE) return problem(503, 'not-configured', 'The server is not set up for this yet.');
  const install = await installFrom(request, env, deps);
  if (!install) return problem(401, 'no-install', 'Register this install (again).');
  const { body, error } = await readJson(request);
  if (error) return error;
  const now = deps.now();
  const origin = new URL(request.url).origin;
  try {
    if (kind === 'contact/status') {
      const email = checkEmail(body.email);
      const st = await doCall(env, `contact:${await contactKey(email)}`, '/contact/status');
      return json(200, { confirmed: st.confirmed, stopped: st.stopped });
    }
    if (kind === 'contact') {
      const c = checkContact(body);
      const key = await contactKey(c.email);
      const st = await doCall(env, `contact:${key}`, '/contact/status');
      if (st.confirmed || st.stopped) return json(200, { confirmed: st.confirmed, stopped: st.stopped, sent: false });
      // A confirmation e-mail goes to an address nobody has confirmed yet: few per phone, per address and per
      // network, so the app cannot be used to send mail to strangers.
      const taken = await take(env.USAGE, [{ key: `checkincontact:${install}`, cap: 3 },
        { key: `checkinmail:${key}`, cap: 2 }, { key: `ip:${addressOf(request)}:checkinmail`, cap: 6 }], now);
      if (!taken.ok) return refused(taken.key);
      const r = await doCall(env, `contact:${key}`, '/contact/request', { ...c, baseUrl: origin, key });
      return json(200, r);
    }
    if (kind === 'start') {
      const c = checkStart(body, now);
      const key = await contactKey(c.email);
      const usable = await doCall(env, `contact:${key}`, '/contact/usable');
      if (!usable.ok) return problem(409, 'contact-not-confirmed', 'The contact has not confirmed their address yet.');
      const taken = await take(env.USAGE, [{ key: `checkininstall:${install}`, cap: s.checkinInstallCap }], now);
      if (!taken.ok) return refused(taken.key);
      const id = randomToken(16);
      const secret = randomToken(32);
      const r = await doCall(env, `checkin:${id}`, '/start', { ...c, secret, key,
        stopUrl: `${origin}/v1/checkin/stop?c=${key}&t=${usable.stopToken}` });
      if (!r.ok) return problem(409, 'checkin-exists', 'Try again.');
      return json(200, { id, secret, state: 'active', dueAt: new Date(c.dueAt).toISOString(),
        channels: { email: true, sms: false, push: false } });
    }
    const h = checkHandle(body);
    if (kind === 'ping') {
      const taken = await take(env.USAGE, [{ key: `checkinping:${install}`, cap: 600 }], now);
      if (!taken.ok) return refused(taken.key);
    }
    const extra = kind === 'ping' ? { location: checkLocation(body.location) }
      : kind === 'extend' ? { dueAt: checkDue(body.dueAt, now) } : {};
    const r = await doCall(env, `checkin:${h.id}`, `/${kind}`, { secret: h.secret, ...extra });
    if (!r.ok && r.error === 'gone') return problem(404, 'checkin-gone', 'This check-in has ended.');
    if (!r.ok && r.error === 'alerted') return json(409, { ...r, error: 'checkin-alerted' });
    return json(200, r);
  } catch (e) {
    if (e instanceof CheckInError) return problem(e.status, e.code, e.message);
    throw e;
  }
}

// ---- Discreet SOS (WSF-01) ------------------------------------------------------------------------------------

async function sos(request, env, deps, kind) {
  const s = settings(env);
  // Like check-ins: the switch stops new ones; one already sharing can always be updated or ended.
  if (!env.CHECKINS || (kind === 'start' && !s.checkinEnabled)) {
    return problem(503, 'checkin-off', 'Check-in alerts are not switched on yet.');
  }
  if (!env.INSTALL_SIGNING_KEY || !env.USAGE) return problem(503, 'not-configured', 'The server is not set up for this yet.');
  const install = await installFrom(request, env, deps);
  if (!install) return problem(401, 'no-install', 'Register this install (again).');
  const { body, error } = await readJson(request);
  if (error) return error;
  const now = deps.now();
  const origin = new URL(request.url).origin;
  try {
    if (kind === 'start') {
      const c = checkSos(body, now);
      const key = await contactKey(c.email);
      const usable = await doCall(env, `contact:${key}`, '/contact/usable');
      if (!usable.ok) return problem(409, 'contact-not-confirmed', 'The contact has not confirmed their address yet.');
      const taken = await take(env.USAGE, [{ key: `sosstart:${install}`, cap: 10 }], now);
      if (!taken.ok) return refused(taken.key);
      const id = randomToken(16);
      const secret = randomToken(32);
      const viewToken = randomToken(32);
      const r = await doCall(env, `sos:${id}`, '/sos/start', { ...c, secret, viewToken, key,
        viewUrl: `${origin}/v1/sos/view?s=${id}&t=${viewToken}`,
        stopUrl: `${origin}/v1/checkin/stop?c=${key}&t=${usable.stopToken}` });
      if (!r.ok) return problem(409, 'checkin-exists', 'Try again.');
      return json(200, { id, secret, endsAt: r.endsAt, sentAt: r.sentAt });
    }
    const h = checkHandle(body);
    if (kind === 'ping') {
      const taken = await take(env.USAGE, [{ key: `sosping:${install}`, cap: 600 }], now);
      if (!taken.ok) return refused(taken.key);
    }
    const extra = kind === 'ping' ? { location: checkLocation(body.location) } : {};
    const r = await doCall(env, `sos:${h.id}`, `/sos/${kind}`, { secret: h.secret, ...extra });
    if (!r.ok && r.error === 'gone') return problem(404, 'checkin-gone', 'This SOS has ended.');
    return json(200, r);
  } catch (e) {
    if (e instanceof CheckInError) return problem(e.status, e.code, e.message);
    throw e;
  }
}

/** The contact's live page.  Read-only, so an e-mail scanner opening it changes nothing. */
async function sosLink(env, url, now) {
  const id = url.searchParams.get('s');
  const t = url.searchParams.get('t');
  if (!env.CHECKINS || !id || !/^[A-Za-z0-9_-]{22}$/.test(id) || !t || !SECRET_FORMAT.test(t)) {
    return sosPage(null, now);
  }
  try {
    const r = await doCall(env, `sos:${id}`, '/sos/view', { token: t });
    return sosPage(r.ok ? r : null, now);
  } catch {
    return page('Please try again', 'The service did not answer. Reload this page in a moment.');
  }
}

/** The contact's links: GET shows a page with a button; only its POST confirms or stops. */
async function contactLink(request, env, url) {
  const stop = url.pathname.endsWith('/stop');
  let c = url.searchParams.get('c');
  let t = url.searchParams.get('t');
  if (request.method === 'POST') {
    const form = new URLSearchParams(await request.text());
    c = form.get('c');
    t = form.get('t');
  }
  if (!env.CHECKINS || !c || !CONTACT_KEY.test(c) || !t || !SECRET_FORMAT.test(t)) {
    return page('This link is not valid', 'It may have been copied only in part. Nothing was changed.');
  }
  if (request.method === 'GET') {
    return stop
      ? page('Stop TravelBuddy e-mail?', 'Press the button and no TravelBuddy e-mail will be sent to this address ' +
        'again, including check-in alerts.', { c, t, label: 'Stop all e-mail' })
      : page('Be a safety contact?', 'Press Confirm to agree: if the traveler who added you misses a check-in, you ' +
        'will get one e-mail with their last known location and plan; if they press their discreet SOS, one ' +
        'e-mail with a link to their location for up to an hour. Nothing else is sent.',
      { c, t, label: 'Confirm' });
  }
  let r;
  try {
    r = await doCall(env, `contact:${c}`, stop ? '/contact/stop' : '/contact/confirm', { token: t });
  } catch {
    return page('Please try again', 'The service did not answer. Nothing was changed.');
  }
  if (!r.ok) return page('This link is not valid', 'It may have expired or been used. Nothing was changed.');
  return stop
    ? page('Stopped', 'No TravelBuddy e-mail will be sent to this address again.')
    : page('Confirmed', 'Thank you. You will only hear from TravelBuddy if the traveler misses a check-in or ' +
      'presses their SOS.');
}

export async function handle(request, env, deps = {}) {
  const d = { fetch: deps.fetch ?? fetch, now: deps.now ?? Date.now, supply: deps.supply, stays: deps.stays };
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
          maps: Boolean(env.MAPS_SERVER_KEY),
          travel: Boolean(env.DUFFEL_ACCESS_TOKEN),
          email: Boolean(env.EMAIL_API_KEY),
          checkins: Boolean(env.CHECKINS),
          groups: Boolean(env.GROUPS),
        },
      });
    case 'GET /v1/config': {
      const s = settings(env);
      return json(200, { live: { enabled: s.liveEnabled, model: s.model }, face: { enabled: s.faceEnabled },
        places: { enabled: s.placesEnabled }, routes: { enabled: s.routesEnabled },
        travel: { enabled: s.travelEnabled, booking: s.travelBooking, test: s.travelTest, stays: s.staysEnabled },
        checkin: { enabled: s.checkinEnabled, email: s.checkinEnabled, sms: false, push: false },
        groups: { enabled: s.groupsEnabled } });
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
    case 'POST /v1/place':
      return maps(request, env, d, 'place');
    case 'POST /v1/route':
      return maps(request, env, d, 'route');
    case 'POST /v1/travel/places':
      return travel(request, env, d, 'places');
    case 'POST /v1/travel/flights/search':
      return travel(request, env, d, 'search');
    case 'POST /v1/travel/flights/offer':
      return travel(request, env, d, 'offer');
    case 'POST /v1/travel/flights/book':
      return travel(request, env, d, 'book');
    case 'POST /v1/travel/flights/cancel':
      return travel(request, env, d, 'cancel');
    case 'POST /v1/travel/flights/cancel/confirm':
      return travel(request, env, d, 'cancel-confirm');
    case 'POST /v1/checkin/contact':
    case 'POST /v1/checkin/contact/status':
    case 'POST /v1/checkin/start':
    case 'POST /v1/checkin/ping':
    case 'POST /v1/checkin/extend':
    case 'POST /v1/checkin/end':
    case 'POST /v1/checkin/status':
      return checkin(request, env, d, url.pathname.slice('/v1/checkin/'.length));
    case 'GET /v1/checkin/confirm':
    case 'POST /v1/checkin/confirm':
    case 'GET /v1/checkin/stop':
    case 'POST /v1/checkin/stop':
      return contactLink(request, env, url);
    case 'POST /v1/sos/start':
    case 'POST /v1/sos/ping':
    case 'POST /v1/sos/end':
      return sos(request, env, d, url.pathname.slice('/v1/sos/'.length));
    case 'GET /v1/sos/view':
      return sosLink(env, url, d.now());
    case 'POST /v1/group/share':
    case 'POST /v1/group/join':
    case 'POST /v1/group/invite':
    case 'POST /v1/group/sync':
    case 'POST /v1/group/leave':
    case 'POST /v1/group/where':
    case 'POST /v1/group/point':
    case 'POST /v1/group/vote':
      return group(request, env, d, url.pathname.slice('/v1/group/'.length));
    case 'POST /v1/travel/stays/search':
      return travel(request, env, d, 'stays-search');
    case 'POST /v1/travel/stays/rates':
      return travel(request, env, d, 'stays-rates');
    case 'POST /v1/travel/stays/quote':
      return travel(request, env, d, 'stays-quote');
    case 'POST /v1/travel/stays/book':
      return travel(request, env, d, 'stays-book');
    default: {
      const known = ['/health', '/v1/config', '/v1/install', '/v1/live/token', '/v1/face/token', '/v1/place',
        '/v1/route', '/v1/travel/places', '/v1/travel/flights/search', '/v1/travel/flights/offer',
        '/v1/travel/flights/book', '/v1/travel/flights/cancel', '/v1/travel/flights/cancel/confirm',
        '/v1/travel/stays/search', '/v1/travel/stays/rates', '/v1/travel/stays/quote',
        '/v1/travel/stays/book', '/v1/checkin/contact', '/v1/checkin/contact/status', '/v1/checkin/start',
        '/v1/checkin/ping', '/v1/checkin/extend', '/v1/checkin/end', '/v1/checkin/status', '/v1/group/share',
        '/v1/group/join', '/v1/group/invite', '/v1/group/sync', '/v1/group/leave', '/v1/group/where',
        '/v1/group/point', '/v1/group/vote', '/v1/sos/start', '/v1/sos/ping', '/v1/sos/end', '/v1/sos/view'];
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
