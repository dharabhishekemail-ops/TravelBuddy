import assert from 'node:assert/strict';
import { test } from 'node:test';

import { handle } from '../src/index.js';
import { DUFFEL_API, checkBooking, checkFlightSearch, isTestToken, normalizeOffer } from '../src/travel.js';
import { NOW, env, req } from './helpers.js';

const TEST_TOKEN = 'duffel_test_not-a-real-token';
const LIVE_TOKEN = 'duffel_live_not-a-real-token';
const TODAY = new Date(NOW).toISOString().slice(0, 10);
const day = (n) => new Date(NOW + n * 86400000).toISOString().slice(0, 10);

const on = (over = {}) => env({
  TRAVEL_ENABLED: 'true', DUFFEL_ACCESS_TOKEN: TEST_TOKEN, TRAVEL_SEARCH_DAILY: '5',
  TRAVEL_SEARCH_INSTALL_DAILY: '3', TRAVEL_BOOK_INSTALL_DAILY: '2', ...over,
});

// One segment and one offer in the shape of Duffel's documented answers (v2, read 31-Dec-2026).
const airport = (code, name, city) => ({ type: 'airport', iata_code: code, name, city_name: city });
const segment = (from, to, dep, arr, number) => ({
  origin: from, destination: to, departing_at: dep, arriving_at: arr, duration: 'PT2H50M',
  marketing_carrier: { name: 'Duffel Airways', iata_code: 'ZZ' }, marketing_carrier_flight_number: number,
  operating_carrier: { name: 'Duffel Airways', iata_code: 'ZZ' },
  passengers: [{ passenger_id: 'pas_0000AAAAAAAA', baggages: [{ type: 'checked', quantity: 1 },
    { type: 'carry_on', quantity: 1 }] }],
});
const DAC = airport('DAC', 'Hazrat Shahjalal International Airport', 'Dhaka');
const DEL = airport('DEL', 'Indira Gandhi International Airport', 'Delhi');
const SVO = airport('SVO', 'Sheremetyevo International Airport', 'Moscow');
function offer(id, amount, { stops = 0, docs = false, currency = 'USD' } = {}) {
  const segs = stops === 0
    ? [segment(DAC, SVO, `${day(10)}T09:00:00`, `${day(10)}T15:00:00`, '100')]
    : [segment(DAC, DEL, `${day(10)}T09:00:00`, `${day(10)}T11:00:00`, '200'),
      segment(DEL, SVO, `${day(10)}T13:00:00`, `${day(10)}T18:30:00`, '201')];
  return {
    id, total_amount: amount, total_currency: currency, tax_amount: '40.00', tax_currency: currency,
    expires_at: '2027-01-01T00:30:00Z', owner: { name: 'Duffel Airways', iata_code: 'ZZ',
      conditions_of_carriage_url: 'https://duffel.com/conditions' },
    slices: [{ origin: DAC, destination: SVO, duration: 'PT9H30M', segments: segs }],
    conditions: { refund_before_departure: { allowed: true, penalty_amount: '50.00', penalty_currency: currency },
      change_before_departure: { allowed: false } },
    passenger_identity_documents_required: docs,
    passengers: [{ id: 'pas_0000AAAAAAAA', type: 'adult' }],
    payment_requirements: { requires_instant_payment: true },
  };
}

