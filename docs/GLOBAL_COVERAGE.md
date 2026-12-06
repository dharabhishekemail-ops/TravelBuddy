# TravelBuddy - global release from day one

Written 6 December 2026 after Abhishek's decision: a global release with everything supported, not a Japan
pilot.  iOS and Android ship together (the Apple Developer account exists).  Fixed cost stays near zero.

The specification of record is Requirements v1.2 in full.  This document describes how each requirement is
delivered worldwide at near-zero cost and in what order; it does not remove any of them.

## 1. What "global" can honestly mean for a solo product

Requirements v1.2 already says it: "Every country and territory is in the product scope.  Each service is
activated when destination data, language quality, billing, compliance and support for that market are ready"
and "publish exactly what works today for each language, script, pair and device capability" (GLB-01 to
GLB-06, section 15).  So the global release is built as three layers, and the app always shows the traveler
which layer a destination or language is in.  Nothing is hidden and nothing is claimed that is not true.

| Layer | Meaning | How it is produced | Cost |
|---|---|---|---|
| **Available** | The app is purchasable in the market, the interface is in the traveler's language, the guide converses and interprets in the pair, routing works where Google covers transit, the emergency card exists | Automatically, from data and the model, for every country and the full language list the model supports | Near zero |
| **Reviewed** | A person who speaks the language has read the emergency, purchase and safety copy and tested interpretation on real speech; the destination's help card has been checked against official sources | Claude's review first, then a native speaker (free: friends, testers, community); recorded in the coverage registry with date and reviewer | Time |
| **Verified in the field** | A real traveler has used the app in that destination and the session log confirms the core journey worked | Grows one traveler at a time from real trips; the first destinations will be where the first customers go | Nothing beyond what customers pay |

Store listings, the app and the help cards state the layer plainly: "Machine-translated, not yet reviewed by a
Bengali speaker" is a sentence a traveler can trust.  "Everything supported" without a label would be a false
claim, and the first bad review for a mistranslated emergency number would be deserved.

## 2. Coverage by capability on day one

| Capability | Day-one reach | Limit and fallback |
|---|---|---|
| Store availability | All App Store and Google Play countries where paid apps are sold (about 175 and 190 respectively; the stores publish the lists). Mainland China is iOS only, with no Google services | Pricing by store tier; both stores convert and collect tax |
| Interface language | Every language the model translates well, generated from English ARB files by Claude and checked by a round-trip test; the stores accept 39 (Apple) and about 80 (Google) listing locales | Right-to-left layouts (Arabic, Hebrew, Persian, Urdu) and Indic shaping are tested in CI with screenshots |
| Conversation and interpreter pairs | Any pair the model handles; quality is uneven and is labelled by the registry (model-supported / reviewed) | Low-resource pairs offer text and phrase cards first |
| Speech recognition on device | iOS about 50 locales, Android about 60 to 70 depending on the Google speech package | Other languages use cloud audio understanding, metered against the pass |
| Speech synthesis on device | About 60 languages on Android's Google engine, about 40 on iOS, voice quality varies | Missing voices fall back to captions, or to cloud synthesis as a paid add-on later |
| Camera OCR on device | ML Kit v2 reads Latin, Chinese, Devanagari, Japanese and Korean scripts | Bengali, Arabic, Thai, Cyrillic, Greek, Hebrew and other scripts go to the model's vision path (metered) |
| Transit routing | Google Routes transit where it exists (most large cities worldwide; weak in parts of Africa, Central Asia and rural areas) | Walking and driving everywhere; the app says "no transit data for this area" rather than guessing |
| Emergency numbers and help cards | Every country from public datasets (112, 911, 999 and national variants, visitor hotlines where published), compiled by Claude from official sources and flagged "compiled from official sources on date, not yet reviewed" until a reviewer signs | Border and uncertain-country prompt as SAF-01 requires |
| Time zones, currencies, formats | All of them, from the IANA database and CLDR, which Flutter ships | None |
| Local avatar (CON-01, CON-04) | One default guide with regional appearance and voice options at first release; mouth and expression motion driven by speech in Rive | Per-destination rights-cleared characters are added as the registry marks destinations reviewed; the requirement stays open until then |
| Local stories and discovery (LOC-02) | Model-generated from public knowledge, labelled as such, at first release | Curated, reviewed material per destination follows with the reviewed layer; folklore labelled; closed-venue hours unknown unless sourced |
| Hotels, bookings, venue calls, merchants, agencies (LOC-05, WAL-05, ADV, REV-04) | Link out at first release | These are SCALE-tagged in v1.2 and follow in ship-decision step 3 ("add transport and partner depth"), exactly as the document sequences them; nothing is removed |

