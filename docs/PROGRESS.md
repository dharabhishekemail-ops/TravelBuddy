# Progress

Updated at the end of every session and pushed.  One line per work package; the newest note wins.
Status values: `todo`, `in progress`, `blocked (who, what)`, `done (date)`.

| WP | Title | Status | Last note |
|---|---|---|---|
| WP-00 | Repository, documents, plans | done (6-Dec-2026) | Study, zero-cost plan, global coverage plan, CLAUDE.md pushed |
| WP-01 | Flutter scaffold and CI | in progress | 6-Dec-2026: CI green on main (run 47660200601): analyze, 3 tests, debug APK artifact 75 MB, iOS no-codesign build on macOS in 4 min. Remaining: Abhishek installs the APK on the Android phone and confirms it opens |
| WP-02 | Release pipeline | blocked (Abhishek, secrets in RELEASE_SETUP.md B and C) | 6-Dec-2026: workflows parse and are tag-only; fastlane match lanes written; upload keystore generated in the session scratch area and handed over in chat (not in git). First `v0.1.0` tag after the secrets are set; the iOS lane is unverified until then |
| WP-03 | Backend scaffold | todo | Needs Cloudflare account and token (RELEASE_SETUP.md D) |
| WP-04 | Coverage registry v1 | done (6-Dec-2026) | `content/registry/`: 250 countries and territories (ISO 3166-1, UN M49), 172 languages, 244 emergency records (Wikipedia, sourced-unreviewed), 172 App Store and 145 Play registration markets, IANA zones, currencies; `build_registry.py`, `validate_registry.py` and `check_traceability.py` run in CI; coverage screen and card in the app with layer labels; Worker refresh waits for WP-03 |
| WP-05 | Localization pipeline | done (7-Dec-2026) | 18 interface languages (ar, bn, de, en, es, fr, hi, id, it, ja, ko, pt-BR, ru, th, tr, vi, zh-Hans, zh-Hant) x 78 strings via Flutter gen-l10n; English source with translator notes; 17 translated by Claude and marked machine-translated (the app says so in Settings); `tools/l10n/l10n.py` checks keys, placeholders, untranslated English, manifest and generated code in CI; review sheet per language in `content/l10n/review/` for native speakers; sweep test renders every screen in every language at 320 pt and large text with no overflow, Arabic right to left. Not yet: localized country names on the coverage list (English today), store-listing locales (moved to WP-27) |
| WP-06 | App shell, navigation, accessibility | in progress | 7-Dec-2026: five-tab shell (Companion, Trip, Wallet, Help, More) with Interpreter, Pass, Settings and Coverage pages; Settings for app language (follows the phone, traditional Chinese for TW/HK/MO), light/dark, text size up to 200 % on top of the phone's, reduce motion, data attribution and licences; emergency numbers two taps from Help with a dial button (number filled in, traveler presses call). Remaining: TalkBack and VoiceOver pass on the phones (UC-53 smoke path, needs Abhishek) |
| WP-10 | Account and trip | done (7-Dec-2026) | Trips and travelers stored on the phone (`lib/trips/`): a trip needs only a destination; place, dates, travelers, guide reply language and local interpreter language optional and independent of the app language (ACC-01, ACC-02); dates are calendar dates, never shifted by time zones; restart restores trips, travelers and the active trip, unreadable data is set aside not lost (ACC-04); same-name travelers must differ by a label, similar trip titles are made distinct, overlapping dates are flagged, the active trip changes only on an explicit tap (ACC-05); first-run welcome screen; Companion shows the active trip. 14 new tests incl. UC-01 end to end; language sweep covers the new screens. Later: entry by voice (WP-11), account recovery and sync (WP-24), shared-device access and encrypted storage (WP-23) |
| WP-11 | Conversation | todo | Needs Gemini key in Worker (RELEASE_SETUP.md E) |
| WP-12 | Avatar | todo | |
| WP-13 | Interpreter | todo | |
| WP-14 | Context and provenance | done (8-Dec-2026) | `lib/core/`: every fact is a `Sourced` value with status (live, scheduled, cached, estimated, unknown), source and times; an expired live value is never shown as live (DAT-02); source hierarchy per fact category, model guesses never answer rail or emergency facts (DAT-03, NFR-02); fields a provider does not supply stay unknown with the reason (DAT-06); typed actions behind a gate: content text causes zero actions, model proposals of consequential actions need a single-use, short-lived confirmation for that exact action, checkout only to approved https sellers (DAT-04, UC-15, UC-31); fact cache with bounded retries and offline last-known values (DAT-05); same-name places resolve by ticket code or one clarification (DAT-01); urgency arbiter puts safety and itinerary first and drops offers and stories that do not fit the time, need opt-in, reach a minor or clash with a safety event (DAT-07, ADV-02, LOC-03); status label widget in 18 languages. 23 tests incl. worked exercises X01, X03, X22, X23. Wiring into real feeds and the conversation follows in WP-11 and WP-15 |
| WP-15 | Trip and navigation | todo | Needs Maps key (RELEASE_SETUP.md E) |
| WP-16 | Props and reminders | todo | |
| WP-17 | Wallet | todo | |
| WP-18 | Artifact translation | todo | |
| WP-19 | Purchase handoff | todo | |
| WP-20 | Local knowledge | todo | |
| WP-21 | Safety | todo | |
| WP-22 | Medication | done in code (13-Dec-2026); phone check pending | Independent review loop closed: rounds 1-14 found 10, 10, 8, 9, 9, 8, 7, 6, 6, 9, 9, 6, 1 and 3 defects; round 14 found no important defect. Every finding has a regression test (229 tests, coverage 94.3 %). Rounds 12-14 ran in this session's own context (the review tool stopped running separately), so they are less independent than rounds 1-11. Not verified on a real phone: that a reminder rings on time on the Android phone and the iPhone 17, survives a restart, and that Snooze rings again (see Waiting on Abhishek). Issue #19 |
| WP-23 | Privacy and accessibility | todo | |
| WP-24 | Revenue | todo | |
| WP-25 | Merchant campaigns | todo | |
| WP-26 | Quality and operations | todo | |
| WP-27 | Store release 1.0 | todo | |
| WP-28 | Human-like guide and contextual camera help (v1.3) | in progress (14-Dec-2026) | Guide preview built (option B path): the phone's own text-to-speech speaks a greeting in the app language (region voices for Chinese, honest English or captions-only fallback), the mouth follows the spoken words (Latin and Japanese kana by sound), the face blinks and rests with reduced motion or when hidden, captions underline the word being spoken. 14-Dec: the realistic guide is in the app - an original AI-made woman (Gemini, AI Studio, free tier) in 7 pictures (rest, five mouth shapes, blink), all from one portrait so only the mouth or eyes change (checked by pixel overlay); she replaces the drawn placeholder on Today and in the guide; record in docs/design/GUIDE_PORTRAIT_RECORD.md. Later on 14-Dec: she is named Lina (written in each language's script; greeting and labels in 18 languages; the button says "Meet Lina" until she can converse). Abhishek's rule added as HUM-03 (everything by conversation, the screen agrees: one set of actions) and HUM-04 (a personal guide), UC-82/83; design note docs/design/LINA_CONVERSATION.md; 11 screens on the design canvas, page "Lina · talk to do anything". Then the shared actions layer (HUM-03): 23 actions used by every screen and, later, by Lina, with look/change/commit levels, her commit requests prepared for a tap (DAT-04 gate), Undo on her changes, AI tool declarations generated from the same specs, and tests that scan the code so no screen changes data any other way. Review loop: rounds 1-3 found 7, 5 and 4 findings (2, 1 and 0 important), all important fixed with tests; the loop closed at round 3 (380 tests, coverage 95.1 %). 15-Dec: "Lina and you" (HUM-04): her name, what she calls you, her tone and what she remembers, on the phone only, editable and erasable, through the same actions; her greeting uses your name. Next: the presenter; conversation itself waits for WP-11. Review loop: rounds 1-3 found 6, 5 and 3 important defects; rounds 4-14 (14-Dec, with the child-card editor) found 8, 9, 7, 6, 6, 3, 5, 3, 5, 7 and 4 findings, all fixed or decided with regression tests (349 tests, coverage 94.9 %). Most were in one place: the phone's speech engine reports start/end events without saying which utterance they belong to, so stopping one sentence and starting the next had to be made safe. Final design: new words wait (up to 0.8 s) for the old words' end, then go ahead. Known limit (decided, round 14): an engine that reports that end later than 0.8 s can end the next sentence's caption early; it can never leave the screen stuck or drop speech. Loop not yet closed: round 14 still had important findings, so round 15 is next. Conversation itself waits for WP-11 (Gemini key) |
| WP-29 | UX quality bar (v1.3) | in progress (14-Dec-2026) | Direction B is in the app: dark theme by default, Inter and Plus Jakarta Sans bundled (OFL), tab bar Today / Trips / Meet your guide / Wallet / Help with More behind the gear, Today as home leading with the active trip. Screens rendered with real fonts and checked by eye. Still to restyle: Trips, Wallet, Help, More, medicine and child-card screens to the canvas designs. App Store readiness check in CI |
| WP-36 | Solo and women's safety (v1.3) | todo | Added 8-Dec-2026 |
| WP-37 | Children's safety (v1.3) | in progress: KID-01 done in code (13-Dec-2026) | KID-01 child card (see 13-Dec). 14-Dec: photos stored by file name, so an iOS app update cannot orphan or sweep them; photos in a pending change are protected from the start-up sweep. Later on 14-Dec (review rounds 4-14): the card is never shared without its photo (missing or unreadable photo refuses with a message); the photo folder lookup is retried; the editor shows progress and keeps back waiting while a card is stored or a confirmed delete waits for a photo copy; photos picked and not saved are always deleted. Not verified on a real phone. KID-02 meeting points and KID-03 family services not started |
| WP-30 | Global modes and cross-border | todo | |
| WP-31 | Long sessions and premium voice | todo | |
| WP-32 | Trusted contacts and families | todo | |
| WP-33 | Partner bookings and venue calls | todo | |
| WP-34 | Agency distribution | todo | |
| WP-35 | Destination pack process | todo | |
| WP-38 | Group travel (v1.3) | todo | Added 8-Dec-2026 |
| WP-P1 | Landing page | todo | |
| WP-P2 | Interview script | todo | |
| WP-P3 | Concierge playbook | todo | |

