// Lina books (WP-39, phase 1b/3): flights searched, re-priced and booked through one "travel supply" interface,
// so a provider is a server change and never an app release.  The first adapter is Duffel's API (v2, read
// 31-Dec-2026 at duffel.com/docs/api/v2: offer requests, offers, orders, places suggestions).
//
// Off unless TRAVEL_ENABLED is exactly "true" and DUFFEL_ACCESS_TOKEN is set (a Worker secret, never in an
// answer).  Booking is refused unless the token is a Duffel TEST token: an order is paid from the account's
// balance, and with a live token that balance is real money - Abhishek's, which the pay-as-used rule forbids.
// Live booking waits for the traveler's own card payment (Duffel Payments) and Abhishek's go-ahead.
//
// Every price shown to a traveler comes from the provider's answer, as a decimal string in the provider's
// currency; nothing here invents, rounds or converts one.

export const DUFFEL_API = 'https://api.duffel.com';
const DUFFEL_VERSION = 'v2';
export const MAX_OFFERS = 30;
const SUPPLIER_TIMEOUT_MS = 15000;
const CABINS = ['economy', 'premium_economy', 'business', 'first'];
const TITLES = ['mr', 'ms', 'mrs', 'miss', 'dr'];
const IATA = /^[A-Z]{3}$/;
const DAY = /^\d{4}-\d{2}-\d{2}$/;
const OFFER_ID = /^off_[A-Za-z0-9]{6,60}$/;
const PASSENGER_ID = /^pas_[A-Za-z0-9]{6,60}$/;
const ORDER_ID = /^ord_[A-Za-z0-9]{6,60}$/;
const CANCELLATION_ID = /^ore_[A-Za-z0-9]{6,60}$/;
const TOKEN = /^[A-Za-z0-9_-]{43}$/;
const AMOUNT = /^\d{1,9}(\.\d{1,4})?$/;
const CURRENCY = /^[A-Z]{3}$/;
const PHONE = /^\+[1-9]\d{6,14}$/;
const EMAIL = /^[^\s@]{1,64}@[^\s@]{1,190}\.[^\s@]{2,24}$/;

export class TravelError extends Error {
  constructor(status, code, message) {
    super(message);
    this.status = status;
    this.code = code;
  }
}

const bad = (message) => new TravelError(400, 'bad-travel', message);

/** True for a Duffel test token: only then may an order be paid from the (test) balance. */
export const isTestToken = (token) => typeof token === 'string' && token.startsWith('duffel_test_');

function isDay(v) {
  if (typeof v !== 'string' || !DAY.test(v)) return false;
  const d = new Date(`${v}T00:00:00Z`);
  return !Number.isNaN(d.getTime()) && d.toISOString().slice(0, 10) === v;
}

/** Checks a place search: { query } - at least two letters. */
export function checkPlaces(body) {
  const q = typeof body.query === 'string' ? body.query.trim() : '';
  if (q.length < 2 || q.length > 60) throw bad('query must be 2-60 characters.');
  return { query: q };
}

/**
 * Checks a flight search: { from, to, date, returnDate?, adults, children?, cabin?, nonstop? }.
 * [today] is the earliest departure date allowed (UTC, yyyy-mm-dd): a past date would only waste a search.
 */
