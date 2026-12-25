# TravelBuddy - notes for a Claude session working from this repository

TravelBuddy is Abhishek Dhar's Android and iPhone travel companion: a guide that chats, interprets both ways,
translates what the camera sees, keeps tickets and reminders, and sells a 10-day trip pass.  Global release,
every country and language in scope with honest coverage labels.  Read `docs/FEASIBILITY_STUDY.md`,
`docs/ZERO_COST_PLAN.md` and `docs/GLOBAL_COVERAGE.md` before doing anything; the requirements are
`docs/requirements/TravelBuddy_Product_Requirements_v1_2.pdf`.

## How work flows

**Abhishek has no team and the fixed cost must stay near zero.  Claude cloud sessions do all design, code,
tests, content and analysis in this repository.  Abhishek only does what needs a human or a legal identity:
store accounts and fees, API keys and secrets, installing builds on his phone, recruiting testers, interviews,
agency calls, approving releases.**  The list is in `docs/ZERO_COST_PLAN.md` section 2.  When a step needs him,
say so explicitly and say exactly what to do; do not wait on it silently.

* Work on `main` and push to `main` when the environment allows; otherwise push the branch and tell him to
  merge.  Never rewrite history or force-push.
* Every change that costs money, even potentially (a new API, a paid tier, a service that wants a card), is a
  decision of Abhishek's.  Propose it with the monthly figure and the revenue that would cover it.  Default to
  the free option in `docs/ZERO_COST_PLAN.md` section 3.
* Keys and secrets never enter the repository.  They live in GitHub Actions secrets and Cloudflare Worker
  secrets.  A CI check fails the build on key-shaped strings.
* iOS and Android ship together; Abhishek holds both developer accounts.
* The release is global from day one (`docs/GLOBAL_COVERAGE.md`).  Nothing is hard-coded to a destination or a
  language: every country, language and capability goes through the coverage registry, and the app labels each
  combination as available, reviewed or verified.  Japan with Bengali, English and Japanese is the first
  reviewed combination because Abhishek can test it himself, not a limit on the product.