## Waiting on Abhishek

Decision of 6-Dec-2026: the setup below is deferred.  Development continues on everything that needs no
secrets (WP-04, WP-05, WP-06, WP-10, and the offline parts of later WPs); debug APKs keep coming from CI.
Latest sensible dates: Cloudflare and Google Cloud before WP-03 and WP-11 start (about two weeks);
Apple before WP-16 (iOS notification and background behaviour must be tested on the iPhone);
Play Console account early enough for its 14-day closed test before the planned store release.

| Item | Where described | Unblocks |
|---|---|---|
| Install the debug APK from the latest CI run on the Android phone and confirm it opens; then try a trip (Help tab, More > Settings > App language) | RELEASE_SETUP.md, "How to get a build onto your phones" | WP-01 done, WP-06 phone check |
| Turn on TalkBack on the Android phone and walk Welcome > New trip > Help > emergency numbers; say what was hard | - | WP-06 done (UC-53 smoke path) |
| Ask a Bengali speaker (and any other native speakers you know) to fill in their review sheet | `content/l10n/review/<language>.csv` | GLB-02 reviewed layer for that language |
| Android secrets (4) from the generated keystore; Play Console app | RELEASE_SETUP.md B | WP-02 Android |
| App ID, App Store Connect app, API key, Team ID, `travelbuddy-certs` repo, PAT, match passphrase (8 secrets) | RELEASE_SETUP.md C | WP-02 iOS, TestFlight on the iPhone 17 |
| Cloudflare account and token | RELEASE_SETUP.md D | WP-03 |
| Google Cloud project, budget, keys | RELEASE_SETUP.md E | WP-11, WP-15 |
| Guide face: reverse image search of app/assets/guide/guide1/rest.jpg (Google Lens or tineye.com: no close match to a real person), and keep a screenshot of AI Studio (model, date) and of the terms you accepted | docs/design/GUIDE_PORTRAIT_RECORD.md | before the first store release |
| Later: rate 30 guide exchanges in Bengali and Japanese for natural, friendly tone (about 30 minutes) | WP-28 when it starts | HUM-01 acceptance |
| Phone check of medicine reminders (about 15 minutes, after installing the latest APK, and on the iPhone once TestFlight works): add a plan for 3 minutes from now, confirm it, lock the phone; check it rings, tap Snooze, check it rings again 10 minutes later; restart the phone and check the next one still comes | WP-22 | WP-22 verified on real phones |
| Phone check of the new look and the guide (10 minutes, latest APK / TestFlight): open the app (Today should be home, dark), tap the round middle button and 'Hear your guide'; on the iPhone also with the silent switch on (it should still speak); try the app in Japanese and Bengali if your phone has those voices; with music playing, tap Hear then Stop: the music should come back to full volume; tap Hear twice quickly: one sentence, no stuck Stop button; child card: add a photo, Share - the shared picture must show the photo | WP-28, WP-29 | Real-phone confirmation of speech, lip-sync timing and the dark design |
| Later, when WP-36 starts: approve the SMS provider and a monthly spending cap (figures will be given then). Channels already decided on 9-Dec-2026: in-app push if the contact has the app, e-mail and SMS if configured | v1.3 addendum SOL-01 | SMS in WP-36 |