## 3. What global adds to the human list

Beyond the zero-cost plan's division of labour, these are new and only you can do them.

1. **EU trader status.**  Apple requires trader status and verification for any paid app on EU storefronts, and
   displays a contact address and phone number to EU users; apps without it were removed in February 2025.
   Google Play has an equivalent Digital Services Act declaration.  You either provide a contact address and
   phone to be shown publicly, or you exclude the EU from the first release.  Decide before the first submission.
2. **Age rating questionnaire** in both stores (IARC on Google, Apple's rating form).  I prepare the answers.
3. **Privacy policy covering GDPR (EU and UK), India's DPDP Act, Japan's APPI, California's CCPA, Brazil's
   LGPD** and the stores' data-safety forms.  I draft all of it; you publish it under your name and are the
   data controller.  No lawyer is required to start, but a review before the EU goes live is wise and can wait
   for revenue.
4. **Export and sanctions.**  Both stores exclude sanctioned countries automatically; you select all remaining
   countries in each console.
5. **Tax.**  The stores collect VAT and sales tax in most markets; India needs your GST position for payouts;
   the US needs a W-8BEN in both consoles.  Payout bank details in both.
6. **Native speaker reviews** for the "Reviewed" layer: ask friends, testers and early customers.  I provide a
   one-page review sheet per language with the exact strings to check.

## 4. Pricing worldwide

One product: a 10-day trip pass.  Set the base at USD 5.99 (about INR 499) and let the stores' tier tables
localise it; India and other low-price markets get their regional tiers automatically.  Test USD 5.99 against
USD 8.99 as the documents' two-price experiment.  A 3-day pass at USD 2.99 and an annual frequent-traveler
pass at USD 29.99 are the second and third products.  Net to you after store fees is 85 % of the local price
excluding tax.  Per-trip delivery cost does not change with geography except that cloud speech and vision
fallbacks (for languages without on-device support or scripts outside ML Kit) raise it toward the upper end of
the INR 65 to 150 range, which the per-pass quota bounds.

## 5. What global does to the economics

It widens the funnel from 330,000 Indian visitors to Japan a year to about 1.4 billion international arrivals
a year worldwide.  The INR 10 lakh a month goal needs roughly 30,000 to 48,000 passes a year, which is three
passes per hundred thousand arrivals.  That is a plausible number for a product that is in every store, in
every language, and ranks for "travel interpreter" and "trip companion" searches in sixty languages, at zero
marginal cost per language.  It is not a plausible number for a product nobody finds.  Breadth is cheap for
software and expensive for trust; the layer labels in section 1 are how the two are reconciled.  Distribution
remains the unsolved problem, and the study's channels (agencies, organic store search, content) still apply,
now in every market where you can find a partner.

## 6. Build order under the global plan

The architecture is destination-agnostic and language-agnostic from the first commit; nothing is hard-coded
to Japan or Bengali.  Japan and Bengali-English-Japanese remain the first **reviewed** pair and destination
because they are what you can test yourself, not because the app is limited to them.

1. **Registry first.**  A versioned table of every country and territory (UN M49 and ISO 3166), every language
   (BCP 47), each store's market list, emergency numbers, time zones, currencies, on-device speech and OCR
   support, Google transit availability, and the layer each combination is in.  It ships inside the app and is
   refreshed from the Worker without a release (GLB-01, GLB-04).
2. **Core features**, each built against the registry, never against a destination: trip and routing, chat,
   interpreter, camera translation, wallet, reminders, medication, help cards, provenance labels.
3. **Localization pipeline.**  English source strings, machine translation by Claude into every target, round-
   trip check, RTL and long-string screenshot tests, reviewer sheet per language.
4. **Store pipeline.**  iOS and Android builds in CI, listings generated in every supported locale, age rating,
   data-safety answers, DSA fields, all-countries selection.
5. **Pay and publish**, both stores, all countries you approve, with the EU decision made.
6. **Grow the Reviewed layer** one language and destination at a time from where customers actually go.

Phase 0 (the zero-cost demand test) stays, but its landing page is in English plus Bengali and its interviews
include travelers to any destination, so the pre-order signal is global too.
