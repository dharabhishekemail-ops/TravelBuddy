# BDD and user-experience testing with simulation (started 21-Dec-2026)

Abhishek's bar: Lina and the screen always in sync; every answer precise, sourced, relevant to where the
traveler is, what time it is and what is on their trip; usable by an older person or someone who cannot read;
never a guess.  This file says how that is tested, what is real today and what is not built yet.

## How to run

```
cd app && flutter test test/bdd          # the scenarios (real ones pass, @pending ones are reported as skipped)
python3 -I tools/check_bdd_coverage.py   # which of the 119 requirements have a scenario
cd app && flutter test test/perf         # performance baselines
```

Scenarios are plain English in `app/test/bdd/features/*.feature`; `app/test/bdd/bdd_test.dart` holds the steps.
CI runs all three on every push.  A step without a definition fails its scenario, so nothing passes by being
only partly checked; `@pending` scenarios are skipped and counted as pending, never as passed.

## Cross-border journeys (29-Dec-2026)

`app/test_journeys/journey_test.dart` plays simulated travellers (Dhaka to Moscow, São Paulo to Tokyo, a family from
Lima to Tokyo, Cairo to Paris in Arabic, phones in languages the app does not speak, a 78-year-old at the largest
text) through every built use case of the real app with the bundled open data, and records PASS, GAP, FAIL or PHONE
for each step.  `tools/journeys/report.py` turns the results and the 119-requirement catalogue into
`docs/testing/JOURNEYS_<date>.md`.  CI runs them on every push and fails on any FAIL; gaps are listed, not failed.
Add a step there whenever a feature is built.

`app/test/bdd/features/traveller_workflows.feature` (30-Dec-2026) plays the same people **through the screens**: every
step a tap, typed word or something a person sees, from a fresh install to Delete everything, on a small phone, a phone
and a tablet, in Bengali, Portuguese, Arabic, Korean and English.  The runner loads the app's real fonts (Inter,
Fraunces), so "nothing is cut off" means cut off on a phone; the test font draws every letter as a full square.
Status 30-Dec: 43 scenarios run, 37 of 119 requirements covered by running scenarios.

## The rules every scenario checks

1. **Sync (HUM-03).**  Lina acts only through the app's actions.  "Lina and the screen agree" fails unless the
   action completed, the screen the result names is the one on top, and every fact Lina's reply states (a
   name, a number, a date) is visible on that screen.  The Help card and Lina's emergency answer are built by
   the same function (`emergencyLines`) from the same registry entry.
2. **No guess (DAT-06).**  A question nothing in the app can answer gets "I can't answer that yet" and no
   action runs.  Without a trip she asks which country instead of picking one.
3. **Consequential actions wait for a tap (DAT-04).**  Deleting by voice asks for confirmation; nothing changes.
4. **Usable by anyone (PRV-04).**  At the largest text size nothing is cut off and every button is at least 48
   points tall; plain words; the main action is the largest thing on the card.
5. **Honest sources (DAT-02).**  Unchecked data says so ("not yet checked by a local speaker", with its date);
   cut-off source text ends visibly with "…".

## What is real, what is simulated, what is not built

| Part | Today | In the tests |
|---|---|---|
| Trips, travelers, active trip | built | real |
| Country registry: emergency numbers, languages, time zones (offline) | built | real |
| Medicines and reminders across time zones, child cards, Lina's profile | built | real (own tests; BDD scenarios pending) |
| Actions layer, confirmation gate, presenter (screen follows result) | built | real |
| Decision rules: which place is meant, what matters first, freshness labels | built (`core/context.dart`, `provenance.dart`) | unit tests |
| Lina understanding speech in any language and replying in her own words | the session code is written (`app/lib/conversation/`, 23-Dec-2026); the model is not connected (Gemini key not yet in the Worker) | **simulated**: two ways. (1) A fixed phrase table in English, Japanese and Bengali turns a request into the same action calls the model will make. (2) The app's real live-session code runs with a stand-in for Gemini Live that sends the documented messages: an action call, then her words; the live check fails if she says a number no action gave her, or repeats a name or number the screen she opened does not show |
| Live location, maps, places, opening hours, transit, disruptions | not built (WP-15, WP-20; maps cost decision) | `@pending` |
| Camera understanding (kiosk, signs, menus, taxi meter) | not built (WP-12, HUM-02) | `@pending` |
| Wallet, bookings, merchant offers, interpreter, group trips, check-ins | not built (WP-17/19/25/33, WP-14, WP-36) | `@pending` |

How context will be combined once those parts exist: each question is answered from a context snapshot
assembled on the phone (where you are, the time there, your active trip and bookings, what the camera sees,
who you travel with, what is open), ranked by `context.dart` (safety first, then itinerary), sent with the action
declarations to the model; the model calls actions, never invents facts; each result names what to show, and
the presenter shows it while Lina speaks.  The `@pending` scenarios already state the pass/fail rule for each
journey (kiosk in the station you are in, dinner with time to catch the train, promoted offers disclosed,
expired tickets never shown as valid, the tour-guide description with labelled legend) so that the parts are
built to them.

## Coverage (21-Dec-2026)

A scenario counts for a requirement only if its steps check that requirement.  96 of the 119 requirements have
a scenario: 9 run as real tests (ACC-01, ACC-05, DAT-04, DAT-06, GLB-01, HUM-03, PRV-04, SAF-01, UX-01), 87 are
pending.  23 have none yet and the check lists them on every run: ACC-02, ADV-04, ADV-05, ADV-07, CON-01,
CON-06, DAT-03, GLB-03, GLB-05, GLB-06, MED-01, MED-04, MED-05, NFR-03, PRV-01, PRV-03, PRV-05, REV-01, REV-02,
REV-04, REV-05, UX-04, UX-05.  15 scenarios pass, 52 are pending.  The floor in `tools/bdd_coverage_baseline.txt`
(88) can only be raised.  Next: scenarios for those 23, and real scenarios for medicines (MED), child cards
(KID-01) and Lina's profile (HUM-04), which are built but checked only by their own tests so far.

## Performance (test machine, not a phone)

| Step | Measured | Budget in `test/perf` |
|---|---|---|
| Read the 480 KB registry (250 countries) | 22 ms | 1,500 ms |
| Lina's emergency answer, request to facts | 0.4 ms | 50 ms |

A phone is several times slower; the budgets catch regressions, not phone speed.  The registry is now read
once and shared by Help, the country pages and Lina (before 21-Dec every question re-read it).  Real phone
timings (start-up, first answer, battery) need the app on the phones: TestFlight and the debug APK.
