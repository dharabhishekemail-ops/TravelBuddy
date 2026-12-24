# Where travellers come from and go to, and the languages that follows (25-Dec-2026)

Abhishek, 25-Dec-2026: choose countries, locales and languages from where travellers mostly come from and where
they go; the top 25 in both.  The app is for a global launch.

Source: UN Tourism (World Tourism Barometer, International Tourism Highlights) as tabulated on Wikipedia's "World
Tourism rankings" page (read 25-Dec-2026).  UN Tourism publishes only the top 10 freely; its full country tables
are in a paid statistical annex, so the lists below say where they are complete and where they are not.

## Destinations: international arrivals, 2024 (millions)

Merged from UN Tourism's world top 10 and its top 10 per region.  Ranks 1-19 are certain; from about rank 20
(below 21 million) a European country outside Europe's top 10 could rank in between (Poland, Croatia, Hungary are
candidates; not in the free tables).

| # | Country | Arrivals | Language(s) |
|---|---|---|---|
| 1 | France | 102.0 | French |
| 2 | Spain | 93.8 | Spanish (Catalan, Basque, Galician regionally) |
| 3 | United States | 72.4 | English (Spanish widely) |
| 4 | China | 64.9 | Chinese (Simplified) |
| 5 | Turkey | 60.6 | Turkish |
| 6 | Italy | 57.7 | Italian |
| 7 | Mexico | 45.0 | Spanish |
| 8 | Hong Kong | 45.0 | Chinese (Traditional; Cantonese spoken), English |
| 9 | United Kingdom | 41.8 | English |
| 10 | Germany | 37.5 | German |
| 11 | Japan | 36.9 | Japanese |
| 12 | Greece | 36.0 | Greek |
| 13 | Thailand | 35.5 | Thai |
| 14 | Macau | 34.9 | Chinese (Traditional; Cantonese), Portuguese |
| 15 | Austria | 31.9 | German |
| 16 | Saudi Arabia | 29.7 | Arabic |
| 17 | Portugal | 29.0 | Portuguese (European) |
| 18 | Malaysia | 25.0 | Malay, English, Chinese, Tamil |
| 19 | Netherlands | 21.2 | Dutch |
| 20 | Canada | 20.0 | English, French |
| 21 | United Arab Emirates | 18.7 | Arabic, English |
| 22 | Vietnam | 17.5 | Vietnamese |
| 23 | Morocco | 17.4 | Arabic (Darija), French, Tamazight |
| 24 | South Korea | 16.4 | Korean |
| 25 | Egypt | 15.8 | Arabic |

## Source markets: international tourism spending (US$ billion)

Only the top 10 are published freely (2024; 2025 where out).  Ranks 11-25 need UN Tourism's paid annex.

| # | Country | 2024 | Language(s) |
|---|---|---|---|
| 1 | China | 250.6 (2025: 254) | Chinese (Simplified) |
| 2 | United States | 177.8 (2025: 191.7) | English, Spanish |
| 3 | Germany | 124.9 | German |
| 4 | United Kingdom | 103.2 (2025: 111.5) | English |
| 5 | France | 59.8 | French |
| 6 | Russia | 38.8 (2025: 49.3) | Russian |
| 7 | Australia | 45.9 (2025: 47.8) | English |
| 8 | Canada | 43.4 (2025: 42.9) | English, French |
| 9 | Italy | 35.7 | Italian |
| 10 | India | 35.0 | Hindi, English, Bengali and other Indian languages |

## What this means for the app

Two different jobs:

- **The app's own interface languages** follow where travellers **come from** (they read the app).
- **The destination's languages** are for talking with locals, menus and signs: Lina's live voice and interpreter
  (Gemini Live: 70+ languages, each with its native accent) cover them without an interface translation.

The 18 interface languages today: Arabic, Bengali, Chinese (Simplified and Traditional), English, French, German,
Hindi, Indonesian, Italian, Japanese, Korean, Portuguese (Brazilian), Russian, Spanish, Thai, Turkish, Vietnamese.

- Every source market in the free top 10 is covered.
- Every top-25 destination's main language is covered except **Greek** (Greece #12), **Dutch** (Netherlands #19)
  and **Malay** (Malaysia #18), and Portugal (#17) speaks **European** Portuguese, which differs from our Brazilian.
- Candidates to add, in this order: Dutch (also a large, high-spending source market by size of population),
  Greek, Malay, European Portuguese as a variant, then Polish (a fast-growing source and destination).  Each new
  language: about 270 strings translated by Claude, a native reviewer before it counts as reviewed (GLB-02), and
  App Store / Play listing text.  Ranks 11-25 of the source markets should be checked before choosing further.
