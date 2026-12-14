# App Store and Play review readiness

Abhishek's standing rule (14-Dec-2026): App Store review and submission is the acceptance test for everything.
This file maps the review guidelines that touch TravelBuddy to what the app does, and says what must hold.
`tools/check_app_store.py` checks the parts that can be checked in CI; the rest is checked by hand per WP and
recorded in the WP's issue.  Guideline numbers are Apple's App Review Guidelines; Play policy names follow
Google Play's Developer Program Policies.  Both change: re-read the current text before each release (WP-27).

| Area | Rule | Where it applies | Status |
|---|---|---|---|
| Privacy manifest | App declares tracking, collected data types and required-reason APIs | `ios/Runner/PrivacyInfo.xcprivacy`: no tracking, no data collected yet; file timestamps (C617.1), UserDefaults (CA92.1) | In place, CI-checked.  Update when the Worker, analytics or crash reports start collecting anything (WP-03, WP-26) |
| Privacy labels | App Store "App Privacy" and Play "Data safety" match the code | Store listings (WP-27) | To do at listing time; medicine data, child cards, exact location and transcripts stay on the phone (MED-04, PRV-02) |
| Permissions (5.1.1) | Ask only when needed, with a clear purpose, in the user's language | Notifications on confirm (MED); camera and photos for child cards; later microphone, speech, location | Camera/photo texts in 18 languages, CI-checked; every new permission needs its texts first |
| Tracking (5.1.2, ATT) | No fingerprinting, no cross-app tracking without consent | All SDKs | No ad or tracking SDKs; blocked list in the CI check |
| Licences | Every dependency's licence allows a paid closed-source app | `pubspec.lock`, native SDKs | Flutter plugins in use are BSD/MIT/Apache.  Duix rejected (docs/research/AVATAR_ON_DEVICE.md) |
| In-app purchase (3.1.1) | Digital goods and unlocks (the trip pass) sold through Apple/Google billing | WP-24 | Planned with StoreKit / Play Billing; partner bookings of physical services (hotels, tours) may use other payment (3.1.3(e)) |
| Downloaded code (2.5.2) | No downloading or running new executable code | Avatar models, content packs | Model weights and content packs are data, allowed; no scripts or plug-ins downloaded |
| Medical (1.4.1) | No dosage or diagnosis advice without approval | Medicine reminders (WP-22) | Reminders only, "not medical advice" shown; no dose suggestions |
| Safety (1.4, 5.1) | Emergency features must not mislead | Help, SOS (SAF, WSF) | Never claims help was dispatched; numbers sourced; dialer only on a tap |
| Kids | Not in the Kids category; child data protected | Child cards (KID-01) | App targets adult travellers; child card data stays on the phone |
| AI content | Generated content disclosed; no impersonation of real people | The guide (CON-01, HUM) | "AI guide" label always visible; avatar faces original, rights-cleared, never a real person.  14-Dec: guide1 made with Gemini (AI Studio); reverse image search and terms record pending (docs/design/GUIDE_PORTRAIT_RECORD.md) |
| Accounts (5.1.1(v)) | If accounts exist, in-app account deletion | WP-03/WP-23 | No accounts yet; deletion flow required when they come |
| Sign in (4.8) | Third-party sign-in requires Sign in with Apple too | Future accounts | Note for WP-03 |
| Minimum functionality (4.2) | Real app value, not a web wrapper | Whole app | Native Flutter app, offline features |
| Encryption export | Declare exempt encryption | `Info.plist` `ITSAppUsesNonExemptEncryption = false` | In place, CI-checked (HTTPS only) |
| Metadata (2.3) | Screenshots and descriptions match the app; no claims beyond the code | Store listings | WP-27; same rule as CLAUDE.md "nothing claims more than the code" |
| Play: target API | Target the current Android API level | `android/app/build.gradle` | compileSdk 37; check targetSdk at release |
