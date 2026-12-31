// Places and routes for Lina's screens (31-Dec-2026): a place she recommends with Google's own photos, and the
// route line on the in-app map.  Google Maps Platform, called only from here so the server key never reaches a
// phone; off until Abhishek turns them on (PLACES_ENABLED / ROUTES_ENABLED) and sets MAPS_SERVER_KEY, and
// counted per day like live sessions.  Field masks keep each call in the cheapest SKU that has what is shown:
//   Text Search Pro (name, address, location, Maps link, photo references), Place Photos (each photo shown),
//   Compute Routes Essentials (duration, distance, polyline).
// Google's terms: photos are shown with their authors' attributions and "Google" credit, never stored.

export const PLACES_SEARCH_URL = 'https://places.googleapis.com/v1/places:searchText';
export const ROUTES_URL = 'https://routes.googleapis.com/directions/v2:computeRoutes';
const PLACE_FIELDS = [
  'places.id', 'places.displayName', 'places.formattedAddress', 'places.location', 'places.googleMapsUri',
  'places.photos',
].join(',');
const ROUTE_FIELDS = 'routes.duration,routes.distanceMeters,routes.polyline.encodedPolyline';
export const MAX_PHOTOS = 3;
const PHOTO_WIDTH = 1200;
const MODES = { driving: 'DRIVE', walking: 'WALK', transit: 'TRANSIT', bicycling: 'BICYCLE' };

export class PlacesError extends Error {
  constructor(status, message) {
    super(message);
    this.status = status;
  }
}

const text = (v, max) => typeof v === 'string' && v.trim().length > 0 && v.length <= max;

/** Checks a place request: { query, language }. */
export function checkPlace(body) {
  if (!text(body.query, 200)) throw new PlacesError(400, 'query must be 1-200 characters.');
  if (body.language !== undefined && !(typeof body.language === 'string' && /^[A-Za-z-]{2,20}$/.test(body.language))) {
    throw new PlacesError(400, 'language must be a BCP 47 tag.');
  }
  return { query: body.query.trim(), language: body.language };
}

function endpoint(v, name) {
  if (text(v, 200)) return { address: v.trim() };
  if (v && typeof v === 'object' && Number.isFinite(v.lat) && Number.isFinite(v.lng) &&
      Math.abs(v.lat) <= 90 && Math.abs(v.lng) <= 180) {
    return { location: { latLng: { latitude: v.lat, longitude: v.lng } } };
  }
  throw new PlacesError(400, `${name} must be a place name or { lat, lng }.`);
}

/** Checks a route request: { origin, destination, mode, language }. */
export function checkRoute(body) {
  const mode = body.mode ?? 'driving';
  if (!Object.hasOwn(MODES, mode)) throw new PlacesError(400, 'mode must be driving, walking, transit or bicycling.');
  return {
    origin: endpoint(body.origin, 'origin'),
    destination: endpoint(body.destination, 'destination'),
    travelMode: MODES[mode],
    language: typeof body.language === 'string' && /^[A-Za-z-]{2,20}$/.test(body.language) ? body.language : undefined,
  };
}

async function google(f, url, init) {
  const res = await f(url, init);
  if (!res.ok) throw new PlacesError(502, `Google answered ${res.status}.`);
  return res.json();
}

/** One place for a query, with up to MAX_PHOTOS photo addresses (short-lived Google URLs) and their credits. */
export async function findPlace(key, { query, language }, f) {
  const found = await google(f, PLACES_SEARCH_URL, {
    method: 'POST',
    headers: { 'content-type': 'application/json', 'x-goog-api-key': key, 'x-goog-fieldmask': PLACE_FIELDS },
    body: JSON.stringify({ textQuery: query, languageCode: language, maxResultCount: 1 }),
  });
  const p = found.places?.[0];
  if (!p) return { found: false };
  const photos = [];
  for (const photo of (p.photos ?? []).slice(0, MAX_PHOTOS)) {
    if (typeof photo.name !== 'string' || !/^places\/[^/]+\/photos\/[^/]+$/.test(photo.name)) continue;
    const media = await google(f,
      `https://places.googleapis.com/v1/${photo.name}/media?maxWidthPx=${PHOTO_WIDTH}&skipHttpRedirect=true`,
      { headers: { 'x-goog-api-key': key } });
    if (typeof media.photoUri !== 'string' || !media.photoUri.startsWith('https://')) continue;
    photos.push({
      uri: media.photoUri,
      credits: (photo.authorAttributions ?? [])
        .filter((a) => typeof a.displayName === 'string')
        .map((a) => ({ name: a.displayName, uri: typeof a.uri === 'string' && a.uri.startsWith('https://') ? a.uri : null })),
    });
  }
  return {
    found: true,
    name: p.displayName?.text ?? query,
    address: p.formattedAddress ?? null,
    location: p.location ? { lat: p.location.latitude, lng: p.location.longitude } : null,
    mapsUri: typeof p.googleMapsUri === 'string' && p.googleMapsUri.startsWith('https://') ? p.googleMapsUri : null,
    photos,
  };
}

/** The route: seconds, meters and Google's encoded polyline. */
export async function findRoute(key, route, f) {
  const got = await google(f, ROUTES_URL, {
    method: 'POST',
    headers: { 'content-type': 'application/json', 'x-goog-api-key': key, 'x-goog-fieldmask': ROUTE_FIELDS },
    body: JSON.stringify({
      origin: route.origin,
      destination: route.destination,
      travelMode: route.travelMode,
      languageCode: route.language,
    }),
  });
  const r = got.routes?.[0];
  if (!r?.polyline?.encodedPolyline) return { found: false };
  return {
    found: true,
    seconds: Number.parseInt(String(r.duration ?? '0').replace('s', ''), 10) || 0,
    meters: r.distanceMeters ?? 0,
    polyline: r.polyline.encodedPolyline,
  };
}
