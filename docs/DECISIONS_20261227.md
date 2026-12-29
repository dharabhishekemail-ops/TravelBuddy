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

## Decided

| # | Date | Decision (Abhishek) | What follows |
|---|---|---|---|
| 3 | 27-Dec-2026 | **A small free allowance every day, then talk-time packs**, sold through App Store and Google Play billing | Prices and the allowance's size are still Abhishek's, set from a week of measured cost so each pack is profitable after the stores' 15 %.  Before code: review `in_app_purchase` into the library register.  Abhishek's own steps: the Paid Applications agreement, bank and tax details in App Store Connect, the products in both consoles (Google's need the Play Console app, item 6).  Purchases are checked by the server before minutes are added (a replayed receipt adds nothing) |
| 4 | 27-Dec-2026 | **Gemini stays on the free tier while only Abhishek uses the app; paid with a monthly spending cap before any outside tester** | Today TestFlight goes to the internal group only.  The switch is a new key from a paid project put into the server's secret by Abhishek; the app does not change.  Adding the first outside tester (TestFlight external group or Play closed test) waits for that switch, and the privacy policy describes the paid tier |
| 5 | 27-Dec-2026 | **Video face only for paying users; voice-only Lina (the drawn face whose mouth follows her voice) for the free allowance** | Free users cost only Gemini.  Until packs exist the face stays on for testing (only Abhishek uses it).  With the packs, the server gives a face session only against purchased minutes (`/v1/face/token` checks the balance); the app falls back to voice-only by itself when the server says no |
| 6 | 27-Dec-2026 | **Play Console waits until the app passes our readiness bar** | Android keeps progressing beside iPhone (debug APK on the OnePlus, the signed bundle built by every manual Release Android run).  Expect Android's public release at least 14 days after the Play closed test starts (12 testers; it needs outside testers, so Gemini paid first, item 4) |
| 1, 2, 9 | 27-Dec-2026 | **Order: Wallet v1, then the Interpreter on Lina's live voice, then travel agent phase 1 (estimate-and-link)** | Interpreter: online only, tested in several of the 18 languages before it counts as done.  Travel agent: prices labelled as estimates, "Book" opens the provider's own site |
| 7 | 27-Dec-2026 | **Privacy policy at the very end** | Written from what the code does, published by Abhishek.  "The very end" still comes before the first outside tester or store submission: both stores need the link for those |

## Open (28-Dec-2026)

| # | Decision | Recommendation | Why |
|---|---|---|---|
| 10 | Lina's sourced price estimates (WP-39 phase 1, AGT-02): Google Search grounding in Lina's live session, so she can fill the trip budget with typical fares and nightly rates, each with its sources shown | **Yes, when Gemini moves to the paid tier (item 4)**, with the server's daily limits extended to searches | Google's pricing (read 24-Dec-2026): 5,000 grounded requests a month free across Gemini 3 and newer, then USD 14 per 1,000.  It is a running cost, so it waits for your yes; the budget page and the hand-off already work without it |
| 11 | Check-in timer (SOL-01): who alerts the trusted contact when the traveler does not check in | **A server-side timer (Cloudflare Durable Object alarm) that e-mails the contact, with the contact confirming their address once; SMS later, after its provider and a monthly cap are agreed (your 9-Dec decision)** | Only the server can alert when the phone is off, lost or out of signal; a phone-only reminder would claim a safety the app cannot give.  Choosing an e-mail provider is a cost decision: most offer a free monthly allowance; figures to be shown before anything is switched on.  **29-Dec-2026, Abhishek: send as support@radarsuite.org.**  Still open: which sending service (its free allowance and price shown first), and the radarsuite.org DNS records (SPF, DKIM) that only Abhishek can add |

