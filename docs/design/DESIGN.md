# TravelBuddy design direction (direction B approved by Abhishek, 14-Dec-2026)

The target look and feel, drawn as a clickable phone prototype:
https://claude.ai/artifact/DH6Smr6RZAXrcVtMVAh7dq (six screens: guide home, ask with the camera, interpreter,
trip, help and SOS, the guide's look and voice).  The app's current screens are functional prototypes with
default styling; they are rebuilt to this direction screen by screen once Abhishek approves it (WP-29, UXQ-01).

## Refinement (29-Dec-2026): "Calm dark, premium"

After the first rebuild Abhishek judged the screens "not award winning".  Two directions were drawn on the
design canvas https://claude.ai/artifact/HPXHa6m3qz1HAy1pjxtT3U (A light and editorial, B calm dark and
premium; Today, Trip, Help, Shared costs each) and he chose **B**.  It keeps direction B's idea (dark, the
guide's face first) and replaces its palette and type.  These tokens are in `app/lib/theme/tb_theme.dart`.

| Token | Value | Use |
|---|---|---|
| night | `#0F1014` | app background (warm near-black) |
| raised / raised-2 | `#1A1C22` / `#22252C` | cards, row groups, the floating tab bar / inputs, pressed |
| line | `#2A2D35` | thin dividers between rows |
| text / text-muted | `#F4EFE6` / `#A3A8B4` | ivory primary text / secondary text |
| gold | `#E9B872`, text `#14151A` on it | the one accent: the main button per screen, the Talk button, links, the active tab |
| live | `#7FD6A4` | the guide's live dot, money owed to you |
| emergency | `#C2352B` fill, white text | the emergency call buttons only |
| light variant | ground `#F7F3EC`, ink `#14151A`, muted `#5B5F68`, bronze `#8C5B14` | chosen in Settings |
| type | Fraunces (serif, weight 500, upright, optical size = font size) for headings; Inter 400-600 for everything else; scripts Fraunces lacks fall back to Inter, then the phone's fonts | |
| radii | 28 (hero), 22 (cards and row groups), 24 (call buttons), pill buttons, 36 (tab bar) | |

Layout rules: no explanatory paragraphs on a page (a line, or nothing); quiet rows with thin dividers instead of
many boxes (`app/lib/widgets/tb_rows.dart`); one gold action per screen; large numbers in the serif; long or
secondary details one tap away, except what Lina may quote when she opens the screen (it opens with her).
Text grows nonlinearly with the phone's text size (`TbTextScaler`), so headings stay larger than body text.

## Decision (14-Dec-2026)

Abhishek chose **direction B, "Night, face to face"** of three home-screen directions (canvas page
"Directions v2"): a dark, calm interface where the guide's realistic face (WP-28, on-phone renderer) fills the
top of the home screen like a video call, with what she says in large type below and one clear next step.
Every screen follows it (canvas page "Direction B").  The light first draft is superseded.

### Direction B tokens, first version (replaced by the 29-Dec refinement above)

| Token | Value | Use |
|---|---|---|
| night | `#0C1020` | app background |
| raised | `#171C2E` (or white at 7 % over night) | cards, sheets, tiles |
| raised-2 | `#1F2538` | pressed and selected surfaces, inputs |
| text | `#F4F6FB` | primary text (17:1 on night) |
| text-muted | `#A7B0C6` | secondary text (8:1 on night) |
| primary-action | `#F4F6FB` pill with `#0C1020` text | the one main action per screen |
| voice | `#0F5BD8` | the talk button and the guide tab |
| link | `#9CC0FF` | links and secondary actions |
| sunset | `#E8603C` | the guide's dot and accent only |
| live | `#5BD69A` text on `#12301F` | LIVE |
| caution | `#F5C76B` text on `#33280F` | cached, estimated, confirm-this |
| emergency | `#C62828` fill, `#FFD7D7` text on `#3A1416` tint | emergency numbers and Help only |

Tabs: Today · Trips · Guide (round talk button, centre) · Wallet · Help.

## Principles

1. **Calm and confident.**  One blue for actions, a sunset accent only for the guide's warmth, red only for
   emergencies.  Lots of air; one primary action per card.
2. **The guide speaks first, briefly, then gets out of the way** (HUM-01).  The home screen leads with what
   matters now (the next train), not a menu.
3. **Every live fact shows its source and freshness** (DAT-02): LIVE, SCHEDULED, ESTIMATED, UNKNOWN chips;
   "What I used" under camera answers.
4. **Safety two taps away on every screen, offline, without a pass** (SAF-01): Help tab, red only there.
5. **Context over menus** (HUM-02): the camera answer combines what it sees, where you are and your trip, and
   asks you to turn rather than guess.
6. **Accessible as drawn**: 44 pt touch targets, 4.5:1 text contrast, works at 1.5x text in all 18 languages,
   colors that must be told apart also differ in lightness.

## Tokens

| Token | Value | Use |
|---|---|---|
| ground | `#F7F6F2` | app background (warm off-white) |
| surface | `#FFFFFF` | cards, sheets, tab bar |
| ink | `#111827` | primary text |
| muted | `#5B6475` | secondary text (6:1 on white) |
| night | `#12172B` | trip header, interpreter's other half, discreet SOS |
| primary | `#0F5BD8` | actions, selected tab, links |
| primary-soft | `#E7EEFC` | AI badge, icon tiles |
| sunset | `#E8603C` | the guide's accent (dot, divider); never for actions |
| sunset-soft | `#FDE7DD` / `#FFF6F2` | guide suggestions |
| live | `#1B7A43` on `#E6F4EC` | LIVE status |
| caution | `#7A4B00` on `#FFF4E5` | cached or estimated values; critical-detail confirmation |
| emergency | `#C62828` | emergency numbers and the Help tab only |
| radii | 28 (hero), 22 (cards), 16-18 (rows), pill buttons | |
| type | Plus Jakarta Sans 700-800 headings; Inter 400-600 body; Noto Sans JP / Bengali etc. per script | |

## The guide

- Original illustrated guides per destination (CON-01): for Japan, **Aiko** and **Ren**.  Appearance, voice
  and language are separate choices.  Always labelled "AI guide".  Speech-driven motion in Rive (WP-12).
- Tone: Professional, Friendly (default), Playful (CON-03; playful and anything affectionate only for adults).
- Voice rules: `content/persona/README.md`.
