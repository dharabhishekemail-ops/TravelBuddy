import assert from 'node:assert/strict';
import { test } from 'node:test';

import { handle } from '../src/index.js';
import { MAX_PHOTOS, PLACES_SEARCH_URL, ROUTES_URL, checkRoute } from '../src/places.js';
import { NOW, env, req } from './helpers.js';

const KEY = 'test-maps-key-not-real';
const on = (over = {}) => env({
  MAPS_SERVER_KEY: KEY, PLACES_ENABLED: 'true', PLACES_DAILY: '3', PLACES_INSTALL_DAILY: '2',
  ROUTES_ENABLED: 'true', ROUTES_DAILY: '5', ROUTES_INSTALL_DAILY: '5', ...over,
});

// Google, faked: records every call; answers the place search, photo media and routes.
function fakeMaps({ places, routes, fail } = {}) {
  const calls = [];
  return {
    calls,
    async fetch(url, init = {}) {
      calls.push({ url: String(url), init });
      if (fail) return new Response('{}', { status: 500 });
      if (String(url) === PLACES_SEARCH_URL) return Response.json({ places: places ?? [] });
      if (String(url) === ROUTES_URL) return Response.json({ routes: routes ?? [] });
      const m = /^https:\/\/places\.googleapis\.com\/v1\/(places\/[^/]+\/photos\/[^/]+)\/media/.exec(String(url));
      if (m) return Response.json({ photoUri: `https://lh3.googleusercontent.com/${m[1].split('/').pop()}` });
      return new Response('{}', { status: 404 });
    },
  };
}

const leCafe = {
  id: 'abc',
  displayName: { text: 'Le Café', languageCode: 'en' },
  formattedAddress: 'Goubert Ave, White Town, Puducherry 605001',
  location: { latitude: 11.9314, longitude: 79.8378 },
  googleMapsUri: 'https://maps.google.com/?cid=1',
  photos: [1, 2, 3, 4, 5].map((n) => ({
    name: `places/abc/photos/p${n}`,
    authorAttributions: [{ displayName: `Author ${n}`, uri: `https://maps.google.com/contrib/${n}` }],
  })),
};

async function register(e) {
  const res = await handle(req('POST', '/v1/install'), e, { now: () => NOW });
  return (await res.json()).token;
}

const ask = (e, google, path, body, token) =>
  handle(req('POST', path, { body, token }), e, { fetch: google.fetch, now: () => NOW });

test('places and routes are off until switched on with a key, whatever else is set', async () => {
  for (const e of [env(), env({ PLACES_ENABLED: 'true', ROUTES_ENABLED: 'true' }), on({ PLACES_ENABLED: 'yes',
    ROUTES_ENABLED: 'TRUE' })]) {
    const google = fakeMaps({ places: [leCafe] });
    const t = await register(e);
    assert.equal((await ask(e, google, '/v1/place', { query: 'Le Café Puducherry' }, t)).status, 503);
    assert.equal((await ask(e, google, '/v1/route', { origin: 'A', destination: 'B' }, t)).status, 503);
    assert.equal(google.calls.length, 0, 'Google is never called');
  }
  const config = await (await handle(req('GET', '/v1/config'), on())).json();
  assert.deepEqual([config.places, config.routes], [{ enabled: true }, { enabled: true }]);
});

test('a place: one search in the cheapest fields, three photos with their credits, the key never answered', async () => {
  const e = on();
  const google = fakeMaps({ places: [leCafe] });
  const t = await register(e);
  const res = await ask(e, google, '/v1/place', { query: 'Le Café, Goubert Avenue, Puducherry', language: 'bn' }, t);
  assert.equal(res.status, 200);
  const text = await res.text();
  assert.ok(!text.includes(KEY));
  const place = JSON.parse(text);
  assert.equal(place.name, 'Le Café');
  assert.deepEqual(place.location, { lat: 11.9314, lng: 79.8378 });
  assert.equal(place.photos.length, MAX_PHOTOS);
  assert.deepEqual(place.photos[0], { uri: 'https://lh3.googleusercontent.com/p1',
    credits: [{ name: 'Author 1', uri: 'https://maps.google.com/contrib/1' }] });
  const search = google.calls[0];
  assert.equal(search.init.headers['x-goog-api-key'], KEY);
  assert.ok(!search.init.headers['x-goog-fieldmask'].includes('rating'), 'no Enterprise fields');
  assert.deepEqual(JSON.parse(search.init.body),
    { textQuery: 'Le Café, Goubert Avenue, Puducherry', languageCode: 'bn', maxResultCount: 1 });
  assert.equal(google.calls.length, 1 + MAX_PHOTOS);
  assert.ok(google.calls.slice(1).every((c) => c.url.includes('skipHttpRedirect=true')));
});

