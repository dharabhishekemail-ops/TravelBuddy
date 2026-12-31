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
  if (codes.includes('offer_no_longer_available') || codes.includes('offer_expired')) {
    throw new TravelError(409, 'offer-gone', 'That fare is no longer available. Search again for current fares.');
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
        .map((p) => ({ code: p.iata_code, name: str(p.name) ?? p.iata_code, type: p.type,
          city: str(p.city_name) ?? (p.type === 'city' ? str(p.name) : null), country: str(p.iata_country_code) }));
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