// Duffel, faked: records every call; answers places, offer requests, offers and orders.
function fakeDuffel({ offers = [], priceNow, fail, orderError, cancelError, refund = '120.00' } = {}) {
  const calls = [];
  return {
    calls,
    async fetch(url, init = {}) {
      const u = new URL(String(url));
      const body = init.body ? JSON.parse(init.body) : null;
      calls.push({ url: String(url), path: u.pathname, init, body });
      if (fail) return new Response('{}', { status: fail });
      if (u.pathname === '/places/suggestions') {
        return Response.json({ data: [
          { type: 'airport', iata_code: 'DAC', name: 'Hazrat Shahjalal International Airport', city_name: 'Dhaka',
            iata_country_code: 'BD' },
          { type: 'city', iata_code: 'MOW', name: 'Moscow', iata_country_code: 'RU' },
          { type: 'station', name: 'not an airport' }] });
      }
      if (u.pathname === '/air/offer_requests') return Response.json({ data: { id: 'orq_1', offers } });
      const m = /^\/air\/offers\/(off_\w+)$/.exec(u.pathname);
      if (m) {
        const o = offers.find((x) => x.id === m[1]);
        if (!o) return Response.json({ errors: [{ code: 'not_found' }] }, { status: 404 });
        return Response.json({ data: priceNow ? { ...o, total_amount: priceNow } : o });
      }
      if (u.pathname === '/air/orders') {
        if (orderError) return Response.json({ errors: [{ code: orderError }] }, { status: 422 });
        const o = offers.find((x) => x.id === body.data.selected_offers[0]);
        return Response.json({ data: { id: 'ord_0000TEST', booking_reference: 'RZPNX8', total_amount: o.total_amount,
          total_currency: o.total_currency } });
      }
      if (u.pathname === '/air/order_cancellations') {
        if (cancelError) return Response.json({ errors: [{ code: cancelError }] }, { status: 422 });
        return Response.json({ data: { id: 'ore_0000CANCEL', order_id: body.data.order_id, refund_amount: refund,
          refund_currency: 'GBP', refund_to: 'balance', expires_at: '2027-01-03T10:00:00Z', confirmed_at: null,
          airline_credits: [], live_mode: false } });
      }
      const c = /^\/air\/order_cancellations\/(ore_\w+)\/actions\/confirm$/.exec(u.pathname);
      if (c) {
        if (c[1] !== 'ore_0000CANCEL') return Response.json({ errors: [{ code: 'not_found' }] }, { status: 404 });
        return Response.json({ data: { id: c[1], order_id: 'ord_0000TEST', refund_amount: refund,
          refund_currency: 'GBP', refund_to: 'balance', expires_at: null, confirmed_at: '2027-01-02T12:00:00Z',
          airline_credits: [] } });
      }
      return new Response('{}', { status: 404 });
    },
  };
}

async function register(e) {
  const res = await handle(req('POST', '/v1/install'), e, { now: () => NOW });
  return (await res.json()).token;
}
const ask = (e, duffel, path, body, token) =>
  handle(req('POST', path, { body, token }), e, { fetch: duffel.fetch, now: () => NOW });

const search = { from: 'DAC', to: 'SVO', date: day(10), adults: 1 };
const traveler = { id: 'pas_0000AAAAAAAA', title: 'ms', givenName: 'Nusrat', familyName: 'Jahan',
  bornOn: '1991-03-14', gender: 'f', email: 'nusrat@example.com', phone: '+880 1711 000000' };

test('flights are off until switched on with a provider token, whatever else is set', async () => {
  for (const e of [env(), env({ TRAVEL_ENABLED: 'true' }), on({ TRAVEL_ENABLED: 'yes' })]) {
    const duffel = fakeDuffel({ offers: [offer('off_0000CHEAP1', '320.00')] });
    const t = await register(e);
    for (const path of ['/v1/travel/places', '/v1/travel/flights/search', '/v1/travel/flights/offer',
      '/v1/travel/flights/book']) {
      const res = await ask(e, duffel, path, { query: 'Dha' }, t);
      assert.equal(res.status, 503, path);
      assert.equal((await res.json()).error, 'travel-off');
    }
    assert.equal(duffel.calls.length, 0, 'the provider is never called');
  }
  const config = await (await handle(req('GET', '/v1/config'), on())).json();
  assert.deepEqual(config.travel, { enabled: true, booking: true, test: true, stays: false });
  const live = await (await handle(req('GET', '/v1/config'), on({ DUFFEL_ACCESS_TOKEN: LIVE_TOKEN }))).json();
  assert.deepEqual(live.travel, { enabled: true, booking: false, test: false, stays: false });
  const health = await (await handle(req('GET', '/health'), on())).text();
  assert.ok(!health.includes(TEST_TOKEN), 'the token is never answered');
});

