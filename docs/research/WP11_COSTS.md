# WP-11 (Lina's conversation): what it costs (21-Dec-2026)

Source: Google's official Gemini Developer API price page, https://aistudio.google.com/docs/pricing (moved
there from ai.google.dev), read 21-Dec-2026, paid tier, USD.  Third-party pages found by search disagreed with
each other and were not used.  Dollar to rupee at about INR 88 is an assumption: check the day's rate.

## Prices that matter for Lina

| Use | Model | Paid price |
|---|---|---|
| Natural spoken conversation (Lina hears and speaks herself, interruptible, 70+ languages) | `gemini-4-live` (also `gemini-live-1`, same prices) | audio in USD 0.005/min, audio out USD 0.018/min; text in USD 0.75 / 1M tokens, text out USD 4.50 / 1M; implicit caching 95 % off |
| Always-open full-duplex call | `gemini-live-duplex-1` | USD 0.09/min of open session (silence included) plus thinking tokens: **not** for an always-on companion |
| Interpreter, speech to speech | `gemini-4-live-translate` | about USD 0.037/min |
| Cheaper text brain (understanding, tool calls, facts to words) | `gemini-3.5-flash-lite` | USD 0.30 in / 2.50 out per 1M tokens; cache USD 0.03 |
| Lina's voice from text (if not using Live) | `gemini-3.8-flash-lite-tts` | USD 0.0015 per 10 s of speech until 31-Dec-2026, **USD 0.003 from 1-Jan-2027** |
| Smarter text model | `gemini-3.8-flash` | USD 0.75 / 3.75 until 31-Dec-2026, **USD 1.50 / 7.50 from 1-Jan-2027** |
| Google Search or Maps grounding | Gemini 3 and newer | 5,000 free requests a month (shared), then USD 14 per 1,000 |

Free tier: "content used to improve our products".  Acceptable only for development with made-up test data;
never for real travelers' tickets, medicines or a stranger's speech.  Paid tier: content not used.

## Per trip (7 days, one traveler), at the prices from 1-Jan-2027

Assumptions: talk time is the minutes Lina and the traveler are actually speaking (sessions closed when the
conversation ends, so silence is not billed); the traveler speaks 40 % of it, Lina 60 %; each request carries a
cached prompt of the tool declarations and the context snapshot; 5 camera questions a day; search and maps
grounding within the 5,000 free requests a month at pilot volume (about 100 trips a month).

| | Light use: 5 min talk a day, 10 min interpreter | Heavy use: 20 min talk a day, 30 min interpreter |
|---|---|---|
| A. Natural live voice (`gemini-4-live`) | about USD 0.9 (INR 80) | about USD 3.0 (INR 265) |
| B. Turn by turn: phone's speech recognition, Flash-Lite brain, Flash-Lite TTS voice | about USD 0.7 (INR 60) | about USD 2.5 (INR 220) |

Heavy use under A: conversation 140 min x USD 0.0128 = USD 1.79, cached prompts about USD 0.15, camera about
USD 0.01, interpreter 30 min x USD 0.037 = USD 1.10.  B is only slightly cheaper, slower to answer (2-4 s) and
cannot be interrupted mid-sentence the way a live session can.

At pilot volume (100 trips a month) that is INR 8,000 to 26,500 a month, against INR 360 to 540 net per sold
pass (ZERO_COST_PLAN.md): every paid trip still pays its own AI bill, but the 6-Dec estimate of INR 65 to 150
per trip was low for heavy talkers.  The per-pass allowance of talk and interpreter minutes (REV-03) is what
keeps a trip inside its price.

## Decision (21-Dec-2026)

**Abhishek approved option A: natural live voice** (`gemini-4-live`, or `gemini-live-1` at the same prices),
paid tier only for real travelers, with a monthly cap he sets.  Architecture that follows from it: the phone
opens the live session itself (lowest delay), but never holds the API key; the Cloudflare Worker (WP-03) checks
the traveler's pass and remaining minutes and hands the phone a short-lived session token.  Lina acts only
through the app's actions (HUM-03), so the BDD sync rules of docs/testing/BDD.md apply unchanged.

## Who pays (direction set by Abhishek, 24-Dec-2026)

Not Abhishek: travelers buy Lina's talk time **as and when they need it**, as one-off in-app purchases
(consumables) through the App Store and Google Play, for example 30 minutes for INR 99 (cost about INR 34 at
USD 0.0128/min; after the store's 15-30 % about INR 69-84 remains).  Prices are examples until Abhishek sets
them.  Design: the server credits minutes only after verifying the purchase with Apple or Google (REV-02),
and each live pass lasts at most the minutes left (never above 30), so no conversation runs on unpaid time;
when credit runs out Lina says so and offers a top-up.  Everything that runs on the phone stays free.  Until
purchases exist, live conversation stays off except Abhishek's own testing on the free tier (made-up data
only; free-tier content may be used by Google).  A small budget alert still covers the month between a sale
and the store's payout.

## What deciding meant

1. A Google Cloud project with billing, a paid Gemini API key and a **hard monthly cap** you choose (alerts at
   INR 500 already planned).  Development with test data stays almost free.
2. Option A (natural live voice) or B (cheaper turn by turn).  Recommendation: A, as it is what "Lina talks with
   you, not text to speech" means, and the difference per trip is small.
3. Prices change: the 3.8 Flash and TTS prices double on 1-Jan-2027 (already used above); re-read the page
   before launch.
