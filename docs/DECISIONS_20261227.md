# Decisions for Abhishek, 27-Dec-2026

Each item has Claude's recommendation first.  Nothing here has been done without a yes.

| # | Decision | Recommendation | Why |
|---|---|---|---|
| 1 | Next work block | **Wallet v1** (`docs/design/WALLET_V1.md`), about 3 hours | The Wallet tab is out of the app until it is real; it is the biggest visible gap and needs no partner or money |
| 2 | Interpreter | **Build it on Talk with Lina** (the same live voice, told to translate between two languages) after the Wallet | No new library or provider; one usage meter; works in all 18 languages Gemini speaks |
| 3 | Paying for talk time (REV-02) | **Free daily minutes, then packs through App Store / Play billing** (the Flutter team's `in_app_purchase`, reviewed into the library register first); prices set by you in the consoles | Apple 3.1.1 requires their purchase for digital usage; the server meter already counts per install |
| 4 | Gemini paid tier | **Stay free until external testers; turn on billing with a budget cap before the first public build** | Free tier may use prompts for training and has low limits; the paid tier does not and is needed for strangers |
| 5 | Simli plan | **Keep Hobby ($10, 1000 min) while testing**; decide the paid plan with #3's pricing | Face minutes are the largest per-user cost; packs must cover them |
| 6 | Play Console | **Create the app and upload the first signed bundle to internal testing** (you accept the terms and pay the USD 25 once) | Android then progresses exactly like TestFlight; the signed bundle is built by every manual Release Android run |
| 7 | Privacy policy URL | **I draft the policy (what Talk with Lina, the photos and the server keep); you publish it on GitHub Pages** (RELEASE_SETUP F) | Both stores refuse an app without one; the labels are already listed in RELEASE_SETUP |
| 8 | Libraries to watch | **Replace `flutter_tts` and `flutter_pcm_sound` only if their maintainers do not update for the next Flutter Gradle change**; the gate already blocks any unreviewed library | Both work today (TestFlight build 6, Android CI); `docs/DEPENDENCIES.md` lists the watch items |
| 9 | WP-39 travel agent phase 1 | **Go with estimate-and-link** (prices as estimates, booking opens the provider's own site) | No partner contract is needed; Agoda is out at your request |
