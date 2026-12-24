// Stays from Agoda's affiliate programme (WP-39 phase 1; docs/design/WP39_TRAVEL_AGENT_PLAN.md).
//
// Agoda Affiliate Lite API V2.0 (partners.agoda.com/Content/Documents/AffiliateLiteApi/Affiliate_Lite_API_V2.0.pdf,
// read 25-Dec-2026): POST JSON {criteria: {additional: {...}, checkInDate, checkOutDate, cityId | hotelId}} with the
// headers "Authorization: <siteid>:<apikey>" and "Accept-Encoding: gzip,deflate"; the answer is {results: [...]} or
// {error: {id, message}} (911 = no result).  Each result carries Agoda's landingURL with our partner id, so the
// traveler books on Agoda in their own name (the agreement forbids reselling) and the commission is credited.
//
// The documented address is plain HTTP and HTTPS is arranged with Agoda's account manager; this adapter refuses
// any address that is not https://, so the API key never travels unencrypted.  The key is never in an answer.

export class StaysError extends Error {
  constructor(status, code, message) {
    super(message);
    this.status = status;
    this.code = code;
  }
}

const DATE = /^\d{4}-\d{2}-\d{2}$/;
const SORTS = new Set(['Recommended', 'PriceAsc', 'PriceDesc', 'StarRatingDesc', 'AllGuestsReviewScore']);
const TIMEOUT_MS = 15000;
const DAY_MS = 24 * 60 * 60 * 1000;

function day(text) {
  if (typeof text !== 'string' || !DATE.test(text)) return null;
  const t = Date.parse(`${text}T00:00:00Z`);
  return Number.isNaN(t) || new Date(t).toISOString().slice(0, 10) !== text ? null : t;
}

const intIn = (v, lo, hi) => Number.isInteger(v) && v >= lo && v <= hi;

/** Checks the app's search and builds Agoda's request; throws StaysError(400) on bad input. */
export function staysRequest(q, now = Date.now()) {
  if (q === null || typeof q !== 'object') throw new StaysError(400, 'bad-search', 'A search object is required.');
  if (!intIn(q.cityId, 1, 10_000_000)) throw new StaysError(400, 'bad-search', 'cityId must be an Agoda city id.');
  const checkIn = day(q.checkIn);
  const checkOut = day(q.checkOut);
  if (checkIn === null || checkOut === null) {
    throw new StaysError(400, 'bad-search', 'checkIn and checkOut must be dates (YYYY-MM-DD).');
  }
  const today = Math.floor(now / DAY_MS) * DAY_MS;
  if (checkIn < today - DAY_MS || checkIn > today + 500 * DAY_MS) {
    throw new StaysError(400, 'bad-search', 'checkIn must be from today to about 16 months ahead.');
  }
  const nights = (checkOut - checkIn) / DAY_MS;
  if (nights < 1 || nights > 30) throw new StaysError(400, 'bad-search', 'A stay is 1 to 30 nights.');
  const adults = q.adults ?? 2;
  if (!intIn(adults, 1, 9)) throw new StaysError(400, 'bad-search', 'adults must be 1 to 9.');
  const ages = q.childrenAges ?? [];
  if (!Array.isArray(ages) || ages.length > 6 || !ages.every((a) => intIn(a, 0, 17))) {
    throw new StaysError(400, 'bad-search', 'childrenAges must be up to 6 ages from 0 to 17.');
  }
  const currency = q.currency ?? 'USD';
  if (typeof currency !== 'string' || !/^[A-Z]{3}$/.test(currency)) {
    throw new StaysError(400, 'bad-search', 'currency must be a 3-letter code.');
  }
  const language = q.language ?? 'en-us';
  if (typeof language !== 'string' || !/^[a-z]{2}-[a-z]{2}$/.test(language)) {
    throw new StaysError(400, 'bad-search', 'language must look like en-us.');
  }
  const sortBy = q.sortBy ?? 'Recommended';
  if (!SORTS.has(sortBy)) throw new StaysError(400, 'bad-search', 'sortBy is not a supported order.');
  const maxResult = q.maxResult ?? 10;
  if (!intIn(maxResult, 1, 30)) throw new StaysError(400, 'bad-search', 'maxResult must be 1 to 30.');
  const maxDailyRate = q.maxDailyRate ?? 100000;
  if (typeof maxDailyRate !== 'number' || !(maxDailyRate > 0) || maxDailyRate > 10_000_000) {
    throw new StaysError(400, 'bad-search', 'maxDailyRate must be a positive amount.');
  }
  const minStars = q.minStars ?? 0;
  const minReview = q.minReview ?? 0;
  if (typeof minStars !== 'number' || minStars < 0 || minStars > 5 ||
    typeof minReview !== 'number' || minReview < 0 || minReview > 10) {
    throw new StaysError(400, 'bad-search', 'minStars is 0 to 5 and minReview 0 to 10.');
  }
  return {
    criteria: {
      additional: {
        currency,
        dailyRate: { minimum: 0, maximum: maxDailyRate },
        discountOnly: false,
        language,
        maxResult,
        minimumReviewScore: minReview,
        minimumStarRating: minStars,
        occupancy: {
          numberOfAdult: adults,
          numberOfChildren: ages.length,
          ...(ages.length ? { childrenAges: ages } : {}),
        },
        sortBy,
      },
      checkInDate: q.checkIn,
      checkOutDate: q.checkOut,
      cityId: q.cityId,
    },
  };
}