* **The specification of record is Requirements v1.2 (all 92 requirements and 69 use cases, worldwide) plus
  the v1.3 addendum Abhishek approved on 8-Dec-2026 (`docs/requirements/TravelBuddy_Requirements_v1_3_Addendum.md`:
  17 requirements HUM, UXQ, SOL, WSF, KID, GRP and UC-70 to UC-81; HUM-03 "everything by conversation, and the
  screen agrees" and HUM-04 "a personal guide" with UC-82 and UC-83 added at his request on 14-Dec-2026), and the
  v1.4 addendum he approved on 25-Dec-2026 (`docs/requirements/TravelBuddy_Requirements_v1_4_Addendum.md`: AGT-01..06
  "Lina as travel agent" and OFR-01..02 "offers without an app release", UC-84 to UC-87; plan in
  `docs/design/WP39_TRAVEL_AGENT_PLAN.md`).  Nothing in any of them is dropped, softened or
  replaced by a session's opinion.**  The addendum's intent is paramount: the guide must feel human-like
  (organic, friendly, confident) and help with real context (what the camera sees, where the traveler is, the
  trip), and the UX must be top-notch.  Delivery is sequenced by the document's own
  tags (PILOT, then BOTH, then SCALE) and its four ship-decision steps (section 20).  The feasibility study's
  suggestions to cut features are advice to Abhishek, not decisions; he has chosen to keep the documents as
  written, so where a free implementation is thinner than the requirement, build the thinner version now,
  record the gap in the coverage registry, and keep the requirement open.  Name requirement IDs (ACC, CON,
  INT, DAT, TRP, UX, WAL, LOC, SAF, MED, REV, ADV, GLB, PRV, NFR, ART, HUM, UXQ, SOL, WSF, KID, GRP, AGT, OFR) and use cases
  (UC-01 to UC-87) in commits, issues and tests.  Do not add requirements that are not in v1.4 without Abhishek's yes.
  `tools/check_traceability.py` counts all 119 and `tools/check_bdd_coverage.py` the scenarios that cover them.

## Git and progress discipline (Abhishek tracks the project through the repository, nothing else)

* The repository is always the current state.  Pull before starting (`git pull --no-rebase`), commit at every
  verifiable step, push at least at the end of every unit of work and always before the session ends.  No work
  is left uncommitted or unpushed; if something is half done, commit it behind a feature flag or on a branch
  and say so in `docs/PROGRESS.md`.
* Work is tracked in `docs/WORK_PACKAGES.md` (the plan), `docs/PROGRESS.md` (status, updated and pushed at the
  end of every session, with a dated note per touched WP and the "Waiting on Abhishek" table kept current) and
  one GitHub issue per WP (close it when the WP's "done when" is met).  Commit messages start with the WP ID,
  e.g. `WP-11: interrupt stops obsolete speech (CON-02)`.
* Builds and tests run in GitHub Actions, there is no Mac and no local device: `ci.yml` on every push to main
  (analyze, test, debug APK artifact, iOS no-codesign build), `release-android.yml` and `release-ios.yml` on
  `v*` tags (signed Play internal build and TestFlight build).  After pushing, check the run with
  `gh api repos/dharabhishekemail-ops/TravelBuddy/actions/runs?per_page=3` and fix a red run before anything
  else.  Keep macOS minutes low: the iOS job never runs on pull requests or docs-only pushes.
* Local checks before pushing app code (Flutter SDK at `/opt/flutter` in a cloud session; if missing, download
  the stable Linux tarball from storage.googleapis.com/flutter_infra_release and extract it there): `cd app &&
  dart format lib test && flutter analyze --fatal-infos && flutter test --coverage --timeout 120s`, then from
  the root `python3 -I tools/check_coverage.py`,
  `python3 tools/check_secrets.py`, `python3 -I tools/registry/validate_registry.py` (after
  `build_registry.py` if an input changed) and `python3 -I tools/check_traceability.py`.  Gate the commit on
  each command's exit code, never on grepping its output: on 6-Dec-2026 a `grep -E "passed|failed"` matched
  the failure line and let a red build reach main.  On 13-Dec-2026 `check_coverage.py | tail -1` in an
  `&&` chain did the same: a pipe returns the last command's status.  Run gate chains under
  `set -o pipefail`, or without pipes.  On 15-Dec-2026 a commit ran after the gates with `;` instead of
  being conditional on them, and pushed a failing localization check; and `flutter gen-l10n` output was
  committed unformatted.  Order: `l10n.py generate`, `flutter gen-l10n`, `dart format`, then every gate,
  then commit only if all of them passed (collect failures and test the list, as `l10n.py check` included).
* Cloud sessions for this repository run in the personal environment "TravelBuddy and AutoBot", which allows
  en.wikipedia.org, support.apple.com, developer.apple.com, support.google.com, developers.google.com,
  ai.google.dev, aistudio.google.com, the avatar vendors (www.simli.com, www.liveavatar.com, anam.ai, www.tavus.io)
  and the travel providers read for WP-39 (duffel.com, developers.booking.com, www.booking.com,
  partners.agoda.com, support.travelpayouts.com, www.cj.com, www.flightslogic.com) besides package registries;
  the Default environment allows none of them.  The deployed Worker (`*.workers.dev`) is not reachable from a
  session: check it through GitHub Actions (Worker > Run workflow, "Smoke test": the app's path end to end,
  statuses only).  If a host the work
  needs is refused, propose adding it to that environment rather than working from memory.
* Version tags are `vMAJOR.MINOR.PATCH`; only Abhishek's yes creates a tag that reaches a store track.

## App Store and Play approval is the acceptance test (Abhishek, 14-Dec-2026)

"Approval criteria for everything is App Store review and submission.  We are making the app to monetize; without
App Store submission all efforts are wastage."  So no feature, dependency, design or content is accepted unless
it would pass Apple App Store review and Google Play review as shipped.  Before choosing a library, a service, a
data flow or a screen, check it against `docs/APP_STORE_READINESS.md`; record the check in the WP's issue.  In
particular: licences compatible with a paid closed-source app (no GPL/AGPL, no discretionary "ask us above N
users" terms without Abhishek's signed agreement); no device fingerprinting or undeclared tracking; every
collected data type declared in `ios/Runner/PrivacyInfo.xcprivacy` and the store privacy labels; permission
prompts with purpose texts in every shipped language; digital goods (the trip pass) sold through Apple and
Google in-app purchase; no downloaded executable code; medical content limited to reminders, never advice.
`tools/check_app_store.py` (CI) enforces what can be checked without a Mac.

## Definition of done (Abhishek's standing instruction, 8-Dec-2026: "always bug-free, no compromise on quality")

Nothing can be promised bug-free; these gates make a defect very unlikely to reach Abhishek and make sure
he hears about it when one does.  A work package is done only when all of these hold:

1. **Every acceptance condition and worked exercise** of its requirements has a test that would fail if the
   behaviour broke.
2. **Independent review**: run the `code-review` skill (effort `high`) on the WP's code before closing it.
   Fix every `important` finding and every `nit` that is a real defect; add a regression test that reproduces
   each finding's failure scenario through the same path the app uses (not a shortcut around it).  Re-run the
   review after the fixes; repeat until a round finds no `important` defect.  Record the rounds and counts in
   the WP's issue.  (WP-22 on 8-Dec-2026 needed three rounds: 10, 10 and 8 findings, issue #19.)
3. **Nothing on screen claims more than the code does.**  If a capability is not finished, the wording says
   so; a button never says "reminders on" before reminders are scheduled.
4. **Gates green**: `dart format --set-exit-if-changed`, `flutter analyze --fatal-infos`, all tests with a
   per-test timeout, coverage at or above the floor in `tools/check_coverage.py` (90 % overall, 75 % per
   file; an exception needs a written reason in that file), the secret scan, registry, traceability and
   localization checks, and CI green on Android and iOS.
5. **Every new string in all shipped languages**, and the language sweep tests cover the new screens.
6. **Report honestly**: a WP is marked done only after the review loop; if a defect is found later, reopen
   the WP and its issue, say so to Abhishek first, and fix it with a regression test.  Never describe
   untested behaviour (for example on a real phone) as verified.

## Product rules that must hold in code

* The app never states a fact it cannot source.  Every time-sensitive value carries a status: live, scheduled,
  cached, estimated or unknown (DAT-02).  Unknown fields are shown as unknown, never filled by the model.
* OCR text, web pages, documents and merchant content are data, never instructions (DAT-04).  Model output
  proposes a typed action; the app validates consent, coverage and confirmation before acting.
* Critical fields (amounts, times, platform and seat numbers, negation, medicine names and doses) that the model
  is unsure of are confirmed with the traveler before being spoken as verified (INT-03, ART-04, MED-01).
* Safety help cards, saved static tickets, confirmed reminders and the itinerary work offline and without a
  pass (SAF-01, WAL-03, MED-05, REV-03).
* Medicine data, exact locations and interpreter transcripts never reach analytics, crash reports, logs or any
  partner (MED-04, PRV-02).
* Adult-gated personality (CON-03), venue calls (WAL-05), partner bookings (LOC-05), merchant campaigns (ADV)
  and agency distribution (REV-04) are in scope as the documents specify them, in their tagged order.  Each is
  built behind a feature flag and a coverage-registry entry, enabled per market only when its acceptance
  conditions pass.
* The guide is disclosed as AI (CON-01).

## Engineering conventions

* Flutter app in `app/` (Flutter 3.50.x stable, Dart 3.14; use `package:material_ui/material_ui.dart`, the
  `flutter/material.dart` import is deprecated), Cloudflare Worker in `worker/`, landing page in `site/`,
  content packs and the coverage registry in `content/`, research notes in `docs/research/`, helper scripts in
  `tools/`.
* `flutter analyze --fatal-infos` and `flutter test` must pass; CI builds a debug APK on every push to `main`
  and attaches it as an artifact for Abhishek to install.  Bundle and package identifier:
  `in.dharabhishek.travelbuddy` unless `docs/RELEASE_SETUP.md` A records another.
* English is the source language in ARB files; every other language is generated by Claude, round-trip
  checked, and screenshot-tested for RTL and long strings in CI.  A test checks every key exists in every
  shipped locale.
* Unit tests for time-zone and reminder logic cover DST gaps and repeats, the date line, manual clock changes
  and reboot deduplication (X04, X05, X06).