export function checkFlightSearch(body, today) {
  const from = typeof body.from === 'string' ? body.from.trim().toUpperCase() : '';
  const to = typeof body.to === 'string' ? body.to.trim().toUpperCase() : '';
  if (!IATA.test(from) || !IATA.test(to)) throw bad('from and to must be three-letter airport or city codes.');
  if (from === to) throw bad('from and to must differ.');
  if (!isDay(body.date) || body.date < today) throw bad('date must be today or later (yyyy-mm-dd).');
  if (body.returnDate !== undefined && body.returnDate !== null &&
      (!isDay(body.returnDate) || body.returnDate < body.date)) {
    throw bad('returnDate must be on or after date.');
  }
  const adults = body.adults ?? 1;
  const children = Array.isArray(body.children) ? body.children : [];
  if (!Number.isInteger(adults) || adults < 1 || adults > 9) throw bad('adults must be 1-9.');
  if (children.length > 8 || !children.every((a) => Number.isInteger(a) && a >= 0 && a <= 17)) {
    throw bad('children must be a list of ages 0-17.');
  }
  if (adults + children.length > 9) throw bad('at most 9 travelers in one search.');
  if (children.filter((a) => a < 2).length > adults) throw bad('each infant needs an adult.');
  const cabin = body.cabin ?? 'economy';
  if (!CABINS.includes(cabin)) throw bad(`cabin must be one of ${CABINS.join(', ')}.`);
  if (body.nonstop !== undefined && typeof body.nonstop !== 'boolean') throw bad('nonstop must be true or false.');
  return {
    from, to, date: body.date, returnDate: body.returnDate ?? null, adults, children, cabin,
    nonstop: body.nonstop === true,
  };
}

/** Checks a re-price: { offerId }. */
export function checkOffer(body) {
  if (typeof body.offerId !== 'string' || !OFFER_ID.test(body.offerId)) throw bad('offerId is not an offer.');
  return { offerId: body.offerId };
}