const num = (v) => (typeof v === 'number' && Number.isFinite(v) ? v : null);
const str = (v) => (typeof v === 'string' ? v : null);

/** One result in the app's words; anything malformed is dropped, never guessed. */
export function stayOf(r, nights) {
  const id = r?.hotelId;
  const name = str(r?.hotelName);
  const perNight = num(r?.dailyRate);
  const currency = str(r?.currency);
  const link = str(r?.landingURL);
  if (!Number.isInteger(id) || !name || perNight === null || perNight <= 0 || !currency || !link ||
    !link.startsWith('https://www.agoda.com/')) {
    return null;
  }
  const image = str(r.imageURL);
  return {
    provider: 'agoda',
    id: String(id),
    name,
    stars: num(r.starRating),
    review: num(r.reviewScore),
    reviewCount: Number.isInteger(r.reviewCount) ? r.reviewCount : null,
    // Agoda: "Daily rate, sell exclusive" (before taxes and fees).  The total is per night x nights, labelled so.
    perNight,
    total: Math.round(perNight * nights * 100) / 100,
    pricesExclude: 'taxes and fees',
    currency,
    breakfast: r.includeBreakfast === true,
    wifi: r.freeWifi === true,
    // The 2018 document shows http:// image addresses; the app loads only https (App Transport Security).  Whether
    // Agoda's image host answers on https is to be confirmed with the first real results.
    image: image && image.startsWith('http') ? image.replace(/^http:/, 'https:') : null,
    bookUrl: link,
  };
}

/** Searches Agoda; returns {stays, quotedAt}.  Throws StaysError with the status to give the app. */
export async function searchStays({ siteId, apiKey, base }, q, { fetchImpl = fetch, now = Date.now } = {}) {
  if (!siteId || !apiKey || typeof base !== 'string' || !base.startsWith('https://')) {
    throw new StaysError(503, 'not-configured', 'Stays are not set up yet.');
  }
  const body = staysRequest(q, now());
  const nights = (day(q.checkOut) - day(q.checkIn)) / DAY_MS;
  let res;
  try {
    res = await fetchImpl(base, {
      method: 'POST',
      headers: {
        'content-type': 'application/json',
        'accept-encoding': 'gzip,deflate',
        authorization: `${siteId}:${apiKey}`,
      },
      body: JSON.stringify(body),
      signal: AbortSignal.timeout(TIMEOUT_MS),
    });
  } catch {
    throw new StaysError(502, 'stays-unavailable', 'The stays service could not be reached.');
  }
  let data = null;
  try {
    data = await res.json();
  } catch {
    data = null;
  }
  if (data?.error?.id === 911) return { stays: [], quotedAt: new Date(now()).toISOString() };
  if (!res.ok || !Array.isArray(data?.results)) {
    // Only Agoda's status number is passed on, never its text.
    throw new StaysError(res.status === 401 || res.status === 403 ? 503 : 502, 'stays-unavailable',
      `The stays service refused the search (${res.status}).`);
  }
  const stays = data.results.map((r) => stayOf(r, nights)).filter(Boolean);
  return { stays, quotedAt: new Date(now()).toISOString() };
}
