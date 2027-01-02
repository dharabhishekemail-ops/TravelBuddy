import assert from 'node:assert/strict';
import { test } from 'node:test';

import { handle } from '../src/index.js';
import { checkStayBooking, checkStaySearch, normalizeRate } from '../src/travel.js';
import { NOW, env, req } from './helpers.js';

const TEST_TOKEN = 'duffel_test_not-a-real-token';
const LIVE_TOKEN = 'duffel_live_not-a-real-token';
const TODAY = new Date(NOW).toISOString().slice(0, 10);
const day = (n) => new Date(NOW + n * 86400000).toISOString().slice(0, 10);

const on = (over = {}) => env({
  TRAVEL_ENABLED: 'true', STAYS_ENABLED: 'true', DUFFEL_ACCESS_TOKEN: TEST_TOKEN, TRAVEL_SEARCH_DAILY: '9',
  TRAVEL_SEARCH_INSTALL_DAILY: '9', TRAVEL_BOOK_INSTALL_DAILY: '2', ...over,
});

// In the shape of Duffel's documented Stays answers (v2, read 1-Jan-2027).
const hotel = (id, name, rooms = []) => ({
  id, name, type: 'hotel', rating: 4, review_score: 8.8, review_count: 312,
  photos: [{ url: 'https://example.invalid/photo.jpg' }],
  location: { address: { line_one: '12 Tverskaya St', city_name: 'Moscow', postal_code: '125009',
    country_code: 'RU' }, geographic_coordinates: { latitude: 55.76, longitude: 37.61 } },
  check_in_information: { check_in_after_time: '14:00', check_out_before_time: '12:00' },
  rooms,
});
const rate = (id, amount, { pay = 'pay_now', methods = [['balance']], refund = true } = {}) => ({
  id, name: 'Flexible', total_amount: amount, total_currency: 'USD', tax_amount: '20.00', tax_currency: 'USD',
  fee_amount: '0.00', fee_currency: 'USD', due_at_accommodation_amount: '5.00',
  due_at_accommodation_currency: 'USD', board_type: 'breakfast', payment_type: pay,
  available_payment_methods: methods, expires_at: '2027-01-01T00:30:00Z',
  cancellation_timeline: refund ? [{ refund_amount: amount, currency: 'USD', before: `${day(8)}T23:59:00Z` }] : [],
  conditions: [{ title: 'City tax', description: 'Paid at the hotel.' }],
});
const result = (id, amount, acc) => ({
  id, rooms: 1, check_in_date: day(10), check_out_date: day(13), expires_at: '2027-01-01T00:30:00Z',
  cheapest_rate_total_amount: amount, cheapest_rate_currency: 'USD',
  cheapest_rate_due_at_accommodation_amount: '5.00', cheapest_rate_due_at_accommodation_currency: 'USD',
  accommodation: acc,
});
const quote = (id, amount) => ({
  id, rooms: 1, check_in_date: day(10), check_out_date: day(13), total_amount: amount, total_currency: 'USD',
  tax_amount: '20.00', tax_currency: 'USD', due_at_accommodation_amount: '5.00',
  due_at_accommodation_currency: 'USD', accommodation: hotel('acc_0000HOTEL1', 'Hotel Tverskaya'),
});

