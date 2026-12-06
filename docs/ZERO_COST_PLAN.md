# TravelBuddy - the solo, near-zero-cost plan

Written 6 December 2026 after Abhishek's constraints: no team, Claude does all the work, operating and
capital cost as close to zero as possible.  This replaces the cash figures in section 4 of the feasibility
study, which assumed commissioned art, field trips and paid reviewers.  It does not change the market verdict.

Amended the same day: Abhishek already holds an Apple Developer account, so iOS ships with Android at launch,
and the release is global from day one rather than a Japan pilot.  `GLOBAL_COVERAGE.md` describes how.  The
"Android first" and "Japan only" lines below are struck through where they no longer apply.

## 1. What the constraint changes

The study said INR 15 to 30 lakh before revenue.  Almost all of that was optional: commissioned avatar art, two
Japan field trips, a paid bilingual reviewer, paid acquisition and legal fees.  Removing them leaves a product
whose fixed cost is two developer accounts and whose variable cost is paid per trip out of the pass itself.

| Cost | Amount | When | Avoidable? |
|---|---|---|---|
| Google Play developer account | USD 25 one time (about INR 2,100) | Before the first closed test | No, for Android |
| Apple Developer Program | USD 99 a year (about INR 8,500) | Already paid; renews yearly | Already in place, so iOS ships at launch |
| Test phones | INR 0 | Your own Android and iPhone; iOS builds come from CI | Yes |
| Domain name | INR 0 | Use github.io and workers.dev addresses | Yes |
| Everything else listed in section 3 | INR 0 fixed | | |
| AI, maps and speech per paid trip | INR 65 to 150 per trip, variable | After the traveler has paid | Capped by hard quotas so it can never exceed revenue |

Year-one fixed cost: about INR 2,100 (the Play fee; the Apple renewal is a cost you already carry).  The
downside of the whole venture becomes your time, not your savings.  That changes the decision from "is this worth INR 20 lakh" to "is this
worth six to nine months of evenings", which is a much easier yes.

The one cost that cannot be made zero is the AI usage of paying travelers.  Gemini's free tier is for
development only: its daily request limits are small and have been cut without notice, and Google uses
free-tier prompts to improve its models, which is unacceptable for a traveler's tickets, medicines and a
stranger's speech.  Production calls go through a paid key with a monthly budget cap and per-user quotas.  At
INR 65 to 150 per trip against INR 360 to 540 net per pass, every paid trip pays its own AI bill.  The only cash
exposure is the float between a traveler's trip and the store's monthly payout, a few thousand rupees at pilot
volume, which the budget cap bounds.

## 2. Division of labour

**Claude (cloud sessions working in this repository) does:** architecture, all code, tests, CI, the landing
page, the offline help content, the Bengali and Japanese UI strings and their first-pass review, store listing
text and screenshots, the privacy policy and terms drafts, the interview script and concierge playbook, the
Play closed-test plan, release notes, and every analysis.  The same working model as AutoBot: all changes land
here, the human side only executes and observes.

**Abhishek does only what needs a human or a legal identity:**

1. Create the Google Play developer account, pass identity verification and pay USD 25.  Later, if iOS goes
   ahead, the Apple Developer Program.
2. Create a Google Cloud project with a Gemini API key and Google Maps Platform key, set the budget cap and
   quotas I specify, and a Cloudflare account.  Put the keys in GitHub Actions secrets, never in the repository.
3. Accept store agreements, enter payout bank and tax details, respond to store review emails.
4. Install test builds on your phone from the Actions artifacts and run the test checklist I write; send me the
   logs and screenshots the app exports.
5. Recruit the twelve testers Google Play requires for a new personal account's 14-day closed test (family,
   friends, agency staff).
6. Hold the interviews and agency conversations from my script and paste the notes into `docs/research/`.
7. Record or collect real-world Japanese audio and signage photos (your own trip, friends, or public-domain
   material) for the test fixtures.  I cannot stand in a Japanese station.
8. Approve each release to the store.

## 3. Zero-cost stack

Every item is free at pilot volume and needs no credit card unless noted.