test('places: airports and cities only, with the provider\'s headers and the token kept on the server', async () => {
  const e = on();
  const duffel = fakeDuffel();
  const t = await register(e);
  const res = await ask(e, duffel, '/v1/travel/places', { query: 'Dhaka' }, t);
  assert.equal(res.status, 200);
  const text = await res.text();
  assert.ok(!text.includes(TEST_TOKEN));
  const { places } = JSON.parse(text);
  assert.deepEqual(places.map((p) => p.code), ['DAC', 'MOW']);
  assert.equal(places[1].city, 'Moscow');
  const call = duffel.calls[0];
  assert.equal(call.init.headers['duffel-version'], 'v2');
  assert.equal(call.init.headers.authorization, `Bearer ${TEST_TOKEN}`);
  assert.equal(new URL(call.url).origin, DUFFEL_API);
  assert.equal((await ask(e, duffel, '/v1/travel/places', { query: 'D' }, t)).status, 400);
});

test('a search: one offer request as Duffel documents it, offers cheapest first, counted per phone', async () => {
  const e = on();
  const duffel = fakeDuffel({ offers: [offer('off_0000DEAR01', '780.50'), offer('off_0000CHEAP1', '320.00',
    { stops: 1 })] });
  const t = await register(e);
  const res = await ask(e, duffel, '/v1/travel/flights/search', { ...search, returnDate: day(20),
    children: [7], cabin: 'economy', nonstop: true }, t);
  assert.equal(res.status, 200);
  const answer = await res.json();
  assert.equal(answer.test, true);
  assert.deepEqual(answer.offers.map((o) => o.total.amount), ['320.00', '780.50']);
  const cheap = answer.offers[0];
  assert.equal(cheap.slices[0].stops, 1);
  assert.equal(cheap.slices[0].segments[1].flight, 'ZZ201');
  assert.equal(cheap.slices[0].segments[0].checkedBags, 1);
  assert.equal(cheap.refundable, true);
  assert.deepEqual(cheap.refundPenalty, { amount: '50.00', currency: 'USD' });
  assert.equal(cheap.changeable, false);
  const sent = duffel.calls[0];
  assert.equal(sent.path, '/air/offer_requests');
  assert.equal(new URL(sent.url).searchParams.get('return_offers'), 'true');
  assert.deepEqual(sent.body.data.slices, [{ origin: 'DAC', destination: 'SVO', departure_date: day(10) },
    { origin: 'SVO', destination: 'DAC', departure_date: day(20) }]);
  assert.deepEqual(sent.body.data.passengers, [{ type: 'adult' }, { age: 7 }]);
  assert.equal(sent.body.data.max_connections, 0);
  // Three searches a phone a day (this test's cap), then a clear refusal; a failed search is given back.
  await ask(e, duffel, '/v1/travel/flights/search', search, t);
  await ask(e, duffel, '/v1/travel/flights/search', search, t);
  const fourth = await ask(e, duffel, '/v1/travel/flights/search', search, t);
  assert.equal(fourth.status, 429);
  assert.equal((await fourth.json()).error, 'install-cap');
  const e2 = on();
  const t2 = await register(e2);
  const down = fakeDuffel({ fail: 500 });
  for (let i = 0; i < 4; i++) assert.equal((await ask(e2, down, '/v1/travel/flights/search', search, t2)).status, 502);
  const up = fakeDuffel({ offers: [offer('off_0000CHEAP1', '320.00')] });
  assert.equal((await ask(e2, up, '/v1/travel/flights/search', search, t2)).status, 200, 'failures not counted');
});

test('searches that cannot be right are refused before the provider is asked', () => {
  const bad = [
    { ...search, from: 'Dhaka' }, { ...search, to: 'DAC' }, { ...search, date: day(-1) },
    { ...search, date: '2027-02-30' }, { ...search, returnDate: day(5) }, { ...search, adults: 0 },
    { ...search, adults: 10 }, { ...search, adults: 1, children: [0, 1] }, { ...search, cabin: 'deluxe' },
    { ...search, adults: 5, children: [3, 4, 5, 6, 7] }, { ...search, nonstop: 'yes' },
  ];
  for (const b of bad) assert.throws(() => checkFlightSearch(b, TODAY), /must|at most|each infant/, JSON.stringify(b));
  assert.equal(checkFlightSearch({ ...search, from: 'dac' }, TODAY).from, 'DAC');
});