test('a place: nothing found, bad requests, no install, and the daily caps', async () => {
  const e = on();
  const t = await register(e);
  assert.deepEqual(await (await ask(e, fakeMaps(), '/v1/place', { query: 'Nowhere' }, t)).json(), { found: false });
  for (const body of [{}, { query: '' }, { query: 'x'.repeat(201) }, { query: 'ok', language: 'not a tag!' }]) {
    assert.equal((await ask(e, fakeMaps(), '/v1/place', body, t)).status, 400, JSON.stringify(body));
  }
  assert.equal((await ask(e, fakeMaps(), '/v1/place', { query: 'Le Café' })).status, 401);
  // The install's two for today are used (one above, one here); the third is refused.
  assert.equal((await ask(e, fakeMaps({ places: [leCafe] }), '/v1/place', { query: 'Le Café' }, t)).status, 200);
  assert.equal((await ask(e, fakeMaps({ places: [leCafe] }), '/v1/place', { query: 'Le Café' }, t)).status, 429);
  // Google failing gives the count back and says so.
  const e2 = on();
  const t2 = await register(e2);
  assert.equal((await ask(e2, fakeMaps({ fail: true }), '/v1/place', { query: 'Le Café' }, t2)).status, 502);
  assert.equal((await ask(e2, fakeMaps({ places: [leCafe] }), '/v1/place', { query: 'Le Café' }, t2)).status, 200);
  assert.equal((await ask(e2, fakeMaps({ places: [leCafe] }), '/v1/place', { query: 'Le Café' }, t2)).status, 200);
});

test('a route: the line, time and distance in Essentials fields; places or positions; travel modes', async () => {
  const e = on();
  const t = await register(e);
  const google = fakeMaps({ routes: [{ duration: '1395s', distanceMeters: 7100,
    polyline: { encodedPolyline: '_p~iF~ps|U_ulLnnqC' } }] });
  const res = await ask(e, google, '/v1/route', { origin: { lat: 11.964, lng: 79.812 },
    destination: 'Le Café, Goubert Avenue, Puducherry', mode: 'driving', language: 'en' }, t);
  assert.deepEqual(await res.json(), { found: true, seconds: 1395, meters: 7100, polyline: '_p~iF~ps|U_ulLnnqC' });
  const call = google.calls[0];
  assert.equal(call.init.headers['x-goog-fieldmask'], 'routes.duration,routes.distanceMeters,routes.polyline.encodedPolyline');
  assert.deepEqual(JSON.parse(call.init.body), {
    origin: { location: { latLng: { latitude: 11.964, longitude: 79.812 } } },
    destination: { address: 'Le Café, Goubert Avenue, Puducherry' }, travelMode: 'DRIVE', languageCode: 'en',
  });
  assert.deepEqual(await (await ask(e, fakeMaps(), '/v1/route', { origin: 'A', destination: 'B' }, t)).json(),
    { found: false });
  for (const [mode, g] of [['walking', 'WALK'], ['transit', 'TRANSIT'], ['bicycling', 'BICYCLE']]) {
    assert.equal(checkRoute({ origin: 'A', destination: 'B', mode }).travelMode, g);
  }
  for (const body of [{ origin: 'A' }, { origin: 'A', destination: 'B', mode: 'fly' },
    { origin: { lat: 91, lng: 0 }, destination: 'B' }, { origin: '', destination: 'B' }]) {
    assert.equal((await ask(e, fakeMaps(), '/v1/route', body, t)).status, 400, JSON.stringify(body));
  }
});

test('the shipped configuration: places and routes off, caps inside the free allowance', async () => {
  const { readFileSync } = await import('node:fs');
  const toml = readFileSync(new URL('../wrangler.toml', import.meta.url), 'utf8');
  const v = (name) => /^NAME = "([^"]*)"$/m.exec(toml.replace('NAME', name))?.[1]
    ?? new RegExp(`^${name} = "([^"]*)"$`, 'm').exec(toml)?.[1];
  assert.equal(v('PLACES_ENABLED'), 'false');
  assert.equal(v('ROUTES_ENABLED'), 'false');
  // Routes: Essentials 10,000 a month free; places: one search and up to three photos each.
  assert.ok(Number(v('ROUTES_DAILY')) * 31 <= 10000);
  assert.ok(Number(v('PLACES_DAILY')) * 31 * MAX_PHOTOS <= 1000);
  assert.ok(!toml.includes('MAPS_SERVER_KEY ='), 'the key is a secret, never in the file');
});