| Need | Choice | Why |
|---|---|---|
| App framework | Flutter | One codebase for Android and iOS, free, strong plugins for speech, camera, billing and notifications; I can build and test Android on Linux in CI |
| Speech recognition | On-device (Android SpeechRecognizer, Apple Speech) via `speech_to_text`; cloud audio to Gemini only in interpreter mode | Free, offline, no data leaves the phone for the traveler's own commands |
| Speech synthesis | On-device via `flutter_tts` (Bengali and Japanese voices exist on both platforms); cloud TTS only if a device lacks a Japanese voice | Free |
| Understanding, translation, document explanation | Gemini Flash family through a server endpoint; free tier during development, paid key with cap in production | Cheapest multimodal model with Bengali and Japanese; one API for text, image and audio |
| Camera and image OCR | Google ML Kit text recognition on device (Japanese script supported) | Free, offline; Gemini only for layout and meaning |
| Transit routing and places | Google Routes and Places APIs within their monthly free caps (10,000 Routes Essentials, 5,000 Places Pro), quotas set so the account cannot bill | Best Japan coverage; zero at pilot volume |
| Map display | Google Maps SDK for Android and iOS (dynamic maps have a free cap) or `flutter_map` with OpenStreetMap tiles as the no-key fallback | Free |
| Backend | Cloudflare Workers (100,000 requests a day free) with Workers KV or D1 for entitlements and usage meters | Free, no card, keeps API keys off the phone, verifies store receipts |
| Database on the phone | SQLite via `drift` or `sqflite`, encrypted with `sqlcipher` for wallet and medicines | Free, offline first |
| In-app purchase | Play Billing and StoreKit 2 directly through `in_app_purchase`; receipt verification in the Worker | Free; RevenueCat is also free under USD 2,500 a month if we want its dashboards |
| Notifications and reminders | `flutter_local_notifications`, scheduled on device | Free, works offline |
| Avatar | A static illustrated guide with idle and mouth motion in Rive (free tier); artwork generated with an image model under terms that allow commercial use, or a licensed CC0 illustration | No commissioned art; replaceable later |
| Offline help content | Markdown and JSON packs in the repository, written by me from official sources | Free |
| Landing page and pre-orders | GitHub Pages site in Bengali and English; pre-order interest captured by a Worker, or a Google Form | Free |
| CI and builds | GitHub Actions: Linux runners for analyze, test and Android APK on every push (2,000 free minutes a month); macOS runner only when iOS starts, within the free allowance (macOS minutes cost about ten times Linux, so roughly 200 a month, enough for eight to ten iOS builds), with Codemagic's free tier as a second option | Free |
| Crash reporting and analytics | Firebase Crashlytics and Analytics on the free Spark plan, or none at first | Free; we do not use Cloud Functions, which need a card |
| Secrets | GitHub Actions secrets and Cloudflare Worker secrets | Free |

Things we deliberately do not use because they cost money or need a card on file: Firebase Cloud Functions,
managed speech-to-speech APIs for ordinary chat (OpenAI Realtime, Gemini Live) except as a measured experiment,
commissioned art, paid ads, paid translation review, a custom domain.

None of this removes a requirement.  Requirements v1.2 is the specification of record in full; this plan only
chooses the cheapest implementation of each requirement and the order (PILOT, BOTH, SCALE) the document itself
sets.  Where the free implementation falls short of an acceptance condition, the gap is recorded in the coverage
registry and the requirement stays open.

## 4. What the free architecture gives up

Be honest about the trade-offs so they do not surprise you later.

* **Voice quality.** On-device Bengali and Japanese voices are flat compared with cloud voices.  The guide will
  sound like a phone, not like a companion.  Cloud voice can be a paid add-on later ("premium voice") once
  there is revenue, which is exactly how the requirements already describe it (CON-06, REV-03).
* **Latency.** Speech on device, text to a Worker, Gemini, text back, speech on device: two to four seconds to
  the first word on good mobile data.  The NFR-01 target of two seconds P95 will not be met on roaming
  networks.  Captions appear first to cover it.
* **Live platform and delay data.** Only what Google Routes returns.  No paid timetable API.  The app says
  "scheduled" and points to the operator board, as DAT-02 requires.
