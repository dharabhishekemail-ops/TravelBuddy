import assert from 'node:assert/strict';
import { test } from 'node:test';

import { handle } from '../src/index.js';
import { stayOf, staysRequest } from '../src/stays_agoda.js';
import { NOW, env, fakeGoogle, req } from './helpers.js';

// NOW is 2026-12-22.
const search = { cityId: 5085, checkIn: '2027-04-10', checkOut: '2027-04-13', adults: 2, currency: 'INR',
  language: 'en-us', sortBy: 'PriceAsc', maxResult: 3 };

const result = (over = {}) => ({
  hotelId: 463019, hotelName: 'Hotel Kyoto', starRating: 3.5, reviewScore: 8.4, reviewCount: 1203,
  currency: 'INR', dailyRate: 7400.5, crossedOutRate: 9000, discountPercentage: 18, freeWifi: true,
  includeBreakfast: false, imageURL: 'http://pix6.agoda.net/hotelImages/1.jpg?s=800x600',
  landingURL: 'https://www.agoda.com/partners/partnersearch.aspx?cid=123456&hid=463019', ...over,
});

const agoda = (respond) => fakeGoogle(respond ?? (() => new Response(JSON.stringify({
  results: [result(), result({ hotelId: 2, hotelName: 'Broken', dailyRate: null }),
    result({ hotelId: 3, hotelName: 'Elsewhere', landingURL: 'https://evil.example/x' })] }))));

const staysEnv = (over = {}) => env({ STAYS_ENABLED: 'true', STAYS_DAILY_SEARCHES: '50',
  STAYS_INSTALL_DAILY_SEARCHES: '10', AGODA_SITE_ID: '123456', AGODA_API_KEY: 'test-agoda-key-not-real',
  AGODA_API_URL: 'https://affiliateapi.example/affiliateservice/lt_v1', ...over });

async function register(e, ip) {
  const res = await handle(req('POST', '/v1/install', { ip }), e, { now: () => NOW });
  return (await res.json()).token;
}

async function ask(e, service, { body = search, token, ip } = {}) {
  const t = token ?? (await register(e, ip));
  return handle(req('POST', '/v1/travel/stays/search', { body, token: t, ip }), e,
    { fetch: service.fetch, now: () => NOW });
}

test('a stay search: Agoda is asked as documented, answers come back in our words', async () => {
  const e = staysEnv();
  const service = agoda();
  const res = await ask(e, service);
  assert.equal(res.status, 200);
  const text = await res.text();
  assert.ok(!text.includes(e.AGODA_API_KEY));
  const body = JSON.parse(text);
  assert.equal(body.left, 9);
  assert.equal(body.quotedAt, new Date(NOW).toISOString());
  // Malformed results and links that are not Agoda's are dropped, never guessed.
  assert.deepEqual(body.stays, [{
    provider: 'agoda', id: '463019', name: 'Hotel Kyoto', stars: 3.5, review: 8.4, reviewCount: 1203,
    perNight: 7400.5, total: 22201.5, pricesExclude: 'taxes and fees', currency: 'INR', breakfast: false,
    wifi: true, image: 'https://pix6.agoda.net/hotelImages/1.jpg?s=800x600',
    bookUrl: 'https://www.agoda.com/partners/partnersearch.aspx?cid=123456&hid=463019',
  }]);
  const call = service.calls[0];
  assert.equal(call.url, e.AGODA_API_URL);
  assert.equal(call.init.headers.authorization, '123456:test-agoda-key-not-real');
  assert.equal(call.init.headers['accept-encoding'], 'gzip,deflate');
  assert.deepEqual(call.body, { criteria: {
    additional: { currency: 'INR', dailyRate: { minimum: 0, maximum: 100000 }, discountOnly: false,
      language: 'en-us', maxResult: 3, minimumReviewScore: 0, minimumStarRating: 0,
      occupancy: { numberOfAdult: 2, numberOfChildren: 0 }, sortBy: 'PriceAsc' },
    checkInDate: '2027-04-10', checkOutDate: '2027-04-13', cityId: 5085 } });
});