test('re-pricing returns the provider\'s current price; a gone fare says so', async () => {
  const e = on();
  const duffel = fakeDuffel({ offers: [offer('off_0000CHEAP1', '320.00')], priceNow: '335.00' });
  const t = await register(e);
  const res = await ask(e, duffel, '/v1/travel/flights/offer', { offerId: 'off_0000CHEAP1' }, t);
  assert.equal(res.status, 200);
  assert.equal((await res.json()).offer.total.amount, '335.00');
  const gone = await ask(e, duffel, '/v1/travel/flights/offer', { offerId: 'off_0000GONE01' }, t);
  assert.equal(gone.status, 409);
  assert.equal((await gone.json()).error, 'offer-gone');
  assert.equal((await ask(e, duffel, '/v1/travel/flights/offer', { offerId: 'nope' }, t)).status, 400);
});

test('booking: re-priced, placed only at the agreed price, paid from the TEST balance, reference returned',
  async () => {
    const e = on();
    const duffel = fakeDuffel({ offers: [offer('off_0000CHEAP1', '320.00')] });
    const t = await register(e);
    const res = await ask(e, duffel, '/v1/travel/flights/book', { offerId: 'off_0000CHEAP1', amount: '320.00',
      currency: 'USD', passengers: [traveler] }, t);
    assert.equal(res.status, 200);
    const done = await res.json();
    assert.equal(done.bookingReference, 'RZPNX8');
    assert.deepEqual(done.total, { amount: '320.00', currency: 'USD' });
    assert.equal(done.test, true);
    const order = duffel.calls.find((c) => c.path === '/air/orders');
    assert.deepEqual(order.body.data.payments, [{ type: 'balance', amount: '320.00', currency: 'USD' }]);
    assert.equal(order.body.data.type, 'instant');
    assert.deepEqual(order.body.data.passengers[0], { id: 'pas_0000AAAAAAAA', title: 'ms', given_name: 'Nusrat',
      family_name: 'Jahan', born_on: '1991-03-14', gender: 'f', email: 'nusrat@example.com',
      phone_number: '+8801711000000' });
  });

test('booking never pays from a live balance, never at a changed price, never with missing passengers', async () => {
  const live = on({ DUFFEL_ACCESS_TOKEN: LIVE_TOKEN });
  const d1 = fakeDuffel({ offers: [offer('off_0000CHEAP1', '320.00')] });
  const t1 = await register(live);
  const body = { offerId: 'off_0000CHEAP1', amount: '320.00', currency: 'USD', passengers: [traveler] };
  const r1 = await ask(live, d1, '/v1/travel/flights/book', body, t1);
  assert.equal(r1.status, 503);
  assert.equal((await r1.json()).error, 'booking-off');
  assert.equal(d1.calls.length, 0);
  // Searching with a live token still works (prices only).
  assert.equal((await ask(live, d1, '/v1/travel/flights/search', search, t1)).status, 200);

  const e = on();
  const t = await register(e);
  const moved = fakeDuffel({ offers: [offer('off_0000CHEAP1', '320.00')], priceNow: '341.00' });
  const r2 = await ask(e, moved, '/v1/travel/flights/book', body, t);
  assert.equal(r2.status, 409);
  assert.equal((await r2.json()).error, 'price-changed');
  assert.ok(!moved.calls.some((c) => c.path === '/air/orders'), 'no order at a changed price');

  const docs = fakeDuffel({ offers: [offer('off_0000CHEAP1', '320.00', { docs: true })] });
  const r3 = await ask(e, docs, '/v1/travel/flights/book', body, t);
  assert.equal((await r3.json()).error, 'documents-required');

  const refused = fakeDuffel({ offers: [offer('off_0000CHEAP1', '320.00')], orderError: 'offer_no_longer_available' });
  const r4 = await ask(e, refused, '/v1/travel/flights/book', body, t);
  assert.equal(r4.status, 409);
  assert.equal((await r4.json()).error, 'offer-gone');

  const wrong = fakeDuffel({ offers: [offer('off_0000CHEAP1', '320.00')] });
  const r5 = await ask(e, wrong, '/v1/travel/flights/book', { ...body, passengers: [{ ...traveler,
    id: 'pas_0000BBBBBBBB' }] }, t);
  assert.equal(r5.status, 400);
  assert.ok(!wrong.calls.some((c) => c.path === '/air/orders'));
});

