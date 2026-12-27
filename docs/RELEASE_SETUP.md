# One-time release setup (the steps only Abhishek can do)

There is no Mac.  Every build comes from GitHub Actions: Linux runners for Android, macOS runners for iOS.
Test builds reach the Android phone as an APK artifact and the iPhone 17 through TestFlight.  Nothing below
costs money beyond the developer accounts you already hold.  Each step says where the value goes.

GitHub secrets are set at `Settings > Secrets and variables > Actions > New repository secret` on
https://github.com/dharabhishekemail-ops/TravelBuddy.  Paste values exactly; never put them in a file in the
repository (the CI secret scan would fail the build anyway).

## A. Decide the bundle identifier (do this first, it is painful to change later)

**Decided 24 December 2026: `in.dharabhishek.travelbuddy` for both stores** (replacing `com.travelbuddy.travelbuddy`
of 6 December before anything was uploaded, to match Abhishek's other apps and avoid a name someone else may hold;
the Android code package stays `com.travelbuddy.travelbuddy`).  Do not change it after the first
store upload.

## B. Android (Google Play)

1. Google Play Console: create the app "TravelBuddy", package name as decided in A.  Google Play App Signing
   is on by default; keep it.
2. Create the upload keystore.  Either run `tools/make_android_keystore.sh` on any machine with a JDK, or ask
   me to generate it in a session (I write it to my private scratch area, never to the repository, and you copy
   the values).  Set the four secrets it prints:
   `ANDROID_KEYSTORE_BASE64`, `ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS`, `ANDROID_KEY_PASSWORD`.
   Keep the `.jks` file somewhere safe outside the repository.
3. Optional, for automatic upload to the internal testing track: Play Console > Setup > API access > create a
   service account with "Release manager" role, download its JSON key, paste the whole JSON as
   `PLAY_SERVICE_ACCOUNT_JSON`.  Without it the workflow still produces the signed `.aab` as an artifact for
   you to upload by hand.
4. New personal developer accounts must run a closed test with at least 12 testers for 14 days before
   production.  Add testers (family, friends, agency staff) under Testing > Closed testing.

## C. iOS (App Store Connect and TestFlight)

1. developer.apple.com > Certificates, Identifiers & Profiles > Identifiers: register an App ID with the bundle
   identifier from A (explicit, not wildcard).  Capabilities can stay default for now.
2. App Store Connect > Apps > New App: platform iOS, name TravelBuddy, the bundle ID from step 1, SKU
   `travelbuddy`.
3. App Store Connect > Users and Access > Integrations > App Store Connect API > Team Keys > Generate.  Role:
   **Admin** (the first build creates the signing certificate through this key, which a key with a narrower
   role may not be allowed to do; the preflight in step 10 can only check that the key reads certificates,
   so choose Admin here).  Download the `.p8` once (it cannot be downloaded again).  Set:
   `APP_STORE_CONNECT_API_KEY_ID` (the Key ID shown), `APP_STORE_CONNECT_API_ISSUER_ID` (Issuer ID shown at
   the top), `APP_STORE_CONNECT_API_KEY_CONTENT` = the `.p8` file base64-encoded on one line
   (`base64 -w0 AuthKey_XXXX.p8` on Linux, `[Convert]::ToBase64String([IO.File]::ReadAllBytes("AuthKey_XXXX.p8"))` in PowerShell).
4. `APPLE_TEAM_ID`: the 10-character Team ID from developer.apple.com > Membership.
5. `IOS_BUNDLE_ID`: the bundle identifier from A.
6. Create a second **private, empty** GitHub repository named `travelbuddy-certs`.  fastlane match stores the
   encrypted distribution certificate and provisioning profile there, so no Mac or Keychain is ever needed.
   Set `MATCH_GIT_URL` = `https://github.com/dharabhishekemail-ops/travelbuddy-certs.git`.
7. GitHub > Settings > Developer settings > Personal access tokens > Fine-grained: a token with access to only
   `travelbuddy-certs`, permission Contents: Read and write.  Set `MATCH_GIT_BASIC_AUTHORIZATION` = base64 of
   `your-github-username:the-token` (one line).
8. `MATCH_PASSWORD`: a strong passphrase you keep (12 characters or more); it encrypts the certificates in
   that repository.  Changing it later is possible but fiddly, so pick it once.
9. TestFlight: in App Store Connect > TestFlight > Internal Testing, add yourself as a tester and install the
   TestFlight app on the iPhone 17.  Each `v*` tag then delivers a build to the phone within about 30 minutes.
