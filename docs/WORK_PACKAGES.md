# TravelBuddy - work package plan

The plan that development is tracked against.  One work package (WP) is a unit of work that a Claude session
can finish and push in one to three sittings, with a verifiable "done when".  Every WP names the Requirements
v1.2 IDs (and v1.3 addendum IDs) it implements and the use cases that test it, so coverage against the specification can be counted.
Status lives in `PROGRESS.md` (updated and pushed at the end of every session) and in the GitHub issue of the
same WP number (one issue per WP, milestone per phase).

Rules: the specification of record is Requirements v1.2 in full.  Phases follow its PILOT, BOTH and SCALE tags
and its four ship-decision steps.  Fixed cost near zero, cheapest implementation first, gaps recorded in the
coverage registry.  Global from day one: nothing is hard-coded to a destination or a language.

Effort is in sessions (one session is a working sitting of a Claude cloud session, two to four hours of its
time).  It is an estimate for sequencing, not a commitment.

## Phase M0 - Foundation (in progress)

| WP | Title | Requirements | Deliverables | Done when | Needs from Abhishek | Est. |
|---|---|---|---|---|---|---|
| WP-00 | Repository, source documents, studies, plans | - | `docs/`, `CLAUDE.md`, `README.md` | Pushed | Decision to proceed (given) | done |
| WP-01 | Flutter scaffold and CI | NFR-03, NFR-05 | `app/` for Android and iOS, `ci.yml` (analyze, test, debug APK artifact, iOS no-codesign build), secret scan | CI green on main; APK artifact installs on the Android phone | Install and confirm | 1 |
| WP-02 | Release pipeline | NFR-05, REV-02 | `release-android.yml` (signed AAB/APK, optional Play upload), `release-ios.yml` + fastlane match (signed IPA to TestFlight), `RELEASE_SETUP.md` | A `v0.1.0` tag produces a Play internal build and a TestFlight build on the iPhone 17 | Secrets in `RELEASE_SETUP.md` B and C | 1 plus waiting |
| WP-03 | Backend scaffold | PRV-03, NFR-04, NFR-05 | Cloudflare Worker in `worker/`: health, config fetch, typed action schema, deploy workflow, secrets layout, budget guard | Worker deployed from Actions; app reads remote config | Cloudflare account and token (`RELEASE_SETUP.md` D) | 1 |
| WP-04 | Coverage registry v1 | GLB-01, GLB-03, GLB-04, GLB-05, SAF-01 data, DAT-06 | `content/registry/`: every country and territory (UN M49, ISO 3166), languages (BCP 47), store markets, emergency numbers with source and date, time zones, currencies, on-device speech and OCR support, transit availability, layer (available / reviewed / verified) | Registry validates in CI; app shows a destination's coverage card; served from the Worker without a release | - | 2 |
| WP-05 | Localization pipeline | GLB-02, PRV-04 | English ARB source, generation of every target locale by Claude with round-trip check, RTL and long-string screenshot tests, reviewer sheet per language, store-listing locale generator | CI fails on a missing key; Arabic and Bengali screenshots pass review | - | 2 |
| WP-06 | App shell, navigation, theme, accessibility baseline | UX-01, UX-02, PRV-04, CON-04 (reduced motion) | The eight screens as real routes, cards over the companion, large text, reduced motion, TalkBack and VoiceOver labels, dark mode | UC-53 smoke path passes with TalkBack on the Android phone | Test on both phones | 2 |

## Phase M1 - PILOT (ship-decision step 1: demonstrate the full journey; step 2: run the paid pilot)

