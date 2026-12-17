# One-time release setup (the steps only Abhishek can do)

There is no Mac.  Every build comes from GitHub Actions: Linux runners for Android, macOS runners for iOS.
Test builds reach the Android phone as an APK artifact and the iPhone 17 through TestFlight.  Nothing below
costs money beyond the developer accounts you already hold.  Each step says where the value goes.

GitHub secrets are set at `Settings > Secrets and variables > Actions > New repository secret` on
https://github.com/dharabhishekemail-ops/TravelBuddy.  Paste values exactly; never put them in a file in the
repository (the CI secret scan would fail the build anyway).

## A. Decide the bundle identifier (do this first, it is painful to change later)

**Decided 6 December 2026: `com.travelbuddy.travelbuddy` for both stores.**  Do not change it after the first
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

## D. Backend (Cloudflare), when WP-03 starts

1. Create a free Cloudflare account (no card).  Dashboard > Workers & Pages.
2. Create an API token with the "Edit Cloudflare Workers" template.  Set `CLOUDFLARE_API_TOKEN` and
   `CLOUDFLARE_ACCOUNT_ID`.
3. Model and maps keys are stored as **Worker secrets**, not GitHub secrets: I will give you the exact
   `wrangler secret put` names when the Worker exists, or you paste them in the Cloudflare dashboard.

## E. Google Cloud (Gemini and Maps keys), when WP-11 and WP-15 start

1. console.cloud.google.com: new project `travelbuddy`.  Enable Generative Language API, Routes API, Places API
   (New), Maps SDK for Android, Maps SDK for iOS.
2. Billing: attach a card, then **Billing > Budgets**: a budget with alerts at INR 500 and 2,000.  Quotas:
   I will list the exact per-day caps to set so the account cannot bill until the first pass is sold.
3. Keys: one key restricted to the Worker (Gemini, Routes, Places), one key per platform restricted by package
   name and SHA-1 (Android) and bundle ID (iOS) for the map display.  Worker key goes to Cloudflare secrets;
   the platform keys are build-time values I will wire through GitHub secrets.

## F. Store-wide, before the first submission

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