const nameOk = (v) => typeof v === 'string' && v.trim().length >= 1 && v.trim().length <= 60 &&
  /^[\p{L}\p{M}' .-]+$/u.test(v.trim());

/**
 * Checks a booking: { offerId, amount, currency, passengers: [{ id, title, givenName, familyName, bornOn, gender,
 * email, phone }] }.  The amount and currency are the price the traveler saw and agreed to: the order is placed
 * only at exactly that price.
 */
export function checkBooking(body, today) {
  const { offerId } = checkOffer(body);
  if (typeof body.amount !== 'string' || !AMOUNT.test(body.amount)) throw bad('amount must be a decimal string.');
  if (typeof body.currency !== 'string' || !CURRENCY.test(body.currency)) throw bad('currency must be ISO 4217.');
  const list = body.passengers;
  if (!Array.isArray(list) || list.length < 1 || list.length > 9) throw bad('passengers must be 1-9 people.');
  const seen = new Set();
  const passengers = list.map((p, i) => {
    const where = `passengers[${i}]`;
    if (!p || typeof p !== 'object') throw bad(`${where} must be an object.`);
    if (typeof p.id !== 'string' || !PASSENGER_ID.test(p.id) || seen.has(p.id)) {
      throw bad(`${where}.id must be one of the offer's passengers.`);
    }
    seen.add(p.id);
    if (!TITLES.includes(p.title)) throw bad(`${where}.title must be one of ${TITLES.join(', ')}.`);
    if (!nameOk(p.givenName) || !nameOk(p.familyName)) throw bad(`${where} names must be letters, as on the passport.`);
    if (!isDay(p.bornOn) || p.bornOn >= today) throw bad(`${where}.bornOn must be a past date.`);
    if (p.gender !== 'm' && p.gender !== 'f') throw bad(`${where}.gender must be "m" or "f" (the airline's field).`);
    if (typeof p.email !== 'string' || !EMAIL.test(p.email.trim())) throw bad(`${where}.email is not an address.`);
    if (typeof p.phone !== 'string' || !PHONE.test(p.phone.replace(/[\s()-]/g, ''))) {
      throw bad(`${where}.phone must be in international form (+ and country code).`);
    }
    return {
      id: p.id, title: p.title, given_name: p.givenName.trim(), family_name: p.familyName.trim(), born_on: p.bornOn,
      gender: p.gender, email: p.email.trim(), phone_number: p.phone.replace(/[\s()-]/g, ''),
    };
  });
  return { offerId, amount: body.amount, currency: body.currency, passengers };
}

/**
 * Checks a cancellation (AGT-05): { orderId, token } to ask the airline's terms, plus { cancellationId } to
 * confirm them.  The token is the order's cancel token, checked against the install by the caller.
 */
export function checkCancel(body, confirm) {
  if (typeof body.orderId !== 'string' || !ORDER_ID.test(body.orderId)) throw bad('orderId is not an order.');
  if (typeof body.token !== 'string' || !TOKEN.test(body.token)) throw bad('token is not a cancel token.');
  if (!confirm) return { orderId: body.orderId, token: body.token };
  if (typeof body.cancellationId !== 'string' || !CANCELLATION_ID.test(body.cancellationId)) {
    throw bad('cancellationId is not a cancellation.');
  }
  return { orderId: body.orderId, token: body.token, cancellationId: body.cancellationId };
}

/** The provider's answers, in a cancellation's terms: refused by the airline, or the terms ran out. */
async function cancelCall(call) {
  try {
    return await call();
  } catch (e) {
    if (!(e instanceof TravelError)) throw e;
    if (e.code === 'travel-refused') {
      throw new TravelError(422, 'cancel-refused', 'The airline cannot cancel this booking here. Contact the airline.');
    }
    if (e.code === 'offer-gone') {
      throw new TravelError(409, 'cancel-expired', 'Those terms are no longer available. Ask again for current terms.');
    }
    throw e;
  }
}

/** Duffel's pending or confirmed cancellation, as the app reads it; the refund is the airline's, never ours. */
export function normalizeCancellation(c, orderId) {
  if (!c || typeof c !== 'object' || !CANCELLATION_ID.test(str(c.id) ?? '')) return null;
  if (str(c.order_id) !== orderId) return null;
  const amount = str(c.refund_amount);
  const currency = str(c.refund_currency);
  return {
    cancellationId: c.id,
    refund: amount !== null && AMOUNT.test(amount) && currency !== null && CURRENCY.test(currency)
      ? { amount, currency } : null,
    refundTo: str(c.refund_to),
    credits: Array.isArray(c.airline_credits) ? c.airline_credits.length : 0,
    expiresAt: str(c.expires_at),
    confirmedAt: str(c.confirmed_at),
  };
}

// ---- Duffel ---------------------------------------------------------------------------------------------------

async function duffel(token, f, method, path, body) {
  let res;
  try {
    res = await f(`${DUFFEL_API}${path}`, {
      method,
      headers: {
        accept: 'application/json',
        'accept-encoding': 'gzip',
        'content-type': 'application/json',
        'duffel-version': DUFFEL_VERSION,
        authorization: `Bearer ${token}`,
      },
      body: body === undefined ? undefined : JSON.stringify({ data: body }),
    });
  } catch {
    throw new TravelError(502, 'travel-unavailable', 'The flight provider could not be reached.');
  }
  let json = null;
  try {
    json = await res.json();
  } catch {
    json = null;
  }
  if (res.ok && json && typeof json === 'object' && json.data) return json.data;
  // The provider's own error codes say what the traveler can do; its messages are not passed on (they may
  // carry details meant for us).
  const codes = Array.isArray(json?.errors) ? json.errors.map((e) => e?.code).filter(Boolean) : [];
  if (codes.some((c) => ['offer_no_longer_available', 'offer_expired', 'rate_unavailable',
    'result_no_longer_available'].includes(c))) {
    throw new TravelError(409, 'offer-gone', 'That price is no longer available. Search again for current prices.');
  }
  // A stay booking already made or still being made for this quote: never book it twice.
  if (codes.some((c) => ['booking_already_attempted', 'booking_already_confirmed',
    'booking_exists_for_specified_quote'].includes(c))) {
    throw new TravelError(409, 'booking-pending', 'This booking is already made or still being confirmed.');
  }
  if (codes.includes('price_changed')) {
    throw new TravelError(409, 'price-changed', 'The fare changed. Review the new price before booking.');
  }
  if (res.status === 429) throw new TravelError(503, 'travel-unavailable', 'The flight provider is busy. Try again.');
  if (res.status === 401 || res.status === 403) {
    throw new TravelError(503, 'not-configured', 'The server is not set up for flights yet.');
  }
  if (res.status === 404) throw new TravelError(409, 'offer-gone', 'That fare is no longer available.');
  if (res.status === 422 || res.status === 400) {
    throw new TravelError(422, 'travel-refused', 'The airline did not accept these details. Check them and try again.');
  }
  throw new TravelError(502, 'travel-unavailable', 'The flight provider is not answering. Try again in a moment.');
}

const str = (v) => (typeof v === 'string' && v.length > 0 ? v : null);
const num = (v) => (typeof v === 'number' && Number.isFinite(v) ? v : null);
const place = (p) => ({ code: str(p?.iata_code) ?? '', name: str(p?.name) ?? '', city: str(p?.city_name) ?? str(p?.city?.name) });

/** Duffel's offer, cut to what the traveler is shown and what booking needs. */
export function normalizeOffer(o) {
  const amount = str(o?.total_amount);
  const currency = str(o?.total_currency);
  if (!str(o?.id) || !amount || !AMOUNT.test(amount) || !currency) return null;
  const slices = (Array.isArray(o.slices) ? o.slices : []).map((s) => {
    const segments = (Array.isArray(s.segments) ? s.segments : []).map((g) => ({
      carrier: str(g.marketing_carrier?.name) ?? str(g.operating_carrier?.name) ?? '',
      carrierCode: str(g.marketing_carrier?.iata_code) ?? '',
      flight: `${g.marketing_carrier?.iata_code ?? ''}${g.marketing_carrier_flight_number ?? ''}`,
      operatedBy: str(g.operating_carrier?.name),
      from: place(g.origin),
      to: place(g.destination),
      departAt: str(g.departing_at) ?? '',
      arriveAt: str(g.arriving_at) ?? '',
      duration: str(g.duration),
      checkedBags: (g.passengers?.[0]?.baggages ?? []).filter((b) => b.type === 'checked')
        .reduce((n, b) => n + (Number.isInteger(b.quantity) ? b.quantity : 0), 0),
      carryOnBags: (g.passengers?.[0]?.baggages ?? []).filter((b) => b.type === 'carry_on')
        .reduce((n, b) => n + (Number.isInteger(b.quantity) ? b.quantity : 0), 0),
    }));
    if (segments.length === 0) return null;
    return {
      from: place(s.origin),
      to: place(s.destination),
      departAt: segments[0].departAt,
      arriveAt: segments[segments.length - 1].arriveAt,
      duration: str(s.duration),
      stops: segments.length - 1,
      segments,
    };
  });
  if (slices.length === 0 || slices.includes(null)) return null;
  const allowed = (c) => (c == null ? null : c.allowed === true);
  const penalty = (c) => (c?.allowed === true && str(c.penalty_amount) && str(c.penalty_currency)
    ? { amount: c.penalty_amount, currency: c.penalty_currency } : null);
  return {
    id: o.id,
    total: { amount, currency },
    tax: str(o.tax_amount) && str(o.tax_currency) ? { amount: o.tax_amount, currency: o.tax_currency } : null,
    expiresAt: str(o.expires_at),
    owner: { name: str(o.owner?.name) ?? '', code: str(o.owner?.iata_code) ?? '',
      conditionsUrl: str(o.owner?.conditions_of_carriage_url) },
    slices,
    refundable: allowed(o.conditions?.refund_before_departure),
    refundPenalty: penalty(o.conditions?.refund_before_departure),
    changeable: allowed(o.conditions?.change_before_departure),
    changePenalty: penalty(o.conditions?.change_before_departure),
    documentsRequired: o.passenger_identity_documents_required === true,
    passengers: (Array.isArray(o.passengers) ? o.passengers : [])
      .filter((p) => str(p?.id))
      .map((p) => ({ id: p.id, type: str(p.type) ?? (Number.isInteger(p.age) ? 'child' : 'adult'),
        age: Number.isInteger(p.age) ? p.age : null })),
    instantPayment: o.payment_requirements?.requires_instant_payment !== false,
  };
}

/** The Duffel adapter of the travel supply interface. */
export function duffelSupply(token, f) {
  return {
    async places({ query }) {
      const q = new URLSearchParams({ query });
      const data = await duffel(token, f, 'GET', `/places/suggestions?${q}`);
      return (Array.isArray(data) ? data : [])
        .filter((p) => str(p?.iata_code) && (p.type === 'airport' || p.type === 'city'))
        .slice(0, 8)
        .map((p) => {
          // Where hotels are searched around: the place's own point, else its first airport's.
          const at = [p, ...(Array.isArray(p.airports) ? p.airports : [])]
            .find((x) => num(x?.latitude) !== null && num(x?.longitude) !== null);
          return { code: p.iata_code, name: str(p.name) ?? p.iata_code, type: p.type,
            city: str(p.city_name) ?? (p.type === 'city' ? str(p.name) : null), country: str(p.iata_country_code),
            lat: at ? num(at.latitude) : null, lng: at ? num(at.longitude) : null };
        });
    },

    async searchFlights(s) {
      const slices = [{ origin: s.from, destination: s.to, departure_date: s.date }];
      if (s.returnDate) slices.push({ origin: s.to, destination: s.from, departure_date: s.returnDate });
      const passengers = [
        ...Array.from({ length: s.adults }, () => ({ type: 'adult' })),
        ...s.children.map((age) => ({ age })),
      ];
      const req = { slices, passengers, cabin_class: s.cabin };
      if (s.nonstop) req.max_connections = 0;
      const data = await duffel(token, f, 'POST',
        `/air/offer_requests?return_offers=true&supplier_timeout=${SUPPLIER_TIMEOUT_MS}`, req);
      const offers = (Array.isArray(data.offers) ? data.offers : []).map(normalizeOffer).filter(Boolean);
      offers.sort((a, b) => Number(a.total.amount) - Number(b.total.amount));
      return { offers: offers.slice(0, MAX_OFFERS) };
    },

    async getOffer({ offerId }) {
      const data = await duffel(token, f, 'GET', `/air/offers/${offerId}?return_available_services=false`);
      const offer = normalizeOffer(data);
      if (!offer) throw new TravelError(502, 'travel-unavailable', 'The provider sent an offer we cannot read.');
      return offer;
    },

    async cancelQuote({ orderId }) {
      // A pending cancellation: the airline's refund for this order, to show before anything is cancelled.
      const data = await cancelCall(() => duffel(token, f, 'POST', '/air/order_cancellations', { order_id: orderId }));
      const c = normalizeCancellation(data, orderId);
      if (!c) throw new TravelError(502, 'travel-unavailable', 'The provider sent an answer we cannot read.');
      return c;
    },

    async cancelConfirm({ orderId, cancellationId }) {
      const data = await cancelCall(
        () => duffel(token, f, 'POST', `/air/order_cancellations/${cancellationId}/actions/confirm`));
      const c = normalizeCancellation(data, orderId);
      if (!c || !c.confirmedAt) {
        throw new TravelError(502, 'travel-unavailable', 'The provider did not confirm the cancellation.');
      }
      return c;
    },

    async book(b) {
      // Re-priced first: the order goes in only at the price the traveler agreed to.
      const offer = await this.getOffer({ offerId: b.offerId });
      if (offer.total.amount !== b.amount || offer.total.currency !== b.currency) {
        throw new TravelError(409, 'price-changed', 'The fare changed. Review the new price before booking.');
      }
      const ids = new Set(offer.passengers.map((p) => p.id));
      if (b.passengers.length !== ids.size || !b.passengers.every((p) => ids.has(p.id))) {
        throw bad('passengers must be exactly the offer\'s passengers.');
      }
      if (offer.documentsRequired) {
        throw new TravelError(422, 'documents-required',
          'This airline needs passport details at booking, which TravelBuddy does not collect yet.');
      }
      const data = await duffel(token, f, 'POST', '/air/orders', {
        type: 'instant',
        selected_offers: [b.offerId],
        payments: [{ type: 'balance', amount: b.amount, currency: b.currency }],
        passengers: b.passengers,
      });
      const amount = str(data.total_amount) ?? b.amount;
      const currency = str(data.total_currency) ?? b.currency;
      return {
        orderId: str(data.id) ?? '',
        bookingReference: str(data.booking_reference) ?? '',
        total: { amount, currency },
        offer,
      };
    },
  };
}

// ---- Stays (hotels) -------------------------------------------------------------------------------------------
// Duffel Stays, v2 (read 1-Jan-2027: /stays/search, /stays/search_results/{id}/actions/fetch_all_rates,
// /stays/quotes, /stays/bookings).  Duffel grants Stays access on request, separately from flights.  Only rates
// payable now from the Duffel balance are offered for booking in the app; hotel photos are not passed on until
// Duffel's terms for showing them have been checked.

export const MAX_STAYS = 30;
const RESULT_ID = /^srr_[A-Za-z0-9]{6,60}$/;
const RATE_ID = /^rat_[A-Za-z0-9]{6,80}$/;
const QUOTE_ID = /^quo_[A-Za-z0-9]{6,60}$/;

export function checkStaySearch(body, today) {
  const lat = body?.lat;
  const lng = body?.lng;
  if (typeof lat !== 'number' || lat < -90 || lat > 90) throw bad('lat must be a latitude.');
  if (typeof lng !== 'number' || lng < -180 || lng > 180) throw bad('lng must be a longitude.');
  const radius = body.radius ?? 5;
  if (typeof radius !== 'number' || radius < 1 || radius > 50) throw bad('radius must be 1 to 50 km.');
  if (!isDay(body.checkIn) || body.checkIn < today) throw bad('checkIn must be today or later.');
  if (!isDay(body.checkOut) || body.checkOut <= body.checkIn) throw bad('checkOut must be after checkIn.');
  const nights = (Date.parse(body.checkOut) - Date.parse(body.checkIn)) / 86400000;
  if (nights > 30) throw bad('a stay is at most 30 nights.');
  const lastDay = new Date(Date.parse(today) + 330 * 86400000).toISOString().slice(0, 10);
  if (body.checkIn > lastDay) throw bad('checkIn must be within 330 days.');
  const rooms = body.rooms ?? 1;
  if (!Number.isInteger(rooms) || rooms < 1 || rooms > 4) throw bad('rooms must be 1 to 4.');
  const adults = body.adults;
  if (!Number.isInteger(adults) || adults < rooms || adults > 8) throw bad('adults must be rooms to 8.');
  const children = body.childAges ?? [];
  if (!Array.isArray(children) || children.length > 6 ||
      !children.every((a) => Number.isInteger(a) && a >= 0 && a <= 17)) {
    throw bad('childAges must be up to 6 ages from 0 to 17.');
  }
  return { lat, lng, radius, checkIn: body.checkIn, checkOut: body.checkOut, rooms, adults, childAges: children };
}

export function checkStayResult(body) {
  if (typeof body?.resultId !== 'string' || !RESULT_ID.test(body.resultId)) throw bad('resultId is not a stay.');
  return { resultId: body.resultId };
}

export function checkStayRate(body) {
  if (typeof body?.rateId !== 'string' || !RATE_ID.test(body.rateId)) throw bad('rateId is not a rate.');
  return { rateId: body.rateId };
}

export function checkStayBooking(body) {
  if (typeof body?.quoteId !== 'string' || !QUOTE_ID.test(body.quoteId)) throw bad('quoteId is not a quote.');
  if (typeof body.amount !== 'string' || !AMOUNT.test(body.amount)) throw bad('amount must be a decimal string.');
  if (typeof body.currency !== 'string' || !CURRENCY.test(body.currency)) throw bad('currency must be ISO 4217.');
  const guests = body.guests;
  if (!Array.isArray(guests) || guests.length < 1 || guests.length > 8) throw bad('guests must be 1 to 8 people.');
  const out = guests.map((g, i) => {
    if (!nameOk(g?.givenName) || !nameOk(g?.familyName)) throw bad(`guest ${i + 1} needs a given and family name.`);
    return { given_name: g.givenName.trim(), family_name: g.familyName.trim() };
  });
  const email = typeof body.email === 'string' ? body.email.trim() : '';
  if (!EMAIL.test(email)) throw bad('email is not an email address.');
  const phone = typeof body.phone === 'string' ? body.phone.replace(/[\s()-]/g, '') : '';
  if (!PHONE.test(phone)) throw bad('phone must be +country code and number.');
  const requests = body.requests ?? '';
  if (typeof requests !== 'string' || requests.length > 500) throw bad('requests must be at most 500 characters.');
  return { quoteId: body.quoteId, amount: body.amount, currency: body.currency, guests: out, email, phone,
    requests: requests.trim() };
}

const money = (amount, currency) => (str(amount) && str(currency) ? { amount, currency } : null);

function stayPlace(a) {
  const address = a?.location?.address ?? {};
  const at = a?.location?.geographic_coordinates ?? {};
  const info = a?.check_in_information ?? {};
  return {
    hotelId: str(a?.id) ?? '',
    name: str(a?.name) ?? '',
    stars: Number.isInteger(a?.rating) ? a.rating : null,
    reviewScore: num(a?.review_score),
    reviewCount: Number.isInteger(a?.review_count) ? a.review_count : null,
    address: [str(address.line_one), str(address.city_name), str(address.postal_code)].filter(Boolean).join(', '),
    countryCode: str(address.country_code),
    lat: num(at.latitude),
    lng: num(at.longitude),
    checkInAfter: str(info.check_in_after_time),
    checkOutBefore: str(info.check_out_before_time),
    phone: str(a?.phone_number),
  };
}

export function normalizeStay(r) {
  const cheapest = money(r?.cheapest_rate_total_amount, r?.cheapest_rate_currency);
  if (!str(r?.id) || !cheapest || !str(r?.accommodation?.name)) return null;
  return {
    id: r.id,
    ...stayPlace(r.accommodation),
    cheapest,
    dueAtProperty: money(r.cheapest_rate_due_at_accommodation_amount, r.cheapest_rate_due_at_accommodation_currency),
    checkIn: str(r.check_in_date),
    checkOut: str(r.check_out_date),
    expiresAt: str(r.expires_at),
  };
}

export function normalizeRate(rate) {
  const total = money(rate?.total_amount, rate?.total_currency);
  if (!str(rate?.id) || !total) return null;
  const methods = (Array.isArray(rate.available_payment_methods) ? rate.available_payment_methods : []).flat();
  return {
    id: rate.id,
    name: str(rate.name),
    total,
    tax: money(rate.tax_amount, rate.tax_currency),
    fee: money(rate.fee_amount, rate.fee_currency),
    dueAtProperty: money(rate.due_at_accommodation_amount, rate.due_at_accommodation_currency),
    board: str(rate.board_type) ?? 'room_only',
    payNow: rate.payment_type === 'pay_now',
    // Booked in the app only when payable now from the balance; otherwise shown, with the hotel's own terms.
    bookable: rate.payment_type === 'pay_now' && methods.includes('balance'),
    cancellation: (Array.isArray(rate.cancellation_timeline) ? rate.cancellation_timeline : [])
      .map((c) => ({ refund: money(c?.refund_amount, c?.currency ?? rate.total_currency), before: str(c?.before) }))
      .filter((c) => c.refund && c.before),
    conditions: (Array.isArray(rate.conditions) ? rate.conditions : [])
      .map((c) => ({ title: str(c?.title) ?? '', text: str(c?.description) ?? '' }))
      .filter((c) => c.title || c.text),
    expiresAt: str(rate.expires_at),
  };
}

function normalizeQuote(q) {
  const total = money(q?.total_amount, q?.total_currency);
  if (!str(q?.id) || !total) return null;
  return {
    id: q.id,
    total,
    tax: money(q.tax_amount, q.tax_currency),
    fee: money(q.fee_amount, q.fee_currency),
    dueAtProperty: money(q.due_at_accommodation_amount, q.due_at_accommodation_currency),
    deposit: money(q.deposit_amount, q.deposit_currency),
    checkIn: str(q.check_in_date),
    checkOut: str(q.check_out_date),
    rooms: Number.isInteger(q.rooms) ? q.rooms : 1,
    hotel: stayPlace(q.accommodation),
  };
}

export function duffelStays(token, f) {
  const call = (method, path, body) => duffel(token, f, method, path, body);
  return {
    async searchStays(s) {
      const guests = [
        ...Array.from({ length: s.adults }, () => ({ type: 'adult' })),
        ...s.childAges.map((age) => ({ type: 'child', age })),
      ];
      const data = await call('POST', '/stays/search', {
        location: { radius: s.radius, geographic_coordinates: { latitude: s.lat, longitude: s.lng } },
        check_in_date: s.checkIn,
        check_out_date: s.checkOut,
        rooms: s.rooms,
        guests,
      });
      const found = (Array.isArray(data.results) ? data.results : []).map(normalizeStay).filter(Boolean);
      found.sort((a, b) => Number(a.cheapest.amount) - Number(b.cheapest.amount));
      return { stays: found.slice(0, MAX_STAYS) };
    },

    async stayRates({ resultId }) {
      const data = await call('POST', `/stays/search_results/${resultId}/actions/fetch_all_rates`);
      const stay = normalizeStay(data);
      if (!stay) throw new TravelError(502, 'travel-unavailable', 'The provider sent a stay we cannot read.');
      const rooms = (Array.isArray(data.accommodation?.rooms) ? data.accommodation.rooms : [])
        .map((r) => ({
          name: str(r?.name) ?? '',
          beds: (Array.isArray(r?.beds) ? r.beds : [])
            .filter((b) => str(b?.type) && Number.isInteger(b?.count))
            .map((b) => ({ type: b.type, count: b.count })),
          rates: (Array.isArray(r?.rates) ? r.rates : []).map(normalizeRate).filter(Boolean)
            .sort((a, b) => Number(a.total.amount) - Number(b.total.amount)),
        }))
        .filter((r) => r.rates.length > 0)
        .sort((a, b) => Number(a.rates[0].total.amount) - Number(b.rates[0].total.amount));
      return { stay, rooms };
    },

    async quote({ rateId }) {
      const quote = normalizeQuote(await call('POST', '/stays/quotes', { rate_id: rateId }));
      if (!quote) throw new TravelError(502, 'travel-unavailable', 'The provider sent a price we cannot read.');
      return { quote };
    },

    async bookStay(b) {
      // Checked again first: the booking goes in only at the price the traveler agreed to.
      const quote = normalizeQuote(await call('GET', `/stays/quotes/${b.quoteId}`));
      if (!quote) throw new TravelError(502, 'travel-unavailable', 'The provider sent a price we cannot read.');
      if (quote.total.amount !== b.amount || quote.total.currency !== b.currency) {
        throw new TravelError(409, 'price-changed', 'The price changed. Review the new price before booking.');
      }
      const req = { quote_id: b.quoteId, guests: b.guests, email: b.email, phone_number: b.phone };
      if (b.requests) req.accommodation_special_requests = b.requests;
      // No payment object: Duffel takes the balance (test balance only; see the route).
      const data = await call('POST', '/stays/bookings', req);
      return {
        bookingId: str(data.id) ?? '',
        // A booking Duffel accepted but has not confirmed yet carries no reference: the app says so.
        bookingReference: data.status === 'confirmed' ? (str(data.reference) ?? '') : '',
        status: str(data.status) ?? 'pending',
        total: quote.total,
        quote,
      };
    },
  };
}
