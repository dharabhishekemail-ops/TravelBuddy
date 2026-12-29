## Findings in short

**First run, before any fix:** destination search failed for 12 of the 14 travellers; a trip Lina made for a family
had nobody (or only the companions) on it, so its budget and cost split were wrong; three travellers got a budget in a
foreign currency.

**Fixed on 29-Dec-2026 (all re-checked by the journeys and by new unit tests in `app/test/registry/names_test.dart`):**

1. **Finding the destination in your own language or by its city.**  "রাশিয়া", "Japão", "Japón", "فرنسا", "थाईलैंड",
   "이탈리아", "Turki", "Непал" and cities ("Tokyo", "Tóquio", "মস্কো", "باريس", "迪拜") found nothing.  The registry now
   carries each country's name in the 18 interface languages and about 420 cities in each script, from Unicode CLDR 49
   (open data, Unicode License v3, shown on the licence page).  An exact name ranks first ("UK" is the United Kingdom,
   not Ukraine).
2. **Country names in the traveller's language** on Help ("Emergência em Japão", not "Emergência em Japan"), the
   destination list, the coverage pages, the medicine preview and new trip titles.
3. **A trip always has someone on it.**  An empty traveller list from Lina made a trip with nobody; it now means the
   traveller alone, and an edit that would leave nobody is refused.
4. **Lina can put "you and your wife" on the first trip:** she names the traveller "self" (before the first trip the
   traveller has no id).  The tool description tells her so.
5. **The budget opens in the currency of the phone's country**, from the registry: Peru got EUR, Nigeria USD and Kenya
   Tanzanian shillings, because the old code guessed from the language.
6. **Booking links carry the traveller's currency and language** (`curr`, `selected_currency`, `lang`), so a traveller
   from Dhaka is shown taka, not the site's guess.  To be checked on the phones with the rest of the hand-off.

**Still open, by how many travellers it touches:**

| Gap | Travellers | What it needs |
|---|---|---|
| Emergency numbers are from Wikipedia, not yet checked against each country's official source | all 14 (0 of 250 countries checked) | A reviewer per destination (GLB-04 process in `content/registry/SOURCES.md`); start with the launch destinations |
| Help's "More numbers" text is the English source text | 9 of the 11 non-English travellers | Translation of 244 notes into 17 languages, reviewed; until then they stay one tap away |
| The interpreter does not offer the traveller's or the destination's language | 3: Kazakh (kk), Swahili (sw), Nepali (ne), Icelandic (is); across the registry the first local language is offered for 187 of 250 countries | Gemini Live's language list decides; widen when Google documents more |
| No interface in the traveller's phone language (English shown) | 2: Kazakh, Swahili | A new interface language is 459 strings; 73 % of countries have one of the 18 as first language |
| Families: stays are searched for the adults only | 1 (Lima, two children) | Children are child cards, not trip travellers; decide whether trips should count children |
| Everyday short names CLDR lacks ("阿联酋" for the UAE, "韓國" in Taiwan) and cities that are not time-zone cities (Kyoto, Osaka, Hanoi in Russian) | 3 | A small hand-kept alias list, or a city dataset (GeoNames, CC BY 4.0, is not reachable from here) |
| App Store not available in Bangladesh (Apple's page, 2026-12-06) | 1 (Dhaka) | Nothing in the app: Android only there; worth confirming before marketing in Bangladesh |

**Not claimed here (PHONE):** Lina understanding speech in each language, the interpreter in a noisy room, medicine
reminders ringing on a locked phone, sharing a ride record.  They need the real phones (checks listed in
`docs/PROGRESS.md`) or Lina's live service, which runs on the free testing tier.

**Not reachable yet:** 63 requirements belong to features not built (navigation and transit, local knowledge, camera
translation of signs and menus, offers, revenue, trusted contacts).  The table at the end names each one's package.
As each is built, a step joins these journeys.
