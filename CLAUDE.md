# TravelBuddy - notes for a Claude session working from this repository

TravelBuddy is Abhishek Dhar's Android and iPhone travel companion: a guide that chats, interprets both ways,
translates what the camera sees, keeps tickets and reminders, and sells a 10-day trip pass.  Pilot: English and
Bengali travelers using Japanese in Japan.  Read `docs/FEASIBILITY_STUDY.md` and `docs/ZERO_COST_PLAN.md`
before doing anything; the requirements are `docs/requirements/TravelBuddy_Product_Requirements_v1_2.pdf`.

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
* Android first.  iOS only after Abhishek has paid the Apple fee and said so.
* Every requirement ID (ACC, CON, INT, DAT, TRP, UX, WAL, LOC, SAF, MED, REV, ADV, GLB, PRV, NFR, ART) and use
  case (UC-01 to UC-69) is from Requirements v1.2.  Name them in commits, issues and tests.  Do not add a
  requirement that is not in v1.2 or asked for by a paying traveler; the scope is frozen to the MVP of
  `docs/FEASIBILITY_STUDY.md` section 5.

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
* No adult or flirtation mode, no AI phone calls, no merchant portal, no venue booking in the MVP.
* The guide is disclosed as AI (CON-01).

## Engineering conventions (to be filled in as the stack lands)

* Flutter app in `app/`, Cloudflare Worker in `worker/`, landing page in `site/`, content packs in `content/`,
  research notes in `docs/research/`.
* `flutter analyze` and `flutter test` must pass; CI builds a debug APK on every push to `main` and attaches it
  as an artifact for Abhishek to install.
* Bengali and Japanese strings live in ARB files; a test checks every key exists in all three languages.
* Unit tests for time-zone and reminder logic cover DST gaps and repeats, the date line, manual clock changes
  and reboot deduplication (X04, X05, X06).