* **Avatar.** Illustrated guide with speech-driven mouth and expression motion in Rive, which meets CON-04's
  "animate face, lip movement and expressions in sync" in a simple form; a fuller rig and destination-specific
  characters (CON-01) follow as the coverage registry marks destinations reviewed.
* ~~No iOS at launch.~~ Struck: the Apple account exists, so iOS and Android ship together.  iOS builds use the
  GitHub Actions macOS allowance (about 200 minutes a month) or Codemagic's free tier.
* **No Japan field test by me.** Fixtures come from recordings and photos you or testers supply.  The first real
  field test is the first paying traveler, which is why the pass is cheap and the pilot is small.
* **No human bilingual sign-off.** I will translate and review Bengali and Japanese strings and conversation
  prompts; a native speaker should still read the emergency and purchase copy before release.  A friend or an
  agency contact can do that for free.

## 5. Phases, all at near-zero cost

### Phase 0, weeks 1 to 4: demand test for INR 0

* I build the Bengali and English landing page on GitHub Pages with a pre-order button at INR 499 (interest is
  recorded, no money taken) and the interview script.
* You post it in Bengali and Indian travel groups and communities, no paid ads, and hold ten to twenty
  interviews over WhatsApp or phone.  Notes go in `docs/research/`.
* Concierge pilot: for three to ten travelers leaving for Japan, you run the companion by hand over WhatsApp,
  with Google AI Studio (free) and Google Maps behind you, from the playbook I write.  I analyse the transcripts
  for question mix, minutes of voice and which features were actually used.
* Two agency conversations in Kolkata about a bundled pass.
* Go signal: about thirty pre-order clicks with a contact left, one agency willing to trial, concierge travelers
  who used interpretation or the wallet daily.

### Phase 1, months 2 to 4: the core, both platforms

Flutter project, CI for Android and iOS, Worker, the global registry (`GLOBAL_COVERAGE.md` section 6), and the
PILOT features in this order: trip and transit card with Google Routes;
text and voice chat with the guide; interpreter mode; camera translation with freeze and tap; wallet import,
original preserved, voice retrieval, offline display; scheduled boarding and get-off reminders; medication
reminders with time-zone preview; offline Japan help card and dialer handoff; provenance labels throughout.
Each feature ships as a debug APK and a TestFlight build from Actions for you to test on your phones.

### Phase 2, month 5: pay and publish, globally

Pass purchase through Play Billing and StoreKit 2, usage meter, receipt verification in the Worker, privacy
policy and terms, listings generated in every supported store locale, age ratings, EU trader decision, Play
closed test with twelve testers for fourteen days, then production in all approved countries on both stores.
Agency promo codes redeemed in the app.

### Phase 3, month 6 onward: earn before you spend

Only when passes are selling: premium cloud voice as an add-on; native-speaker review of more languages;
destinations move from "available" to "reviewed" in the order customers actually travel.  Every spend decision is made from the usage and revenue CSVs the
Worker exports, the same way AutoBot decisions are made from its ledgers.

## 6. Guardrails that keep the bill at zero

* Google Cloud budget with alerts at INR 500 and a hard stop at a monthly amount you set; Maps and Gemini quotas
  per day set below the free caps until the first pass is sold.
* Per-user quota in the Worker: a trip pass carries a fixed number of model calls and interpreter minutes, shown
  in the app (REV-03).  Free trial users get a small allowance.
* No service that needs a card except Google Cloud, and that one capped.
* Keys live in GitHub and Cloudflare secrets.  A test in CI fails the build if a key-shaped string appears in
  the repository.
* Any paid tier is adopted only after the revenue of the previous month covers it.

## 7. What this does not change

The market facts in the study stand.  Free competitors cap the price, the India-to-Japan corridor is small, and
the INR 10 lakh a month goal needs a reach this plan does not buy.  What the plan changes is the cost of
finding out: a few thousand rupees and your evenings, against a product you own outright and can sell through
agencies at zero acquisition cost.  On those terms the demand test is clearly worth running, and the Android
pilot is worth building if the test passes.
