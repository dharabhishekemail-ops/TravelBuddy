## Findings in short (30-Dec-2026, second day)

Yesterday's run (`JOURNEYS_20261229.md`) fixed destination search, country names, empty traveller lists, Lina's "self",
the budget currency and the booking links.  Today the same travellers were also played **through the screens** - taps and
typing from a fresh install to Delete everything, on a small phone, a phone and a tablet
(`app/test/bdd/features/traveller_workflows.feature`, run by CI with the app's real fonts) - which found what the
action-level journeys could not:

1. **The traveller was left off their own first trip** when they added a companion on a fresh install: no "You" existed
   yet to tick.  The trip editor now creates the traveller and ticks them.
2. **Only 26 currencies could be chosen** in the budget and expense editors: Peru, Egypt, Nigeria, Kenya, Kazakhstan,
   Taiwan, Nepal and Iceland could not pick their own.  A new currency picker offers every currency in the registry, the
   traveller's home, destination and trip currencies first, searchable by code or by country in the app's language.
3. **Everyday names CLDR lacks** ("阿联酋", "韓國") and major destinations that are not time-zone cities (Kyoto, Bali,
   Hanoi, Mecca, Cusco ...) are now found, from a small hand-kept list (`content/registry/name_aliases.json`).
4. **Lina stopped talking whenever a screen changed** (Abhishek on the iPhone, 29-Dec): the conversation now lasts across
   screens (a bubble while she shows something), and the still portrait no longer fakes lip movement.

BDD: 38 scenarios run against the real app (14 on 29-Dec), covering 34 of 119 requirements (14 before).

**Still open:**

| Gap | Travellers | What it needs |
|---|---|---|
| Emergency numbers not yet checked against each country's official source | all (0 of 250) | A reviewer per launch destination (GLB-04) |
| Help's "More numbers" text is English source text | 9 of 11 non-English | A reviewed translation of 159 countries' notes into 17 languages; they stay one tap away meanwhile |
| Interpreter lacks Kazakh, Swahili, Nepali, Icelandic | 3 | Gemini Live's language list |
| No interface in Kazakh or Swahili | 2 | A new interface language (459 strings each) |
| Stays searched for adults only when children travel | 1 | Abhishek's decision: should children count as trip travellers? |
| App Store not available in Bangladesh (Apple's page) | 1 | Nothing in the app; Android there |
