# TravelBuddy Product Requirements v1.4 - Addendum

Approved by Abhishek on 25-Dec-2026 ("Add to requirements").  v1.4 is v1.3 (111 requirements: v1.2 and its
addendum) plus the 8 requirements below.  Work package: WP-39 (docs/WORK_PACKAGES.md).  Research behind it:
the platform findings at the end of this document.

## Product intent (Abhishek, 25-Dec-2026)

"Lina also acts as travel agent who has knowledge of flight, residence etc and can act as one stop place for not
only planner, executioner, manager, friend, guide everything."  Example: "Lina, I want to travel to Japan but my
budget is 5L INR (of course the user's own currency).  Plan my trip, show stay and flight options, direct flights
etc, so that I can book directly here.  Show how you are planning my trip, give me options, allow me to select,
allow me to choose."  And: "some companies can provide discount vouchers which Lina can avail; all such discount
options should be injectable without code change at all, seamlessly."

The rules of v1.3 apply throughout, above all HUM-03 (everything by conversation, the screen agrees, one set of
actions; consequential actions such as paying and booking are prepared by Lina and confirmed by the traveler's
tap) and the never-guess rule: every fact Lina states has a source.

## AGT - Lina as travel agent

### AGT-01 Trip brief by conversation

The traveler describes the trip to Lina in their own language, by voice or typing: destination (or "somewhere
warm in March"), dates or how flexible they are, who travels (adults, children, ages where fares depend on them),
the total budget in the traveler's own currency, and preferences (direct flights only, a flat rather than a
hotel, near the old town, step-free).  Lina asks only for what is missing and essential, one question at a time.

Acceptance:

* The screen shows the brief as Lina builds it, field by field; correcting a field on the screen or by voice
  changes the same brief.
* The budget is kept in the traveler's currency; any conversion shows its rate, source and date.
* Nothing is searched until destination, dates (or a range), travelers and budget are known.

### AGT-02 A plan with visible reasoning

Lina drafts a plan within the budget: outbound and return flights, a stay, and a day-by-day outline, and shows
how she planned it.

Acceptance:

* A budget breakdown (flights, stay, an estimate for local transport and food, a margin) adds up exactly to the
  total shown, in the traveler's currency.
* Every price is a live quote from a named provider with the time it was quoted; prices older than the provider
  allows are re-quoted before they are shown as bookable.  Estimates are labelled as estimates with their basis.
* The screen says why each option was chosen (for example "direct, 11 h 40 m, within budget, free cancellation")
  and which of the traveler's wishes could not be met and why.
* If the budget cannot be met, Lina says so with the nearest plans (other dates, an airport nearby, a cheaper area)
  and never presents an over-budget plan as within budget.

### AGT-03 Options and the traveler's choice

For each part of the plan the traveler sees a small set of options and chooses.

Acceptance:

* About three options per part (for example cheapest, best value, most comfortable or direct), each with the facts
  that matter (times, stops, baggage, cancellation terms, area, rating with its source).
* Filters (direct only, departure times, area, price range, rating) and a side-by-side comparison.
* Choosing an option re-plans what depends on it and updates the total at once; the previous choice can be restored.
* The same choices can be made by telling Lina ("take the second flight") and the screen shows the same result.

### AGT-04 Booking

The traveler books the chosen options.

Acceptance:

* In the app where the provider allows booking through its API; otherwise the provider's own site or app opens with
  the choice filled in (a hand-off), and the screen says which it is.
* Before any booking: the full price with every fee, the currency, cancellation and change terms, baggage, and the
  traveler names exactly as on the passports, shown for the traveler's tap.  Lina never books without that tap
  (HUM-03).
* The traveler pays the provider (or its payment service) directly; the app never stores card details.  Real-world
  travel services are not sold through in-app purchase.
* A failed or partial booking (the flight booked, the stay not) is reported plainly with what to do next; nothing
  is shown as booked until the provider confirms it.

### AGT-05 After booking

Acceptance:

* Confirmations land in the trip and the wallet (WAL) with the provider's reference, and reminders are set (check-in
  opens, leave for the airport).
* Change and cancel are offered through the provider with its terms shown.
* Price and schedule changes the provider reports reach the traveler, and Lina explains them.

### AGT-06 Honesty in ranking and earnings

Acceptance:

* Options are ranked by the traveler's own criteria; commission never changes the order.
* Any option that earns TravelBuddy a commission, or is sponsored, says so where it is shown, in words the traveler
  understands.
* Lina never claims an option is the cheapest or the best unless the comparison she shows supports it.

## OFR - Offers and discounts

### OFR-01 Offers added without an app release

Discounts and vouchers (from a stay or flight provider, an airline, a partner) are data, not code.

Acceptance:

* Each offer is an entry in a server-side catalogue: provider, what it applies to, eligibility rules (destinations,
  dates, minimum spend, traveler type, first booking), how it is applied (a code, a link, a provider-side rate),
  start and end, terms, and its source.
* Adding, changing or ending an offer needs no app release and no code change; each offer can be switched off at
  once.
* The app draws offers with one generic card; Lina mentions only offers whose rules the plan meets, says where each
  comes from, and shows the terms.

### OFR-02 Offers that are true at the moment of booking

Acceptance:

* An offer is checked with its provider when the booking is prepared; an offer that no longer applies is never shown
  as applied, and the price shown is the price charged.
* No fake urgency or scarcity; an offer's end date is shown only as the provider states it.
* The traveler can see every offer that was applied to a booking, and its terms, afterwards.

## New use cases

| ID | Requirements | Use case |
|---|---|---|
| UC-84 | AGT-01, AGT-02, AGT-03, AGT-04 | "Lina, I want to go to Japan for 10 days in April, budget 5 lakh rupees, direct flights": Lina builds the brief, shows a plan with its budget breakdown and reasons, three flight and three stay options; the traveler picks and books, confirming each booking with a tap |
| UC-85 | AGT-03, AGT-02 | The traveler swaps the stay for one nearer the old town by telling Lina; the plan, the total and the screen change together, and the previous stay can be restored |
| UC-86 | OFR-01, OFR-02, AGT-06 | A stay provider adds a 10 % voucher for April bookings in Japan to the catalogue; the next plan shows it on the eligible stay without an app update, and the booking screen shows it applied and its terms |
| UC-87 | AGT-05, AGT-04 | The airline moves the return flight by two hours; the traveler is told, Lina explains the options, and the trip and the reminders follow the new time |

## Platform findings (24/25-Dec-2026; to confirm with each provider before building)

* Airbnb: no public API for guest search or booking; partner access is by Airbnb's invitation (third-party guides;
  Airbnb's own partner page could not be read).  Stays come from providers that allow it.
* Booking.com: the Demand API (search, availability, booking, homes and apartments included) needs a Managed
  Affiliate Partner contract; without one, commission links only.
* Flights: Duffel offers self-serve search and booking (about USD 3 per order + 1 % per comparison sites);
  Amadeus' free self-service portal closed on 17-Jul-2026; Skyscanner is partner-only price search; Kiwi.com by
  affiliate request.
* Apple's App Review Guidelines 3.1.3(e): physical goods and services used outside the app (such as travel) must not use
  in-app purchase; the traveler pays the provider.
* Selling flights can bring travel-seller rules in some countries (for example the UK's ATOL); to be checked
  before in-app booking.

Partnerships, per-booking fees and any travel-seller registration are Abhishek's decisions.