test('children travel with their ages; no result is an empty list', async () => {
  const r = staysRequest({ ...search, childrenAges: [4, 9] }, NOW);
  assert.deepEqual(r.criteria.additional.occupancy, { numberOfAdult: 2, numberOfChildren: 2, childrenAges: [4, 9] });
  const none = agoda(() => new Response(JSON.stringify({ error: { id: 911, message: 'No search result' } })));
  const res = await ask(staysEnv(), none);
  assert.equal(res.status, 200);
  assert.deepEqual((await res.json()).stays, []);
});

test('bad searches are refused before Agoda', async () => {
  const bad = [
    { ...search, cityId: 0 }, { ...search, cityId: '5085' }, { ...search, checkIn: '2027-02-30' },
    { ...search, checkOut: '2027-04-10' }, { ...search, checkOut: '2027-06-01' },
    { ...search, checkIn: '2026-01-01', checkOut: '2026-01-03' }, { ...search, adults: 0 },
    { ...search, childrenAges: [18] }, { ...search, currency: 'inr' }, { ...search, language: 'English' },
    { ...search, sortBy: 'Cheapest' }, { ...search, maxResult: 50 }, { ...search, maxDailyRate: -1 },
    { ...search, minStars: 6 },
  ];
  for (const body of bad) {
    const service = agoda();
    const res = await ask(staysEnv(), service, { body });
    assert.equal(res.status, 400, JSON.stringify(body));
    assert.equal((await res.json()).error, 'bad-search');
    assert.equal(service.calls.length, 0);
  }
});

test('off unless switched on; never over plain http; needs an install', async () => {
  for (const value of [undefined, 'false', 'TRUE']) {
    const res = await ask(staysEnv({ STAYS_ENABLED: value }), agoda());
    assert.equal(res.status, 503);
    assert.equal((await res.json()).error, 'stays-off');
  }
  for (const over of [{ AGODA_API_KEY: undefined }, { AGODA_API_URL: undefined },
    { AGODA_API_URL: 'http://affiliateapi7643.agoda.com/affiliateservice/lt_v1' }]) {
    const service = agoda();
    const res = await ask(staysEnv(over), service);
    assert.equal(res.status, 503, JSON.stringify(over));
    assert.equal((await res.json()).error, 'not-configured');
    assert.equal(service.calls.length, 0, 'the key never travels over http');
  }
  const r = await handle(req('POST', '/v1/travel/stays/search', { body: search }), staysEnv(),
    { fetch: agoda().fetch, now: () => NOW });
  assert.equal(r.status, 401);
});

test('limits per phone; Agoda refusing or down gives a clear status and the search back', async () => {
  const e = staysEnv({ STAYS_INSTALL_DAILY_SEARCHES: '1' });
  const token = await register(e);
  for (const respond of [() => new Response('{"error":{"id":1,"message":"bad key abc"}}', { status: 401 }),
    () => new Response('oops', { status: 500 }), () => { throw new TypeError('down'); }]) {
    const res = await ask(e, agoda(respond), { token });
    assert.ok(res.status === 502 || res.status === 503);
    const body = await res.text();
    assert.equal(JSON.parse(body).error, 'stays-unavailable');
    assert.ok(!body.includes('abc') && !body.includes('oops'));
  }
  assert.equal((await ask(e, agoda(), { token })).status, 200, 'failures gave their search back');
  const over = await ask(e, agoda(), { token });
  assert.equal(over.status, 429);
  assert.equal((await over.json()).error, 'install-cap');
});

test('a result without its price or with a foreign link is not shown', () => {
  assert.equal(stayOf(result({ dailyRate: 0 }), 2), null);
  assert.equal(stayOf(result({ landingURL: 'http://www.agoda.com/x' }), 2), null);
  assert.equal(stayOf(result({ hotelId: '1' }), 2), null);
  assert.equal(stayOf(result({ imageURL: null }), 2).image, null);
});