function fakeDuffel({ priceNow, quoteError, bookingAnswer } = {}) {
  const calls = [];
  const rooms = [
    { name: 'Double room', beds: [{ type: 'double', count: 1 }],
      rates: [rate('rat_0000FLEX01', '360.00'), rate('rat_0000HOTEL9', '300.00', { pay: 'pay_at_accommodation',
        methods: [] })] },
    { name: 'Twin room', beds: [{ type: 'single', count: 2 }], rates: [rate('rat_0000TWIN01', '340.00',
      { refund: false })] },
  ];
  return {
    calls,
    async fetch(url, init = {}) {
      const u = new URL(String(url));
      const body = init.body ? JSON.parse(init.body) : null;
      calls.push({ path: u.pathname, method: init.method, body });
      if (u.pathname === '/stays/search') {
        return Response.json({ data: { results: [
          result('srr_0000DEAR01', '520.00', hotel('acc_0000HOTEL2', 'Grand Moskva')),
          result('srr_0000CHEAP1', '300.00', hotel('acc_0000HOTEL1', 'Hotel Tverskaya')),
          { id: 'srr_0000BROKEN', accommodation: {} },
        ] } });
      }
      if (/^\/stays\/search_results\/srr_\w+\/actions\/fetch_all_rates$/.test(u.pathname)) {
        return Response.json({ data: result('srr_0000CHEAP1', '300.00', hotel('acc_0000HOTEL1', 'Hotel Tverskaya',
          rooms)) });
      }
      if (u.pathname === '/stays/quotes') {
        if (quoteError) return Response.json({ errors: [{ code: quoteError }] }, { status: 422 });
        return Response.json({ data: quote('quo_0000QUOTE1', '360.00') }, { status: 201 });
      }
      if (u.pathname === '/stays/quotes/quo_0000QUOTE1') {
        return Response.json({ data: quote('quo_0000QUOTE1', priceNow ?? '360.00') });
      }
      if (u.pathname === '/stays/bookings') {
        if (bookingAnswer) return bookingAnswer();
        return Response.json({ data: { id: 'bok_0000BOOKED', reference: 'AFE33SE2', status: 'confirmed',
          confirmed_at: '2027-01-01T00:10:00Z' } }, { status: 201 });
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

const search = { lat: 55.75, lng: 37.62, radius: 5, checkIn: day(10), checkOut: day(13), adults: 2,
  childAges: [7] };
const booking = { quoteId: 'quo_0000QUOTE1', amount: '360.00', currency: 'USD',
  guests: [{ givenName: 'Nusrat', familyName: 'Jahan' }], email: 'nusrat@example.com', phone: '+880 1711 000000',
  requests: 'A quiet room, please' };

test('hotels are off until their own switch is on, and flights alone do not open them', async () => {
  for (const e of [env(), on({ STAYS_ENABLED: 'false' }), on({ TRAVEL_ENABLED: 'false' }),
    on({ DUFFEL_ACCESS_TOKEN: undefined })]) {
    const duffel = fakeDuffel();
    const t = await register(e);
    for (const path of ['/v1/travel/stays/search', '/v1/travel/stays/rates', '/v1/travel/stays/quote',
      '/v1/travel/stays/book']) {
      const res = await ask(e, duffel, path, search, t);
      assert.equal(res.status, 503, path);
      assert.ok(['travel-off', 'stays-off'].includes((await res.json()).error));
    }
    assert.equal(duffel.calls.length, 0, 'the provider is never called');
  }
  const config = await (await handle(req('GET', '/v1/config'), on(), {})).json();
  assert.equal(config.travel.stays, true);
});

test('a family of three finds hotels near a point, cheapest first, with ages sent', async () => {
  const e = on();
  const duffel = fakeDuffel();
  const t = await register(e);
  const res = await ask(e, duffel, '/v1/travel/stays/search', search, t);
  assert.equal(res.status, 200);
  const body = await res.json();
  assert.deepEqual(body.stays.map((s) => s.id), ['srr_0000CHEAP1', 'srr_0000DEAR01']);
  assert.equal(body.test, true);
  const first = body.stays[0];
  assert.equal(first.name, 'Hotel Tverskaya');
  assert.equal(first.stars, 4);
  assert.equal(first.address, '12 Tverskaya St, Moscow, 125009');
  assert.deepEqual(first.cheapest, { amount: '300.00', currency: 'USD' });
  assert.equal('photos' in first, false, 'no photos until Duffel\'s terms for showing them are checked');
  const sent = duffel.calls[0].body.data;
  assert.deepEqual(sent.guests, [{ type: 'adult' }, { type: 'adult' }, { type: 'child', age: 7 }]);
  assert.deepEqual(sent.location, { radius: 5, geographic_coordinates: { latitude: 55.75, longitude: 37.62 } });
  assert.equal(sent.rooms, 1);
});

test('rooms and rates: cheapest first, and only pay-now balance rates are bookable in the app', async () => {
  const e = on();
  const duffel = fakeDuffel();
  const t = await register(e);
  const res = await ask(e, duffel, '/v1/travel/stays/rates', { resultId: 'srr_0000CHEAP1' }, t);
  assert.equal(res.status, 200);
  const { stay, rooms } = await res.json();
  assert.equal(stay.name, 'Hotel Tverskaya');
  assert.deepEqual(rooms.map((r) => r.name), ['Double room', 'Twin room']);
  const [hotelPay, flex] = rooms[0].rates;
  assert.equal(hotelPay.bookable, false);
  assert.equal(flex.bookable, true);
  assert.equal(flex.board, 'breakfast');
  assert.deepEqual(flex.cancellation, [{ refund: { amount: '360.00', currency: 'USD' }, before: `${day(8)}T23:59:00Z` }]);
  assert.deepEqual(rooms[1].rates[0].cancellation, [], 'non-refundable');
});

test('a rate that is gone says so; a quote carries the full price', async () => {
  const e = on();
  const t = await register(e);
  const gone = await ask(e, fakeDuffel({ quoteError: 'rate_unavailable' }), '/v1/travel/stays/quote',
    { rateId: 'rat_0000FLEX01' }, t);
  assert.equal(gone.status, 409);
  assert.equal((await gone.json()).error, 'offer-gone');
  const res = await ask(e, fakeDuffel(), '/v1/travel/stays/quote', { rateId: 'rat_0000FLEX01' }, t);
  const { quote: q } = await res.json();
  assert.deepEqual(q.total, { amount: '360.00', currency: 'USD' });
  assert.deepEqual(q.dueAtProperty, { amount: '5.00', currency: 'USD' });
  assert.equal(q.hotel.name, 'Hotel Tverskaya');
});

test('booking: at the quoted price only, from the test balance, with the reference back', async () => {
  const e = on();
  const duffel = fakeDuffel();
  const t = await register(e);
  const res = await ask(e, duffel, '/v1/travel/stays/book', booking, t);
  assert.equal(res.status, 200);
  const body = await res.json();
  assert.equal(body.bookingReference, 'AFE33SE2');
  assert.equal(body.status, 'confirmed');
  const sent = duffel.calls.find((c) => c.path === '/stays/bookings').body.data;
  assert.deepEqual(sent, { quote_id: 'quo_0000QUOTE1', guests: [{ given_name: 'Nusrat', family_name: 'Jahan' }],
    email: 'nusrat@example.com', phone_number: '+8801711000000',
    accommodation_special_requests: 'A quiet room, please' });
  assert.equal('payment' in sent, false);

  // The same quote again: already booked, never a second time.
  const again = await ask(e, fakeDuffel(), '/v1/travel/stays/book', booking, t);
  assert.equal((await again.json()).error, 'booking-pending');

  const changed = fakeDuffel({ priceNow: '390.00' });
  const e2 = on();
  const moved = await ask(e2, changed, '/v1/travel/stays/book', booking, await register(e2));
  assert.equal(moved.status, 409);
  assert.equal((await moved.json()).error, 'price-changed');
  assert.equal(changed.calls.some((c) => c.path === '/stays/bookings'), false, 'nothing booked');
});

test('a booking Duffel has not confirmed yet is never shown as booked, nor made twice', async () => {
  const e = on({ TRAVEL_BOOK_INSTALL_DAILY: '5' });
  const t = await register(e);
  const pending = fakeDuffel({ bookingAnswer: () => Response.json({ data: { message: 'being confirmed' } },
    { status: 202 }) });
  const res = await ask(e, pending, '/v1/travel/stays/book', booking, t);
  assert.equal((await res.json()).bookingReference, '');
  const twice = fakeDuffel({ bookingAnswer: () => Response.json({ errors: [{ code: 'booking_already_attempted' }] },
    { status: 422 }) });
  const again = await ask(e, twice, '/v1/travel/stays/book', booking, t);
  assert.equal(again.status, 409);
  assert.equal((await again.json()).error, 'booking-pending');
});

test('hotel bookings need a test token; a live token never books', async () => {
  const e = on({ DUFFEL_ACCESS_TOKEN: LIVE_TOKEN });
  const duffel = fakeDuffel();
  const t = await register(e);
  const res = await ask(e, duffel, '/v1/travel/stays/book', booking, t);
  assert.equal(res.status, 503);
  assert.equal((await res.json()).error, 'booking-off');
  assert.equal(duffel.calls.length, 0);
});

test('every request is checked before it leaves', () => {
  const ok = checkStaySearch(search, TODAY);
  assert.equal(ok.rooms, 1);
  for (const broken of [
    { ...search, lat: 91 }, { ...search, lng: 'x' }, { ...search, radius: 80 }, { ...search, checkIn: day(-1) },
    { ...search, checkOut: search.checkIn }, { ...search, checkOut: day(45) }, { ...search, checkIn: day(400),
      checkOut: day(401) }, { ...search, adults: 0 }, { ...search, rooms: 3, adults: 2 },
    { ...search, childAges: [18] }, { ...search, childAges: [1, 2, 3, 4, 5, 6, 7] },
  ]) {
    assert.throws(() => checkStaySearch(broken, TODAY), /./, JSON.stringify(broken));
  }
  assert.equal(checkStayBooking(booking).phone, '+8801711000000');
  for (const broken of [
    { ...booking, quoteId: 'off_1' }, { ...booking, amount: '3,60' }, { ...booking, guests: [] },
    { ...booking, guests: [{ givenName: '', familyName: 'J' }] }, { ...booking, email: 'no' },
    { ...booking, phone: '01711' }, { ...booking, requests: 'x'.repeat(501) },
  ]) {
    assert.throws(() => checkStayBooking(broken), /./, JSON.stringify(broken));
  }
  assert.equal(normalizeRate({ id: 'rat_x' }), null);
});

test('the shipped configuration keeps hotels off', async () => {
  const { readFileSync } = await import('node:fs');
  const toml = readFileSync(new URL('../wrangler.toml', import.meta.url), 'utf8');
  assert.match(toml, /^STAYS_ENABLED = "false"$/m);
});