10. Check the setup before any build: Actions > **iOS preflight** > Run workflow.  It takes about a minute on
   Linux (no Mac is used), asks Apple and GitHub whether every value works, and its summary page lists what is
   in place and, in plain words, what to fix.  No secret value is printed.  Run it again after any change.
11. First build: Actions > **Release iOS (TestFlight)** > Run workflow (branch main).  It repeats the preflight,
   then builds and signs on a macOS runner (these are sometimes busy: a run that waits long or is cancelled
   with "not acquired by Runner" is GitHub's capacity, not the app; run it again).  About 30 minutes after a
   green run the build shows in the TestFlight app on the iPhone.  Internal testers need no Apple review, and
   the export-compliance question is already answered in the app (no non-exempt encryption).

The first run of `Release iOS` with `readonly: false` creates the Apple Distribution certificate and the App
Store profile through the API key and pushes them to `travelbuddy-certs`.  Apple allows a limited number of
distribution certificates per team; match reuses the one it created from then on.

## D. Backend (Cloudflare): done 24-Dec-2026, live at `https://travelbuddy.dhar-abhishek-email.workers.dev`

Steps 1-5 are done (24-Dec-2026): account, token, GitHub secrets, first deploy with setup, and the Gemini key as the Worker secret `GEMINI_API_KEY` (`/health`: `"gemini":true`).

1. Create a free Cloudflare account (no card).  Note the **Account ID** shown on the right of the
   Workers & Pages overview.
2. My Profile > API Tokens > Create Token > template **"Edit Cloudflare Workers"** > Continue to summary >
   Create.  Copy the token once.
3. GitHub > Settings > Secrets and variables > Actions: add `CLOUDFLARE_API_TOKEN` (the token) and
   `CLOUDFLARE_ACCOUNT_ID` (the Account ID).
4. GitHub > Actions > **Worker** > Run workflow (branch main), tick **First-time setup**.  It deploys the
   server (with its usage counter), creates its install-signing secret, and checks `/health`.  The run's
   summary page shows the server's address; tell me it (not a secret) and I wire it into the app.
5. After part E: Cloudflare dashboard > Workers & Pages > **travelbuddy** > Settings > Variables and Secrets >
   Add > type **Secret**, name `GEMINI_API_KEY`, value the paid-tier key.  This is the only place the key
   lives: not GitHub, not the app, not a message to me.  `/health` then shows `"gemini": true`.

Live conversation ships **switched off** (`LIVE_ENABLED = "false"`, all caps 0) until you choose the caps, a
money decision: `DAILY_TOKEN_CAP` conversations a day for everyone, `INSTALL_DAILY_TOKENS` per phone,
`IP_DAILY_TOKENS` and `IP_DAILY_INSTALLS` per network address.  Each conversation lasts at most 30 minutes, so
the worst day costs DAILY_TOKEN_CAP x 30 x USD 0.0128 (for example 50 a day: about USD 19 a day, USD 580 a
month at the very most).  Counted one request at a time, so parallel requests cannot get past them.  Setting
`LIVE_ENABLED` back to `"false"` stops new conversations at once without an app release.

### D2. Simli (Lina's video face, from 24-Dec-2026)

**State 25-Dec-2026:** key in the Worker; Abhishek moved to the **Hobby plan** (USD 10 a month, 1,000 minutes) to
create Lina's own face from her portrait (queued, "usually ready within 6 hours").  When it is ready its Face ID
goes into `SIMLI_FACE_ID` (a plain variable, not a secret).  Keep Simli's Pay-As-You-Go off (or a monthly limit).
The steps below are the original free-plan setup.

1. Sign up at https://app.simli.com on the free plan (50 minutes a month).  No card, no paid plan: a paid plan is
   Abhishek's decision.  Accepting Simli's terms is his.
2. Copy the API key from the dashboard.  Never paste it into a chat, a file or the repository.
3. Cloudflare dashboard -> Workers & Pages -> travelbuddy -> Settings -> Variables and Secrets -> Add -> type Secret,
   name `SIMLI_API_KEY`, paste -> Deploy.  `/health` then shows `"face": true`.
4. Limits are in `worker/wrangler.toml` (6 sessions a day, 4 per phone, 3 minutes each); `FACE_ENABLED = "false"`
   switches the test off at once.

## E. Google Cloud: Gemini now (WP-11, approved 21-Dec-2026), Maps later (WP-15, WP-20)

**Done 24-Dec-2026 for testing:** project `travelbuddy-518714` (no billing account attached; the account is in
Google's free trial, so never click "Upgrade"), Generative Language API enabled, an API key "TravelBuddy server"
restricted to that API, stored only as the Worker secret.  Free-tier terms: prompts may be used by Google, so
testing uses made-up data only.  Billing (below) comes only together with in-app talk-time purchases.

**Changed 24-Dec-2026 (evening):** Google refused every live conversation with "prepayment credits are depleted":
AI Studio lists `travelbuddy-518714` as "Free trial - Prepay required" (the Cloud free trial puts a project under
the Prepay rules).  The Worker's `GEMINI_API_KEY` is now the key "TravelBuddy server (free)" of the project
`gen-lang-client-0785811482` ("Default Gemini Project", Billing Tier "Free tier") in the same Google account.  The
end-to-end check (Actions > Worker > Run workflow, Smoke test) then passed: Simli's room and Gemini Live setup.
Never "Activate billing", "Set up billing" or "Buy credits" for testing.

Now, for Lina's live voice:

1. console.cloud.google.com: new project `travelbuddy`.  APIs & Services > Library: enable **Generative
   Language API** (Gemini).  Maps APIs wait for the maps decision (WP-20).
2. Billing: attach a card to the project.  **Billing > Budgets & alerts**: one monthly budget with alerts at
   INR 500, 2,000 and the cap you choose.  A budget only warns; it does not stop spending by itself.  What stops
   it: **APIs & Services > Generative Language API > Quotas**, where I will give you the exact per-day limits to
   set, and the Worker's per-pass minutes (REV-03).
3. aistudio.google.com > Get API key > create a key **in the `travelbuddy` project** (so it is on the paid tier:
   content not used to improve Google's products).  Restrict it to the Generative Language API.  Do not put it
   in GitHub or send it to me: it goes into the Worker as a secret (step D3) when the Worker exists.

Later, with the maps decision (WP-15, WP-20): enable Routes API, Places API (New), Maps SDK for Android and iOS,
one key restricted to the Worker and one per platform restricted by package name and SHA-1 (Android) and
bundle ID (iOS).

## F. Store-wide, before the first submission

* Lina's video face test (WP-28, 24-Dec-2026): the guide page offers "Try Lina's video face (test)" while the
  server's `FACE_ENABLED` is "true".  Before an App Store / Play submission either set it to "false" (the button
  disappears without an app release) or turn the test into the real feature: a page labelled "test" fails review
  guideline 2.1.  A paid Simli plan, its privacy-label and data-safety entries are part of that decision.
* The privacy manifest declares audio, typed messages to Lina and a random install id (27-Dec-2026); the App Store
  privacy label must say the same ("Audio Data", "Other User Content", "Device ID": app functionality, not linked,
  no tracking).  Library register and review rules: docs/DEPENDENCIES.md.
* Talk with Lina uses the microphone (WP-11, 25-Dec-2026): App Store privacy label and Play data-safety form must
  declare audio recorded while talking, sent to Google (Gemini) to answer, not stored by TravelBuddy's server; the
  iPhone purpose text is in all 18 languages; Android's RECORD_AUDIO comes from the record package.
* Xcode (ITMS-90725, warning on build 6, 25-Dec-2026): from April 2027 uploads must be built with the iOS 27 SDK
  (Xcode 27).  The iOS workflows pick the newest released Xcode on GitHub's Mac and write the Xcode and SDK into
  the run summary, with a warning while the SDK is older than 27; check that a build after GitHub adds Xcode 27
  shows SDK 27 before the first store submission.
* EU trader status in both consoles, or exclude EU countries from the first release.
* Age rating questionnaires, data-safety forms, privacy policy URL (I draft; you publish on the GitHub Pages
  site), payout bank and tax forms (W-8BEN for the US, GST position for India).

## How to get a build onto your phones

* **Android, any push to main:** Actions > CI > latest run > Artifacts > `travelbuddy-debug-apk-N`.  Download
  the zip on the phone, extract, install the APK (allow installs from your browser once).
* **Android, release:** tag a version (`git tag v0.1.0 && git push origin v0.1.0`), or run Release Android by
  hand; the signed `.aab` and `.apk` appear as artifacts, and with step B3 the build lands in Play internal
  testing.
* **iPhone 17:** the same tag runs Release iOS; the build appears in TestFlight on the phone.  There is no
  other way to run an app on an iPhone without a Mac, so TestFlight is the test channel for iOS.
