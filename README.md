# TravelBuddy

An Android and iPhone travel companion that speaks the traveler's language, interprets with locals, translates
what the camera sees, keeps tickets and reminders, and turns a conversation into the next useful action.
Global release: every country and language in scope, each labelled available, reviewed or verified.

Founder: Abhishek Dhar.  Repository created 6 December 2026.  No application code yet.

## What is here

| Path | Content |
|---|---|
| `docs/requirements/` | The source documents: Product Description v1.0 and Product Requirements v1.0, v1.1, v1.2 (all dated 4 December 2026). v1.2 is current: 92 requirements, 8 journeys, 69 use cases, 24 worked exercises |
| `docs/FEASIBILITY_STUDY.md` | Feasibility, market, unit economics and opinion study (6 December 2026). Read this before planning implementation |
| `docs/ZERO_COST_PLAN.md` | The solo, near-zero fixed-cost delivery plan: unavoidable costs, division of labour between Claude and Abhishek, the free stack, phases and guardrails |
| `docs/GLOBAL_COVERAGE.md` | How the global release works: the three coverage layers, day-one reach per capability, the extra human steps (EU trader status, ratings, privacy law), worldwide pricing and the build order |
| `docs/WORK_PACKAGES.md` | The work-package plan development is tracked against: phases M0, M1, M2 and P0, each WP with requirement IDs, use cases, done-when and what it needs from Abhishek |
| `docs/PROGRESS.md` | Status of every work package and the "Waiting on Abhishek" table, updated every session |
| `docs/RELEASE_SETUP.md` | The one-time steps only Abhishek can do: store consoles, API keys, the secrets each workflow needs, how builds reach the phones |
| `app/` | The Flutter application (Android and iOS) |
| `.github/workflows/` | CI (analyze, test, debug APK, iOS build), Release Android (signed bundle, Play internal), Release iOS (fastlane match, TestFlight) |
| `tools/` | Secret scan run by CI, keystore helper |
| `CLAUDE.md` | Working rules for the Claude sessions that do the work in this repository |

## Status

Phase M0 (foundation) in progress; see `docs/PROGRESS.md`.  Solo founder, all work done by Claude cloud
sessions in this repository, fixed cost held near zero (both developer accounts exist).  No Mac: every build
comes from GitHub Actions and reaches the Android phone as an APK artifact and the iPhone through TestFlight.
iOS and Android together, all store countries, with coverage labels.  Requirements v1.2 is the specification
of record in full.

## Working notes

* Requirement IDs (ACC, CON, INT, DAT, TRP, UX, WAL, LOC, SAF, MED, REV, ADV, GLB, PRV, NFR, ART) and use-case
  IDs (UC-01 to UC-69) come from Requirements v1.2 and should be used in issues and commits.
* The study is a snapshot of public figures found on 6 December 2026.  Re-check prices and visitor numbers
  before quoting them anywhere.
