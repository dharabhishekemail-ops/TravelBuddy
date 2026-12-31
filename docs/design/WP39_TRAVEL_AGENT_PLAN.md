# WP-39 plan: Lina as travel agent, and offers without app releases (25-Dec-2026)

Requirements: AGT-01..06, OFR-01..02 (docs/requirements/TravelBuddy_Requirements_v1_4_Addendum.md).  Use cases
UC-84..87.  Scenarios: app/test/bdd/features/travel_agent.feature (pending until each part exists).

## 0. Phase 1 without any partner (Abhishek, 25-Dec-2026: "if we are having so much trouble preparing Partner API integration how do we meet the Preplan phase?")

Planning needs no partner API.  Phase 1 is **estimate and link**:

1. **Brief (AGT-01)** by conversation, shown on the screen as it grows.
2. **Itinerary and budget breakdown (AGT-02, planning part)**: flights, stay, local transport, food and a margin, in
   the traveler's currency, adding up exactly (computed by the plan engine, never by the model).  Flight and stay
   figures are **estimates, labelled as such, each with its basis and source**: Lina finds typical fares and nightly
   rates with Google Search grounding (supported by gemini-4-live; 5,000 free grounded requests a month shared across
   Gemini 3 and newer models, then USD 14 per 1,000, per Google's pricing page read 24-Dec-2026) and the screen shows
   the sources she used.  No figure without a source; "I could not find a typical fare" is an allowed answer.
3. **Options and choice (AGT-03, planning part)**: options are kinds and areas (direct or one stop, which airport,
   which neighbourhood, hotel or flat, price band), each with its estimate; the total follows the choice.
4. **Hand-off links (AGT-04, hand-off form)**: plain links that open the provider's own site or app with the
   destination, dates and travelers filled in (for example Google Flights, Skyscanner, the airline, Booking.com).
   We link out and never display their listings or prices, so Apple 5.2.2 and Google's Intellectual Property
   policy are met without a partnership; the traveler books and pays there.  Link formats are checked on Abhishek's
   phones before they ship.
5. **After booking (AGT-05, light)**: the traveler adds the booking to the trip (or the wallet imports it) and Lina's
   reminders and guidance follow it.

What waits for an authorizing provider: live, bookable quotes (the stricter part of AGT-02), in-app booking
(AGT-04 in-app), provider offers (OFR-01/02 with provider data; the catalogue itself can start, empty).
Income in phase 1: Lina's talk-time packs; affiliate links can replace plain links later without other change.

Built 28-Dec-2026 (step 4, the hand-off): `app/lib/trips/booking_links.dart` makes the links (Google Flights'
`q` sentence with `hl`; Booking.com `ss`, `checkin`, `checkout`, `group_adults`, `no_rooms`), the trip card opens
them on a tap, and Lina's `trip.bookingLinks` is a look action that never returns a link or a price.  Affiliate
parameters can be added in that one file once a programme accepts us.

## 1. Providers, from their own documentation (read 25-Dec-2026)

| Need | Provider | What its docs say | Use |
|---|---|---|---|
| Flights: search and book | **Duffel** (duffel.com/docs) | Sign up yourself; a **test access token** at once ("Duffel Airways" test airline).  Flow: offer request (slices + passengers; ages for under-18s) -> offers (they go stale quickly: re-fetch the chosen one) -> order (passenger details + payment).  Legal notices must be shown during and after checkout.  Uses Duffel's own IATA accreditations ("Managed Content"), so no accreditation of our own | Phase 1 |
| Flights: price | Duffel pricing page | **USD 3 per confirmed order + 1 % of order value** (Managed Content) + USD 2 per paid extra (bag, seat) + **USD 0.005 per search beyond 1,500 searches per order in the month** + 2 % on currency conversion | Cost model below |
| Stays: search and book | **Duffel Stays** | "Request access to Duffel Stays"; flow: search (latitude/longitude + radius, dates, guests) -> rates -> final quote -> booking; same legal-notice duty.  Income: a **share of the provider's commission on completed stays** (after check-out); sales contact for terms | Phase 2, once access is granted |
| Stays: Booking.com | Booking.com Demand API | Search, availability, booking; a sandbox exists, but **even the sandbox needs Managed Affiliate Partner credentials** from an account manager after a contract | Later, if a partnership is signed |
| Stays: Airbnb | - | No public guest API (third-party guides) | Not possible |
| Paying | **Duffel Cards** | Duffel's card form captures the card on Duffel's PCI DSS Level 1 servers, runs 3-D Secure, and the traveler **pays the airline or accommodation provider directly**; card data never reaches our app or server | Phase 3 |

Apple: real-world travel services must not use in-app purchase (App Review Guidelines 3.1.3(e), read 25-Dec-2026: "you must use purchase methods other than in-app purchase"); paying the
provider through Duffel Cards fits.

### India (25-Dec-2026): Duffel's sign-up does not list India

Abhishek found India missing from Duffel's sign-up.  Duffel's help centre lists 22 countries for Duffel Payments
(the UK, most of the EU, Australia, the United States) and says it may work with a company registered in one of
them (help.duffel.com, via search; not read directly).  Consequences and options, for Abhishek's decision:

* **Ask Duffel** whether an India-based founder can use test mode and, later, live (one email; free).
* **Phase 1 without booking**: plan with real prices and hand off to the provider for booking (AGT-04 allows a
  hand-off).  Price sources that take affiliates: Travelpayouts (Aviasales flight data, cached up to 7 days, and a
  live flight search for partners; hotel rates; registration and a token; India eligibility to confirm), Kiwi.com
  (affiliate request), Booking.com and Agoda affiliate links.  Income: commissions on hand-off bookings.
* **In-app booking from India**: Indian B2B suppliers (TBO, Tripjack) need a registered agency with a trade licence,
  verification and payment terms (a prepaid deposit or credit line; a reseller claims about INR 2 lakh, unverified),
  and certification before live access.
* **A company in a Duffel country** (for example a UK limited company) would open Duffel fully: a cost and legal
  decision.

Checked on Abhishek's links (25-Dec-2026):

* developers.booking.com lists four APIs: Demand (approved partners), Connectivity (property software), Metasearch
  Connect (metasearch providers) and Data Portability (a user moving their own data).  None is open to an app like
  ours without a partnership.
* The FlightsLogic "MakeMyTrip API integration" page is a travel-software vendor's marketing: it describes supplying
  inventory to MakeMyTrip ("Activity XML Out") and serves "EXCLUSIVELY travel agencies".  It shows no MakeMyTrip API
  for outside apps.
* Unofficial "Airbnb API" / "Booking.com API" services (scrapers and wrappers on Apify, RapidAPI, SearchApi and
  similar) are **not usable**: Apple's App Review Guideline 5.2.2 (read 25-Dec-2026) requires that an app using or
  displaying a third-party service's content be "specifically permitted to do so under the service's terms of use",
  with authorization provided on request; Airbnb's and Booking.com's terms do not permit this, the data cannot be
  booked, and it can stop without notice.  Only providers that authorize us (contract or affiliate terms) qualify.

The architecture below does not change: providers are server adapters, so the first source can be an affiliate
price API and Duffel or an Indian supplier can be added later without an app release.

### Store rules that bind every choice (Abhishek, 25-Dec-2026: "We won't do anything that disallows that")

| Rule | Apple App Review Guidelines (read 25-Dec-2026) | Google Play policy (read 25-Dec-2026) |
|---|---|---|
| Paying for travel | 3.1.3(e): goods and services used outside the app "must use purchase methods other than in-app purchase" | Payments policy: Play billing "must not be used" for "physical services (such as transportation services ... airfare ...)" |
| Lina's talk time and the video face (digital, used in the app) | In-app purchase (3.1.1) | Play billing (Payments policy) |
| Using another service's listings or prices | 5.2.2: the app must be "specifically permitted to do so under the service's terms of use"; authorization on request | Intellectual Property policy: content must be our own "or that you have the necessary licenses and/or permissions to use it" |

So: travel is paid to the provider (never through in-app purchase); talk time is sold through each store's in-app
purchase; every provider is one that authorizes us by contract or affiliate terms.

### How the travel agent earns money (for Abhishek's choice)

| Way | How it pays | What it needs | When |
|---|---|---|---|
| Commissions on hand-off bookings | The provider pays a commission when a traveler books through our link | An affiliate programme that accepts an India-based partner and allows app use (Booking.com, Agoda, Travelpayouts: terms to confirm) | Soonest: phase 1 |
| Margin or a service fee on in-app bookings | Added to the price the traveler pays the provider; shown as a fee | Duffel (a company in one of its countries, or Duffel's agreement) or an Indian B2B supplier (registered agency, verification, deposit) | Phase 3-4 |
| Stays profit share | A share of the provider's commission after check-out | Duffel Stays access (or a stays partner) | Phase 2 |
| Lina's talk-time packs | In-app purchase (Apple and Google), already decided 24-Dec-2026; a dearer video-face pack possible | REV-02 | With live conversation |
| Offers | Providers may pay for placement only if it is labelled and never changes the ranking (AGT-06) | Offers catalogue (OFR-01) | Phase 1 onward |

### Decision (Abhishek, 25-Dec-2026): Agoda is left out

"Too much trouble....leave AGODA out".  Its programme now runs through CJ, mentions no price API, forbids
meta-comparison sites and incentives (below).  The server's Agoda stays adapter (commit d464bd3) was removed; it
can be restored from git if Agoda is ever reconsidered.  The findings stay below for the record.

### Affiliate programmes, from their official terms (25-Dec-2026)

**Agoda: read in full** (Online Affiliate Agreement v.2023, partners.agoda.com/Content/pdf/Agoda_OnlineAffiliateAgreement.pdf):

* Apps are allowed: "Affiliate Website(s)" means websites, **mobile applications** and mobile web.  No country
  restriction on who may join was found in the agreement (Agoda Company Pte. Ltd., Singapore law and courts).
* Commission: a percentage of the booking value net of taxes and fees, on completed stays: **4 %** (1-50 departures
  a month), **4.5 %** (51-300), **5 %** (301+); Agoda may change it with 15 days' notice.  Paid monthly in USD by
  bank transfer (USD 10 charge), **minimum USD 200** (smaller amounts carry over).  (Agoda's FAQ page claims "up to
  60 % commission on margin"; the agreement's table is the contract.)
* Showing prices beside other providers is "Price Comparison": allowed only if declared, through Agoda's API for
  rates and availability, and then Agoda's other content (descriptions, photos) may not be shown there (4.8); Agoda
  data may not otherwise be combined with a competitor's content (4.3.2).  The planner compares providers, so it
  registers as Price Comparison and shows rates and availability only, with the provider's own page for details.
* The traveler must pay Agoda directly in their own name ("Reselling" is a material breach): the hand-off model.
* No scraping, no cloaking, a reasonable look-to-book ratio; no rewards in e-money or crypto.

**Agoda now runs its affiliate programme through CJ** (25-Dec-2026: partners.agoda.com sends new affiliates to
www.cj.com/en-gb/publisher/partners/agoda, "CJ is Agoda's official affiliate partner"; Abhishek applied, status
pending).  The terms CJ publishes for Agoda:

* Commission as above: 4 % (up to 50 departed bookings a month), 4.5 % (51-300), 5 % (301+); referral period **1 day**.
* Tools: "approved links, banners, and tools"; **no hotel-search API is mentioned**.  Live Agoda prices inside the app
  (the server's /v1/travel/stays/search, built from the Lite API document) need API access confirmed in writing by
  CJ or Agoda; until then Agoda can only be a hand-off link.
* "Agoda.com does not allow advertisement on third-party platforms (like search engines, **meta-comparison websites**
  etc.)": showing Agoda beside other providers in Lina's comparisons needs Agoda's written agreement first.
* **Incentivized traffic: not allowed** without Agoda's review: TravelBuddy's own rewards or vouchers may not be tied to
  Agoda bookings (Agoda's own deals, which CJ shares, may be shown as Agoda's).
* No iframes: Agoda opens in the browser or Agoda's app (the hand-off), never inside a frame of ours.
* Social media organic only; no bidding on Agoda brand terms; no domain names resembling "Agoda".

Questions for CJ / Agoda in writing: (1) may we use an API for live rates and availability in the app; (2) may a
trip planner show Agoda options beside other providers' options, ranked by the traveler's criteria.

**Booking.com: not readable automatically** (its affiliate pages answer automated readers with a challenge).  Its
developer site says API access (Demand API) needs a Managed Affiliate Partner contract; its link-based affiliate
programme pays a share of Booking.com's commission (third-party figures conflict).  Country and app terms to be
read by Abhishek or the desktop chat in the Partner Centre.

**Travelpayouts: not readable automatically** (its help centre returns 403 to automated readers).  Its public-offer
agreement covers partner IDs in "websites, mobile apps" (search excerpt).  India eligibility, payout methods for
India and the data-API terms to be read in the help centre by Abhishek or the desktop chat.

### More providers checked (Abhishek's list, 31-Dec-2026)

Abhishek: "I want LINA to be able to do everything that a Travel Agent can do".  Checked by web search on 31-Dec-2026
(most hosts are outside this session's network; secondary sources are marked):

| Provider | Finding | For TravelBuddy |
|---|---|---|
| Amadeus for Developers | The **Self-Service APIs were shut down on 17-Jul-2026** (keys disabled, portal closed; PhocusWire 9-Feb-2026 on Amadeus's letter to users; the date from the portal banner as quoted by several sites).  Only Enterprise remains, under a commercial agreement | Not available to us |
| SerpApi Google Flights | Scrapes Google Flights; Google sued SerpApi in Dec-2025 (DMCA circumvention, terms of service).  Search Engine Roundtable and SerpApi's own blog report that Google **dropped the suit without prejudice on 17-Dec-2026**, keeping its legal options open (not checked against the docket).  Google's terms still forbid automated scraping | Google does not authorize it, so it fails Apple 5.2.2 and Google's IP policy whatever the court outcome: **no** |
| Skyscanner Travel API | Skyscanner's partner support page (acceptance criteria): an established business with **more than 100k monthly traffic** and brand alignment; individuals not eligible.  Search and redirect, not booking | Not until we have that audience |
| Booking.com APIs | As found 25-Dec: Demand API needs a Managed Affiliate Partner contract | Unchanged |
| Trawex, FlightsLogic, Travelopro, Akbar Travels | B2B travel-technology vendors for registered agencies: prices on request, no public self-service; supply through GDSs and bedbanks | The Indian route to real booking, needing a registered agency (below) |
| Stay22 | Direct Travel API **sign-ups paused** (next version in progress); its mobile SDK is a prebuilt binary that inserts accommodation offers | Closed binary and inserted offers conflict with our rules: not now |
| MakeMyTrip, Goibibo, Yatra | Link-based affiliate programmes run through Indian networks (vCommission hosts Goibibo: 1-day cookie, 30-day validation, **no deep links**; INRDeals and Cuelinks list MakeMyTrip campaigns); a MakeMyTrip hotel affiliate API is described only by an integrator (Vervotech), and MakeMyTrip's B2B arm (myPartner) serves registered agents.  No public booking API for outside apps (secondary sources, 31-Dec-2026) | Hand-off with commission now; their B2B route equals the Indian-agency route below |
| TBO | Registration as an API partner with agency registration, IATA or non-IATA status and KYC (integrator pages; TBO's own pages give no terms); flights, hotels, holidays | The likeliest Indian supplier for in-app booking once an agency exists |

What "a travel agent" needs, in law and in contracts: someone must be the **seller of record** who issues tickets and
takes the money.  An app cannot book without one.  Three ways, all Abhishek's decision:

1. **Duffel** (still the best technical fit: self-serve, test token at once, real ticketing on Duffel's own IATA
   accreditation, Stays, Cards).  Blocker unchanged: India was not on Duffel's sign-up list (25-Dec), and only merchants based in Duffel Payments countries
   get live booking (Duffel help centre, "Who will be able to use Duffel Links to book live flights").  Either Duffel agrees in writing, or a company in a supported country (for
   example a UK limited company).
2. **An Indian registered travel agency** (GST, agency registration, deposit or credit line) contracting a B2B
   supplier (TBO, Tripjack, Trawex, Akbar, FlightsLogic).  Quote-based; certification before live access.
3. **Hand-off now** (built 28-Dec): Lina plans, estimates with sources, compares kinds of option and opens the
   provider with everything filled in; affiliate links replace plain links once a programme accepts us.

Everything else a travel agent does needs no seller of record and stays Lina's work in every case: the brief, the
plan and budget, explaining options, the wallet, reminders, check-in timing, disruption help and guidance on the trip.

## 2. Architecture

```
 Lina (Gemini Live)  ──actions──>  ActionRegistry (app)  <──taps──  Plan screen
                                         │
                                         ▼
                         TravelBuddy server (Cloudflare Worker)
                     /v1/travel/*  ── provider adapters ──>  Duffel (flights, stays, cards)
                     /v1/offers    ── offers catalogue (KV)     later: Booking.com, others
```

* **Provider keys stay on the server** (`DUFFEL_ACCESS_TOKEN` as a Worker secret: the test token first), like
  Gemini and Simli.  One "travel supply" interface on the server: `searchFlights`, `getOffer`, `searchStays`,
  `getRates`, `quoteStay`, `createOrder`, `getOrder`, `cancel`.  A new provider is a server change, never an app
  release.
* **Lina's abilities are app actions** (HUM-03: the screen and Lina use the same ones):
  `trip.brief.update` (look), `travel.flights.search` / `travel.stays.search` (look), `plan.compose` (look),
  `plan.select` (change, with Undo), `booking.prepare` (commit: only the traveler's tap books), `offers.find`
  (look).  Their declarations go to Gemini from the server's tool list, as today.
* **Numbers come from code, never from the model.**  A plan engine (Dart, tested) allocates the budget, adds up
  the totals and checks "within budget"; Lina reads its results as facts (the never-guess rule).  The live check
  that her spoken numbers appear on the screen applies here too.
* **Money:** the budget in the traveler's currency; provider prices in the provider's currency; conversion shown
  with its rate, source and date.  Which rate source (the provider's or a published reference rate) is decided in
  phase 1.
* **Search cost guard:** in live mode Duffel charges USD 0.005 per search beyond 1,500 per order in the month, so
  before any orders every live search costs.  Searches are cached on the server (same request within minutes),
  capped per install per day (Usage Durable Object, as for live voice), and phase 1 runs on the free test token.
* **Offers catalogue (OFR-01):** entries in a Cloudflare KV namespace, edited without a deploy (dashboard or a
  signed admin route); each entry validated against a schema on read, invalid entries ignored and logged:

  ```json
  {"id": "stays-jp-apr-10", "enabled": true, "provider": "duffel-stays",
   "applies_to": {"kind": "stay", "countries": ["JP"], "check_in": ["2027-04-01", "2027-04-30"],
                  "min_total": {"amount": 50000, "currency": "INR"}},
   "benefit": {"type": "percent", "value": 10}, "apply": {"type": "provider-rate", "code": "..."},
   "valid": ["2027-01-01", "2027-03-31"], "terms_url": "https://...", "source": "Provider newsletter 2027-01"}
  ```

  The server matches entries against a plan; the app draws them with one generic card; `booking.prepare`
  re-checks the offer with the provider (OFR-02).

## 3. Screens

* **Plan** (one page): the brief card (fields as Lina fills them), the budget bar (flights, stay, estimates,
  margin; tap for the breakdown), the flight and stay choices with "why", and "what I could not meet".
* **Options** (per part): three cards, filters, compare side by side, Undo.
* **Checkout:** passenger names as on the passports, the full price with every fee, terms and Duffel's notices;
  the card form (Duffel's component in a web view); the traveler's tap; then the booking status.
* **Trip and wallet:** confirmations with the provider reference, reminders (AGT-05).

## 4. Phases

| Phase | Builds | Done when | Needs from Abhishek |
|---|---|---|---|
| 1. Estimate and link (section 0) | Brief, plan engine, Plan and Options screens, the actions, Lina's tools, Google Search grounding for estimates with sources, hand-off links | AGT-01 and the planning parts of AGT-02/03 run; a Japan plan within a budget shows sourced estimates and opens Google Flights and a stay site with the dates filled in | Nothing (Google Search grounding stays within the free monthly allowance during tests) |
| 1b. Live flight quotes (test mode), if a provider authorizes us | Server: Duffel flights adapter, caching, caps; app: brief, plan engine, Plan and Options screens, the actions, Lina's tools; offers catalogue v1 | AGT-01, AGT-02, AGT-03 and OFR-01 scenarios run; a plan to Japan within a budget uses live test quotes; an offer added in KV shows without an app release | A free Duffel account and its **test** token as the Worker secret `DUFFEL_ACCESS_TOKEN` |
| 2. Stays | Duffel Stays adapter (search, rates, quote), hand-off links where no API | Stays options in the plan; hand-off opens the provider with the choice filled in | Request Duffel Stays access |
| 3. Checkout in test mode | Duffel Cards form, 3-D Secure, orders, notices, booking status, after-booking (trip, wallet, reminders, changes) | AGT-04, AGT-05, AGT-06 and OFR-02 scenarios run against Duffel's test airline with test cards | - |
| 4. Live | Live token, fees passed into prices or absorbed, support and refunds process, privacy policy and App Store / Play privacy labels (passport names and dates of birth go to Duffel and the airline) | First real booking end to end | Duffel live account (its checks), the fee decision, travel-seller rules per launch country (for example the UK's ATOL), support process |

## 5. Costs (from Duffel's pricing page; Abhishek's decisions)

* Test mode: no charges stated for test bookings.
* Live, per flight order: USD 3 + 1 % of the order (+ USD 2 per paid bag or seat, + 2 % if currency is converted).
  On a INR 1,00,000 return ticket: about USD 3 + INR 1,000, roughly INR 1,260 at INR 88 per dollar.  Under the
  pay-as-used rule this goes into the traveler's price or our margin, never Abhishek's pocket.
* Live searches beyond 1,500 per order a month: USD 0.005 each (1,000 extra searches = USD 5).
* Stays: income, not cost (a share of commission on completed stays).

## 6. Risks and how the plan meets them

| Risk | Answer |
|---|---|
| Lina states a wrong price | Prices only from provider quotes through the plan engine; the live sync check fails a spoken number the screen does not show |
| Offers go stale (Duffel: "quickly") | Re-fetch on choice and again at checkout; the screen shows the quote time |
| Partial booking (flight yes, stay no) | Separate orders, each shown booked only on the provider's confirmation; plain next steps (AGT-04) |
| Card data liability | Duffel Cards only: card data never touches our app or server |
| App Store rejection | Provider payment, not in-app purchase (3.1.3(e)); no test labels on shipped screens; privacy labels updated in phase 4 |
| Search bills | Caching, per-install caps, test mode until phase 4 |
| Commission bias | Ranking by the traveler's criteria in code; commission shown (AGT-06), tested |