| WP | Title | Requirements | Use cases | Done when | Needs from Abhishek | Est. |
|---|---|---|---|---|---|---|
| WP-10 | Account, trip creation, preferences, resume, multi-traveler | ACC-01..05 | UC-01, UC-02, UC-04, UC-25 | Trip persists across restart; two passengers and two trips resolved explicitly | - | 2 |
| WP-11 | Conversation: text and voice, on-device STT and TTS, Worker to model, interrupt, captions, context | CON-02, CON-05, NFR-01 | UC-06, UC-21 | Interrupt a joke, get the next train card; works with mic denied | Approved 21-Dec-2026: natural live voice (Gemini Live, paid tier, monthly cap; `docs/research/WP11_COSTS.md`); key in the Worker, the phone gets a short-lived token (`RELEASE_SETUP.md` D, E) | 3 |
| WP-12 | Avatar: Rive guide, speech-driven motion, appearance and voice options, tone settings, AI disclosure, age-appropriate defaults | CON-01, CON-03, CON-04 | UC-05, UC-06, UC-07 | Motion in sync with speech; reduced-motion path; adult option gated and off by default | - | 2 |
| WP-13 | Interpreter mode: bidirectional turns, labels, press-to-speak, repair of uncertain critical details, noise handling, consent and text fallback | INT-01..05 | UC-09, UC-11, UC-12, UC-32 | Reviewer sheet for EN/BN/JA passes; amount ambiguity triggers a repeat (X07) | Native-speaker review of the sheet | 3 |
| WP-14 | Context and provenance engine: task-aware retrieval, source status, source hierarchy, untrusted text, cache and fallback, per-task evidence | DAT-01..07 | UC-13, UC-14, UC-15, UC-16, UC-63 | Every time-sensitive value carries a status; injected instructions in OCR cause zero actions (UC-15) | - | 3 |
| WP-15 | Trip and navigation: Google Routes, legs, boarding and arrival, disruption, connection risk, replan once | TRP-01..04, TRP-06, TRP-07 | UC-17, UC-18, UC-20, UC-60, UC-61 | X21 and X02 pass; two similar station names handled | Maps key (`RELEASE_SETUP.md` E) | 3 |
| WP-16 | Props and reminders: map, ticket, whiteboard, checklist cards; alert scheduling, dedupe and revision; audio controls; background limits | UX-01..06 | UC-26, UC-27, UC-62 | X02, X06 pass; one alert under lock, reboot and duplicate events | Test on both phones | 3 |
| WP-17 | Wallet: import, ML Kit OCR, explain and retrieve by voice, offline static credential, lifecycle, right-item retrieval | WAL-01, WAL-02, WAL-03, WAL-06, WAL-07 | UC-22, UC-23, UC-25, UC-58, UC-59 | X09, X20 pass in airplane mode | Sample tickets and PDFs | 3 |
| WP-18 | Artifact translation: live camera overlay, freeze and tap, screenshot and PDF, structure preserved, uncertain fields, originals and codes intact, capture consent | ART-01..06 | UC-55, UC-56, UC-57, UC-69 | X19 passes; QR stays scannable after translation toggle | Signage photos | 3 |
| WP-19 | Purchase and reservation handoff | WAL-04 | UC-24, UC-31 | Link opened, pending, confirmed are distinct; replayed callback does not mint a ticket | - | 1 |
| WP-20 | Local knowledge and discovery: identify place, stories with labels, venue and schedule respect, practical services | LOC-01..04 | UC-13, UC-28, UC-29, UC-64 | Closed museum not recommended as open; story yields to boarding (X22) | - | 2 |
| WP-21 | Safety: offline help card and dialer, common-problem checklists, sourced warnings, minor protections | SAF-01, SAF-02, SAF-03, SAF-05 | UC-35, UC-36, UC-37, UC-07 | X10 passes offline; help reachable without a pass | Reviewer check of emergency copy per language | 2 |
| WP-22 | Medication routines: capture and confirm, time-zone preview, offline delivery and log, privacy, fallback | MED-01..05 | UC-39, UC-40, UC-41, UC-42 | X04, X05, X06, X11 pass; dismissal never equals taken | - | 2 |
| WP-23 | Privacy and accessibility: consent dashboard, retention and deletion, encryption at rest, isolation, accessible paths, regional approval checklist | PRV-01..05 | UC-03, UC-43, UC-53 | Deleting a trip clears copies; TalkBack and VoiceOver pass on key journeys | Publish privacy policy | 2 |
| WP-24 | Revenue: first-hour trial, two-price pass test, store purchase and entitlement, usage meter and essential fallback, unit-economics export | REV-01, REV-02, REV-03, REV-05, CON-06 | UC-44, UC-45, UC-46, UC-54 | X14 passes; Play and App Store sandbox purchases restore once; usage CSV reconciles | Store products configured, sandbox testers | 3 |
| WP-25 | Merchant campaigns: portal, eligibility, disclosure, redemption and reconciliation, safeguards, recheck and outcomes | ADV-01..07 | UC-48, UC-49, UC-50, UC-65, UC-66, UC-67, UC-68 | X01, X15, X16, X23, X24 pass with fixture merchants | - | 3 |
| WP-26 | Quality and operations: latency and crash metrics, outage injection, feature flags and per-destination rollback, prompt and content versioning | NFR-01..05 | UC-16, UC-52, UC-54 | Fault injection suite green; a feed can be paused per market from the Worker | - | 2 |
| WP-27 | Store release 1.0 worldwide: listings in every supported locale, ratings, data safety, EU trader fields, privacy policy, Play closed test, TestFlight external, production | GLB-05, PRV-05 | UC-51 | Live in all approved countries on both stores | Console steps in `RELEASE_SETUP.md` B, C, F; 12 testers for 14 days | 2 plus review time |
| WP-28 | Human-like guide: written persona per language, conversation memory within the trip, situation-aware tone; contextual camera help combining frame, location, trip and reviewed knowledge, with one clarification instead of a guess; everything by conversation with the screen in agreement (one set of actions); a personal guide, Lina | HUM-01..04 | UC-70, UC-71, UC-82, UC-83 | Blind rating 4/5 or better on 30 exchanges per reviewed language; recorded station, airport, museum and street scenes answered or clarified, never invented | Rate the Bengali and Japanese exchanges | 3 |
| WP-29 | UX quality bar: `docs/UX_QUALITY_BAR.md`, CI screenshot and accessibility checks for every screen and language, designed empty / loading / offline / error states, usability test kit | UXQ-01 | UC-72 | CI checks green; five-person usability test per pilot language at 90 % task success, every issue fixed or decided | Recruit five testers per language | 2 plus each screen |
| WP-36 | Solo and women's safety: check-in timer, arrival briefing, "is this normal?" check, sourced way back, discreet SOS with fake call, ride record, local norms for women | SOL-01, SOL-02, SOL-03, SOL-04, WSF-01, WSF-02, WSF-03 | UC-73, UC-74, UC-75, UC-76, UC-77 | Missed check-in alerts once, offline distinct; no screen calls anything safe; SOS never dials by itself and sharing expires | Approve the SMS provider and monthly cap (channels decided 9-Dec-2026: app push, e-mail, SMS if configured) | 3 |
| WP-37 | Children's safety: offline child card in local language, meeting points, family-friendly services | KID-01, KID-02, KID-03 | UC-78, UC-79 | Child card offline in every language, never in analytics; stroller route flags stairs | - | 2 |