test('one order per offer: a retry, a second tap or a second phone cannot buy it twice', async () => {
  const e = on();
  const duffel = fakeDuffel({ offers: [offer('off_0000CHEAP1', '320.00')] });
  const body = { offerId: 'off_0000CHEAP1', amount: '320.00', currency: 'USD', passengers: [traveler] };
  const t = await register(e);
  const [a, b] = await Promise.all([ask(e, duffel, '/v1/travel/flights/book', body, t),
    ask(e, duffel, '/v1/travel/flights/book', body, t)]);
  assert.deepEqual([a.status, b.status].sort(), [200, 409]);
  const second = a.status === 409 ? a : b;
  assert.equal((await second.json()).error, 'booking-pending');
  const t2 = await register(e);
  const again = await ask(e, duffel, '/v1/travel/flights/book', body, t2);
  assert.equal(again.status, 409, 'another phone');
  assert.equal(duffel.calls.filter((c) => c.path === '/air/orders').length, 1);

  // The provider did not answer while ordering: the order may exist, so the offer stays taken.
  const lost = fakeDuffel({ offers: [offer('off_0000LOST01', '320.00')] });
  const orig = lost.fetch;
  lost.fetch = async (url, init) => {
    if (new URL(String(url)).pathname === '/air/orders') throw new Error('connection reset');
    return orig(url, init);
  };
  const lostBody = { ...body, offerId: 'off_0000LOST01' };
  const r1 = await ask(e, lost, '/v1/travel/flights/book', lostBody, t);
  assert.equal((await r1.json()).error, 'travel-unavailable');
  const r2 = await ask(e, duffel, '/v1/travel/flights/book', lostBody, t);
  assert.equal((await r2.json()).error, 'booking-pending');

  // A clear refusal gives the offer back: a retry with the right details can book it.
  const refused = fakeDuffel({ offers: [offer('off_0000REFU01', '320.00')], orderError: 'invalid_passenger' });
  const refBody = { ...body, offerId: 'off_0000REFU01' };
  assert.equal((await (await ask(e, refused, '/v1/travel/flights/book', refBody, t)).json()).error, 'travel-refused');
  const fine = fakeDuffel({ offers: [offer('off_0000REFU01', '320.00')] });
  assert.equal((await ask(e, fine, '/v1/travel/flights/book', refBody, t)).status, 200);
});

