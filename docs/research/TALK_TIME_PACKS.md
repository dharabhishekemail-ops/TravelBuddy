# Talk-time packs (REV-02, decision 3): how they will work, and what is still Abhishek's

31-Dec-2026.  Not built yet, on purpose: a purchase screen whose purchases the server cannot verify would either give
talk time away or take money without giving it.  This note is the plan, so the build is quick and has no surprises once
the store side exists.

## What is built and live already

* A free daily allowance per phone, counted on the server one request at a time (`worker/src/limits.js`: per phone,
  per network address, and for everyone together).  Today's testing values: 5 conversations per phone, 20 for everyone.
* Each conversation is one single-use pass of at most 30 minutes (Gemini Live's own limit for the pass).
* 31-Dec-2026: while talking, the screen shows how many conversations are left today; when they are used up, the screen
  says when new ones start in the traveller's own time and opens what works without a conversation (emergency numbers,
  tickets and documents, today's plan).  No dead end, and no purchase prompt yet.

## How packs will work

1. **Store purchases only.**  Talk time is a digital service used in the app, so Apple 3.1.1 requires In-App Purchase
   and Google Play's payments policy requires Play Billing.  Library: `in_app_purchase` from the Flutter team
   (StoreKit 2 on iOS, Play Billing Library on Android).  It is the official route on both stores; it will be added to
   `tools/check_app_store.py` and `docs/DEPENDENCIES.md` before any code uses it.
2. **Consumable products**, priced by Abhishek in each console.  Both stores keep 15 % from a small developer
   (App Store Small Business Program, Play's 15 % tier); their price tiers convert to every currency.
3. **The server adds talk time only after checking the purchase with the store.**
   * iPhone: with the plugin's StoreKit 2 mode on, each purchase comes with a signed transaction (JWS).  The Worker
     checks its signature chain up to Apple's root certificate, the bundle id, the product id and the environment, with
     no Apple key needed.  (To be confirmed against the plugin version chosen; the older StoreKit 1 receipt would
     need an App Store Server API key instead.)
   * Android: the Worker asks Google Play Developer API (`purchases.products.get`) with a service account, then
     consumes the purchase.  Needs a Cloudflare secret holding that service account; Abhishek creates it.
   * Each store transaction id is recorded in the Usage Durable Object: a replayed receipt adds nothing (decision 3).
   * Refunds take the talk time back: App Store Server Notifications V2 and Google's voided purchases.
4. **Balance per phone**, kept by the server beside the daily count: free conversations first, then the paid balance.
5. **Behind a switch** (`PACKS_ENABLED`, off), like live search and maps: on only when both stores' products exist and
   a sandbox purchase on each phone has been seen to add talk time exactly once.

## Decisions for Abhishek (none of them is code)

| # | Question | Recommendation |
|---|---|---|
| A | Sell **conversations** (each up to N minutes) or **minutes**? | Conversations.  The server can count passes exactly; it cannot see minutes inside Google's session without trusting the phone's own report.  The listing then says "conversations of up to 15 minutes" (N is a server setting). |
| B | Pack sizes and prices | Set from a week of measured cost per conversation (Gemini Live about USD 0.0128 a minute, plus the face when it is on), so each pack keeps a margin after the stores' 15 %. |
| C | Talk time after reinstalling or a new phone | Consumables do not restore by store design.  Either accept it (say so at purchase) or add an optional sign-in later.  Recommendation: say so at purchase for 1.0. |
| D | Size of the free daily allowance once real travellers arrive | Small (for example 2 conversations a day), so free use stays inside the budget guard. |

## Abhishek's own steps (accounts, money, legal: his alone)

* App Store Connect: the Paid Applications agreement, bank and tax forms, then the consumable products.
* Google Play Console (decision 6: after the readiness bar): a payments profile, the products, and a service account
  with permission to view and manage orders; its key goes into Cloudflare as a secret, never into chat or git.
* Sandbox testers on both stores for the first purchases.

## Build order once A to D are answered

1. Server: ledger, Apple JWS check, Google check, refunds, `PACKS_ENABLED`; unit tests with recorded sandbox payloads.
2. App: the packs sheet from the used-up card and from Lina's page, prices from the store in the traveller's currency,
   pending and failed purchases said plainly, restore of nothing promised that the store will not restore.
3. BDD: a traveller in each of the 18 languages buys a pack with a stand-in store, the balance rises once, a replayed
   receipt adds nothing, a refund takes it back, and the used-up card offers the pack only when the switch is on.
4. Sandbox purchase on the iPhone 17 and the OnePlus 9, then the switch on.