## Phase M2 - BOTH and SCALE (ship-decision step 3: transport and partner depth; step 4: expand coverage)

| WP | Title | Requirements | Use cases | Done when | Needs from Abhishek | Est. |
|---|---|---|---|---|---|---|
| WP-30 | Global modes and cross-border: air, bus, ferry, multi-city, date line, currency per leg, growth sequencing | TRP-05, GLB-06, DAT-06 | UC-19, UC-10 | X04 across a border; unsupported leg has a stated fallback | - | 2 |
| WP-31 | Long sessions and voice allowance; premium cloud voice as a paid add-on | CON-06, REV-03 | UC-08, UC-46 | Meter agrees with billed usage; add-on purchasable | Decision on add-on price | 2 |
| WP-32 | Trusted contacts and families: time-limited sharing, check-ins, guardian flows | SAF-04, SAF-05 | UC-38 | Sharing expires; offline distinguishable from missed check-in | Regional consent review | 2 |
| WP-33 | Partner availability, bookings and venue calls | LOC-05, WAL-05 | UC-30, UC-33, UC-34 | X13 passes against a partner sandbox | Partner contracts | 3 |
| WP-34 | Agency distribution: contracts, activation, reporting, reconciliation | REV-04 | UC-47 | One activation per traveler; agency sees aggregate only | Agency agreement | 2 |
| WP-35 | Destination pack process: reviewer workflow, freshness reviews, moving destinations from available to reviewed to verified | GLB-04, LOC-02 curated | UC-51, UC-52 | First five destinations reviewed with named reviewers and dates | Native-speaker reviewers | ongoing |
| WP-38 | Group travel: shared itinerary with explicit conflicts, shared costs in any currency, where-is-everyone and regroup, group votes | GRP-01, GRP-02, GRP-03, GRP-04 | UC-80, UC-81 | Conflicting edits prompt; mixed-currency ledger reconciles exactly; sharing expires and offline members show last seen | Decision if sync outgrows the free tier | 3 |
| WP-39 | Lina as travel agent: trip brief by conversation, a plan with visible reasoning and budget breakdown, options and choice, booking (in-app where the provider allows, hand-off otherwise), after-booking care, honest ranking; offers catalogue added without app releases (v1.4) | AGT-01, AGT-02, AGT-03, AGT-04, AGT-05, AGT-06, OFR-01, OFR-02 | UC-84, UC-85, UC-86, UC-87 | UC-84 end to end against provider sandboxes (flights: Duffel test mode; stays: a partner sandbox or hand-off); an offer added to the catalogue appears without an app release and is re-checked at booking | Provider partnerships and per-booking fees; travel-seller rules per country | 6 |