test('cancel (AGT-05): the airline\'s terms first, then cancelled on the traveler\'s confirm, by the phone that booked only', async () => {
  const e = on();
  const duffel = fakeDuffel({ offers: [offer('off_0000CHEAP1', '320.00')] });
  const t = await register(e);
  const booked = await (await ask(e, duffel, '/v1/travel/flights/book',
    { offerId: 'off_0000CHEAP1', amount: '320.00', currency: 'USD', passengers: [traveler] }, t)).json();
  assert.equal(booked.orderId, 'ord_0000TEST');
  assert.match(booked.cancelToken, /^[A-Za-z0-9_-]{43}$/);
  const order = { orderId: booked.orderId, token: booked.cancelToken };

  // Terms: nothing is cancelled by asking.
  const q = await ask(e, duffel, '/v1/travel/flights/cancel', order, t);
  assert.equal(q.status, 200);
  const terms = await q.json();
  assert.deepEqual(terms, { cancellationId: 'ore_0000CANCEL', refund: { amount: '120.00', currency: 'GBP' },
    refundTo: 'balance', credits: 0, expiresAt: '2027-01-03T10:00:00Z', confirmedAt: null, test: true });
  assert.equal(duffel.calls.filter((c) => c.path.endsWith('/actions/confirm')).length, 0);

  // Another phone, or a made-up token, cannot cancel it.
  const t2 = await register(e);
  const other = await ask(e, duffel, '/v1/travel/flights/cancel', order, t2);
  assert.equal(other.status, 403);
  assert.equal((await other.json()).error, 'not-your-booking');
  const forged = await ask(e, duffel, '/v1/travel/flights/cancel/confirm',
    { ...order, token: 'A'.repeat(43), cancellationId: 'ore_0000CANCEL' }, t);
  assert.equal((await forged.json()).error, 'not-your-booking');
  assert.equal(duffel.calls.filter((c) => c.path.endsWith('/actions/confirm')).length, 0);

  // Confirmed: the refund is the airline's figure.
  const done = await (await ask(e, duffel, '/v1/travel/flights/cancel/confirm',
    { ...order, cancellationId: terms.cancellationId }, t)).json();
  assert.equal(done.confirmedAt, '2027-01-02T12:00:00Z');
  assert.deepEqual(done.refund, { amount: '120.00', currency: 'GBP' });

  // Refused by the airline, expired terms, bad input, booking switched off.
  const no = fakeDuffel({ cancelError: 'order_not_cancellable' });
  assert.equal((await (await ask(e, no, '/v1/travel/flights/cancel', order, t)).json()).error, 'cancel-refused');
  const stale = await ask(e, duffel, '/v1/travel/flights/cancel/confirm',
    { ...order, cancellationId: 'ore_0000OLDONE' }, t);
  assert.equal((await stale.json()).error, 'cancel-expired');
  assert.equal((await ask(e, duffel, '/v1/travel/flights/cancel', { orderId: 'x', token: 'y' }, t)).status, 400);
  const off = on({ DUFFEL_ACCESS_TOKEN: 'duffel_live_x' });
  assert.equal((await (await ask(off, duffel, '/v1/travel/flights/cancel', order, await register(off))).json()).error,
    'booking-off');

  // A non-refundable fare says so: no refund figure, never a made-up one.
  const none = fakeDuffel({ refund: null });
  const nr = await (await ask(e, none, '/v1/travel/flights/cancel', order, t)).json();
  assert.equal(nr.refund, null);
});

test('passenger details are checked as the airline needs them', () => {
  const b = { offerId: 'off_0000CHEAP1', amount: '320.00', currency: 'USD' };
  for (const p of [{ ...traveler, title: 'sir' }, { ...traveler, givenName: '' }, { ...traveler, familyName: 'J4han' },
    { ...traveler, bornOn: day(1) }, { ...traveler, gender: 'x' }, { ...traveler, email: 'no-at' },
    { ...traveler, phone: '01711000000' }]) {
    assert.throws(() => checkBooking({ ...b, passengers: [p] }, TODAY), /must|is not/, JSON.stringify(p));
  }
  assert.throws(() => checkBooking({ ...b, passengers: [traveler, traveler] }, TODAY), /one of the offer/);
  assert.throws(() => checkBooking({ ...b, amount: '320,00', passengers: [traveler] }, TODAY), /decimal/);
  // Names in every script are names.
  const ok = checkBooking({ ...b, passengers: [{ ...traveler, givenName: 'Анна-Мария', familyName: "O'Neil" }] }, TODAY);
  assert.equal(ok.passengers[0].given_name, 'Анна-Мария');
});

test('an offer the provider sends half-empty is dropped, not shown with made-up parts', () => {
  assert.equal(normalizeOffer({ id: 'off_1', total_amount: '10.00' }), null);
  assert.equal(normalizeOffer({ ...offer('off_0000CHEAP1', '320.00'), slices: [] }), null);
  assert.equal(normalizeOffer({ ...offer('off_0000CHEAP1', 'free') }), null);
  assert.ok(isTestToken(TEST_TOKEN) && !isTestToken(LIVE_TOKEN) && !isTestToken(undefined));
});

test('the shipped configuration: flights on for test mode only, the token never in the file', async () => {
  const { readFileSync } = await import('node:fs');
  const toml = readFileSync(new URL('../wrangler.toml', import.meta.url), 'utf8');
  // On since 1-Jan-2027 for Duffel's test account; booking still needs a test token (tested above and in
  // 'booking never pays from a live balance').
  assert.match(toml, /^TRAVEL_ENABLED = "true"$/m);
  assert.ok(!/DUFFEL_ACCESS_TOKEN\s*=/.test(toml), 'the token is a secret, never in the file');
});