## Phase P0 - Demand test (parallel with M0, costs nothing)

| WP | Title | Deliverables | Done when | Needs from Abhishek | Est. |
|---|---|---|---|---|---|
| WP-P1 | Landing page with pre-order interest, English and Bengali, on GitHub Pages | `site/` | Live at the github.io address; interest counted in the Worker or a form | Post it in travel communities | 1 |
| WP-P2 | Interview script and research notes | `docs/research/INTERVIEW_SCRIPT.md`, notes per interview | 10 to 20 interviews recorded | Hold the interviews | 1 |
| WP-P3 | Concierge playbook and transcript analysis | `docs/research/CONCIERGE_PLAYBOOK.md`, analysis | 3 to 10 trips run and analysed | Run the trips over WhatsApp | 1 plus analysis |

## Traceability

Every requirement of v1.2 maps to at least one WP above.  Count: ACC 5 (WP-10), CON 6 (WP-11, WP-12, WP-31),
INT 5 (WP-13), DAT 7 (WP-14, WP-30), TRP 7 (WP-15, WP-30), UX 6 (WP-06, WP-16), WAL 7 (WP-17, WP-19, WP-33),
LOC 5 (WP-20, WP-33), SAF 5 (WP-21, WP-32), MED 5 (WP-22), REV 5 (WP-24, WP-31, WP-34), ADV 7 (WP-25),
GLB 6 (WP-04, WP-05, WP-27, WP-30, WP-35), PRV 5 (WP-23, WP-27), NFR 5 (WP-01, WP-02, WP-03, WP-26),
ART 6 (WP-18).  Total 92.  Addendum v1.3 (approved 8-Dec-2026, `requirements/TravelBuddy_Requirements_v1_3_Addendum.md`): HUM 4 (WP-28; HUM-03 and HUM-04 added 14-Dec-2026), UXQ 1 (WP-29),
SOL 4 and WSF 3 (WP-36), KID 3 (WP-37), GRP 4 (WP-38); v1.4: AGT 6 and OFR 2 (WP-39).  Total 119.  A CI check (`tools/check_traceability.py`, WP-04) will keep this count honest.

## Order of execution

M0 in order WP-01, WP-02, WP-03, WP-04, WP-05, WP-06, with WP-P1 to WP-P3 interleaved as Abhishek's time
allows.  M1 roughly in the order listed; WP-14 (provenance) comes before WP-15 to WP-20 because they all depend
on it, and WP-24 (revenue) before WP-27.  M2 after the paid pilot has numbers.
