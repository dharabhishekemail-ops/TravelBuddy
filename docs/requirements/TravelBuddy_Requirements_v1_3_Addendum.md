# TravelBuddy Product Requirements v1.3 - Addendum

**Status:** approved by Abhishek Dhar on 8-Dec-2026 ("fold it in PRD and Requirements to be implemented").
**Relation to v1.2:** v1.2 (`TravelBuddy_Product_Requirements_v1_2.pdf`, 92 requirements, UC-01 to UC-69) stays
the specification of record, unchanged.  This addendum adds 19 requirements and use cases UC-70 to UC-83 (HUM-03,
HUM-04, UC-82 and UC-83 added on 14-Dec-2026 at Abhishek's request, below).
Together they are v1.3.  Where an item extends a v1.2 requirement, that requirement's acceptance conditions still
hold in full.  The tags and the four ship-decision steps work as in v1.2: PILOT, then BOTH, then SCALE.

Every rule in v1.2 applies here too:

* sourced facts with a status (DAT-02);
* no confident "safe" or "unsafe" label (SAF-03);
* clear AI identity (CON-01);
* age-appropriate defaults (SAF-05);
* explicit, revocable, time-limited sharing (SAF-04, PRV-01);
* medicine and exact-location data kept out of analytics (MED-04, PRV-02);
* every string in every shipped language (GLB-02).

## Product intent (Abhishek, 8-Dec-2026)

TravelBuddy must feel **human-like**: organic, friendly, warm and confident, so that people trust it.
**Contextual information, suggestions and help are of paramount importance.**  Example: a traveler points the
camera around and asks "where is the ticket kiosk?".  The guide gathers enough context to answer usefully: what
the camera sees, where the traveler is, the trip and the plan for today.  The product is user-centric: UX and UI
must be top-notch.  Safety features for solo travelers, women, children and groups are part of the product.

## HUM - Human-like, contextual companion

**HUM-01 PILOT - Human-like voice and manner.** Extends CON-01, CON-02 and CON-03.
The guide speaks like a warm, capable local friend:

* short, natural sentences; it acknowledges what the traveler said and answers the actual question first;
* one useful follow-up offer at most;
* it remembers the conversation and the trip within the session;
* it changes tone with the situation: calm and direct in a problem, lighter while exploring.

The persona is written down (`content/persona/`) per language and versioned with prompts (NFR-05).
It never claims to be human.
*Accept when:*

* In a blind rating of 30 scripted exchanges per reviewed language, reviewers score "sounds natural and
  friendly" at 4/5 or better on average.
* No answer contains filler disclaimers or repeats the question back.
* The AI disclosure is still present.
* A stressful scenario (a lost passport, SAF-02) gets calm, step-by-step wording, not jokes.

**HUM-02 PILOT - Contextual camera help.** Extends LOC-01, ART-01 and DAT-02.
When the traveler asks for something with the camera open ("where is the ticket kiosk?", "which exit?",
"is this my platform?"), the guide combines:

* what the camera frame shows (signs, machines, text, landmarks);
* the consented location;
* the active trip and today's plan;
* reviewed local knowledge.

It then gives a specific, oriented answer, for example: "The ticket machines are on your left under the blue
きっぷ sign; for Osaka choose ¥580."  If the frame does not show enough, it asks for one specific movement
("turn a little left") or one clarification, rather than guessing.  A critical detail it is unsure of is
confirmed before it is stated (INT-03, ART-04): a platform, a fare or an exit number.
*Accept when:*

* Recorded test scenes are answered correctly or with one useful clarification, in four kinds of place: a
  station concourse, an airport, a museum entrance and a street with similar signs.
* A scene that does not contain the asked-for thing never gets an invented location.
* Every fact in the answer carries its source status.
* The frame is not stored unless the traveler saves it (ART-06).

**HUM-03 PILOT - Everything by conversation, and the screen agrees.** Extends CON-02, UX-01 and the v1.2 promise
"one conversation controls maps, tickets and guidance".  Added 14-Dec-2026 (Abhishek: "whatever can be done via GUI
can be done over natural language spoken in any language conversing with her"; "we don't want GUI to say something
else and she is doing something else").

* Every action a screen offers can also be asked of the guide, by voice or typing, in any language the app supports
  for conversation; the guide answers in the traveler's language.
* Screen and guide use one set of actions: a request to the guide runs the same action as the button, with the
  same checks, so their results cannot differ.
* What the guide says is what the screen shows.  When she answers ("find me the nearest ticket office"), the screen
  opens the same map, route, ticket or card, and the step she is speaking is the step highlighted.  When she changes
  something (a trip item, a reminder), the change appears at once, marked as made by the guide, with Undo.
* Consequential actions (paying, booking, sending a message, sharing location, calling) are prepared by the guide
  and need the traveler's tap on screen (SAF-01, PRV-01); she never says something was done before it was.
* Where she cannot do something yet, she says so and shows where to do it on screen.
* Context she may use, each only as consented: the active trip, the place (LOC-01), what the camera shows
  (HUM-02), the time and the conversation so far.

*Accept when:*

* An automated check finds an action for every control on every screen, and a recorded request for each action in
  English, Bengali and Japanese that runs it.
* For a set of recorded spoken requests, the screen state after the guide's answer equals the state after doing the
  same by touch, and her spoken words match what the screen shows.
* A consequential action asked by voice is never completed without a tap.

**HUM-04 PILOT - A personal guide.** Extends CON-01, CON-03 and CON-05.  Added 14-Dec-2026 (Abhishek: "make her
personal").

* The guide has a name (Lina, written in the script of the app language) and, with consent, calls the traveler by
  the name they choose.
* The traveler can change her name, tone (CON-03) and voice, independent of the app language.
* She remembers what the traveler allows (for example an allergy, a travel preference, an emergency contact),
  only on the phone, and shows that memory as a list that can be edited or erased at once (PRV-01, PRV-02).
* She greets and suggests from the traveler's day (the next train, a due reminder), briefly (HUM-01).
* She is always shown and introduced as an AI guide, never as a person (CON-01).

*Accept when:*

* A traveler sets their name and a remembered fact, sees both used in the next exchange, then erases them and
  they are no longer used or stored.
* Her name, tone and voice can be changed without changing the app language, and the changes survive a restart.

## UXQ - Experience quality

**UXQ-01 PILOT - Top-notch, user-centric UX.** Extends UX-01, UX-02 and PRV-04.
Every screen meets a written quality bar (`docs/UX_QUALITY_BAR.md`):

* reachable one-handed;
* touch targets at least 48 dp / 44 pt;
* no clipped or overlapping text at 320 pt width with 1.5× text in every shipped language;
* screen-reader labels and order checked;
* motion respects reduced motion;
* every primary task reachable in three taps or by voice;
* empty, loading, offline and error states designed, not left blank;
* consistent visual language.

*Accept when:*

* Automated screenshot and accessibility checks pass in CI for every screen and language.
* A moderated usability test with at least five travelers per pilot language reaches task success of 90 %
  or better for the five core tasks: start a trip, ask the guide, find a ticket, get help, set a reminder.
* Each issue found is fixed or recorded with a decision.

## SOL - Solo travelers

**SOL-01 BOTH - Check-in timer.** Extends SAF-04.
The traveler sets a check-in ("ping me by 23:00").  If it is not answered within a grace period, the chosen
trusted contact receives the last known location, its time and accuracy, and the trip plan.  Before then, the
traveler is reminded and can extend or cancel the check-in.
*Accept when:*

* A missed check-in alerts the contact once.
* An answered or cancelled one sends nothing.
* A phone that is offline is reported as "no contact since …", distinct from a missed check-in (SAF-04).
* Sharing ends when the check-in ends.
* Delivery channels (Abhishek's decision, 9-Dec-2026): an in-app push when the contact has TravelBuddy, plus
  e-mail and SMS when the traveler has entered them for that contact.  The alert goes out on every configured
  channel, and the check-in screen shows which channels are configured and whether each one was sent.  SMS
  costs money per message, so its provider and a monthly spending cap are confirmed with Abhishek, with
  figures, before it is switched on.  Until then SMS is shown as "not available yet", never as sent.

**SOL-02 PILOT - Arrival briefing.** Extends LOC-04 and DAT-02.
On arrival in a new city or country, a short briefing:

* how to reach the booked stay, with a typical fare range for taxis and public transport;
* where to get a SIM or eSIM and cash;
* common visitor scams and etiquette, from reviewed sources;
* the local emergency and visitor-help numbers (SAF-01).

*Accept when:*

* The briefing works offline once the destination pack is downloaded.
* Every price and rule shows its source and date.
* A destination without reviewed content says so instead of improvising.

**SOL-03 BOTH - "Is this normal?" check.** Extends SAF-03.
The traveler describes a situation, or photographs it (a taxi meter, a price list, a street offer).  The guide
gives a calm, sourced read: what is usual there, what would be unusual, and what to do next.
*Accept when:*

* The guide never labels a person, place or offer as safe or unsafe with false confidence.
* It states its basis and its uncertainty.
* It always offers the next action and, where relevant, the help card.

**SOL-04 BOTH - A safer way back.** Extends TRP-01 and SAF-03.
For a trip back at night, the guide offers route options it can describe from sources: main roads, staffed
stations, places open late along the way, and taxi ranks.  It also offers to start a check-in (SOL-01).
*Accept when:*

* No route is called "safe".
* Every attribute shown has a source and freshness.
* Missing data is shown as unknown.

## WSF - Women's safety

**WSF-01 BOTH - Discreet SOS.** Extends SAF-01, SAF-03 and SAF-04.
A discreet trigger that the traveler sets up in advance (for example a repeated button press or a hidden
shortcut) does three things:

* starts live location sharing with chosen contacts for a limited time;
* can show a realistic fake incoming call to help the traveler leave a situation;
* puts the emergency dialer one deliberate tap away.

It never dials emergency services by itself.
*Accept when:*

* The trigger works from the lock screen where the platform allows it, and with no connection it queues the
  share.
* Sharing ends on time or on cancel.
* A false trigger can be cancelled silently.
* No screen claims that help has been dispatched (SAF-02).

**WSF-02 BOTH - Ride record.** Extends WAL-01 and SAF-04.
Before getting into a taxi or ride-hail car, the traveler photographs the car and its number plate, or enters
them.  The record is kept with the trip, and can be shared with a contact together with the trip's live
progress until arrival.
*Accept when:*

* The plate is read and confirmed by the traveler (ART-04).
* Sharing stops on arrival or cancel.
* The record is deletable (PRV-02).

**WSF-03 BOTH - Local norms for women travelers.** Extends LOC-02 and SAF-03.
Reviewed, sourced guidance per destination:

* dress expectations at sites;
* women-only carriages and their hours;
* where to get help;
* local harassment-reporting routes.

*Accept when:*

* Each item cites its source and date.
* Unreviewed destinations are labeled as such.
* The tone is factual, never alarmist.

## KID - Children's safety

**KID-01 PILOT - Child card.** Extends SAF-02 and SAF-05.
Per child traveler (ACC-05), an offline card in the local language and in English.  It holds the child's
photo, name, age, allergies or medical notes, the parent's phone number and the hotel.  The parent can show
it on screen, share it or print it.  It works offline and without a pass.
*Accept when:*

* The card renders in every shipped language offline.
* The child's data never reaches analytics or partners (PRV-02, SAF-05).
* Deleting the child removes the card and its copies.

**KID-02 BOTH - Meeting points.** Extends LOC-01.
At a busy place (a station, theme park or market), the parent picks and photographs a meeting point.  The
guide saves it with directions and can explain it simply to the child.
*Accept when:*

* The meeting point is available offline.
* It is shown on the child card while the visit lasts.
* It expires with the visit.

**KID-03 BOTH - Family-friendly services.** Extends LOC-04 and TRP-01.
Search and suggestions cover family needs:

* toilets and baby-changing rooms;
* nursing rooms;
* stroller-friendly routes and lifts;
* child fares and free ages;
* family-suitable food.

*Accept when:*

* Each attribute shows its source status.
* A route with stairs only is flagged for a stroller.
* Child fares are labeled as estimated unless sourced.

## GRP - Group travelers

**GRP-01 BOTH - Shared itinerary.** Extends ACC-05 and TRP-07.
A trip can be shared with fellow travelers by an invitation they accept.  Changes reach everyone, each
change shows who made it, and conflicting edits are resolved explicitly.
*Accept when:*

* Two people editing the same item see a conflict prompt, not a silent overwrite.
* A member can leave, and that member's access ends.
* The trip works offline and syncs later.

**GRP-02 BOTH - Shared costs.** Extends WAL-01 and DAT-02.
The group records expenses in any currency, with the conversion rate's source and date, splits them equally
or by share, and sees who owes whom.
*Accept when:*

* Totals reconcile exactly in a test with mixed currencies.
* Rates show their source and time.
* The ledger works offline and can be exported.

**GRP-03 SCALE - Where is everyone, and regroup.** Extends SAF-04.
Opt-in, time-limited location sharing within the group, plus a regroup point with walking times for each
member.
*Accept when:*

* Each member opts in individually.
* Sharing expires and can be revoked.
* Offline members are shown as last seen, not as present.

**GRP-04 SCALE - Group decisions.** Extends LOC-03.
The guide proposes options (where to eat, what to see next), members vote, and the guide uses the outcome,
taking into account time, distance and members' needs.
*Accept when:*

* Votes are counted correctly.
* A member's accessibility or dietary need, already declared, excludes options that conflict with it.
* The guide explains the choice.

## New use cases

| UC | Requirement | Scenario |
|---|---|---|
| UC-70 | HUM-01 | A traveler chats while walking; the guide answers briefly and warmly, then switches to calm steps when the traveler reports a lost wallet |
| UC-71 | HUM-02 | At a busy station, the traveler pans the camera and asks for the ticket kiosk and the right fare |
| UC-72 | UXQ-01 | A first-time traveler completes the five core tasks without help in the usability test |
| UC-73 | SOL-01, SOL-04 | A solo traveler returns late, takes the suggested route and answers the check-in on arrival |
| UC-74 | SOL-02 | A traveler lands at night and gets the arrival briefing offline |
| UC-75 | SOL-03 | A traveler photographs a taxi meter and asks whether the fare is usual |
| UC-76 | WSF-01, WSF-02 | A woman records her ride, feels uneasy, and silently triggers SOS sharing |
| UC-77 | WSF-03 | A traveler checks dress rules and the women-only carriage before a temple visit |
| UC-78 | KID-01, KID-02 | A parent sets a meeting point at a theme park, and a lost child is reunited using the child card |
| UC-79 | KID-03 | A family finds a lift route and a baby-changing room at a station |
| UC-80 | GRP-01, GRP-02 | Four friends share a trip, change a booking and settle costs in two currencies |
| UC-81 | GRP-03, GRP-04 | A group splits up in a market, regroups and votes on dinner |
| UC-82 | HUM-03 | A traveler asks in Bengali for the nearest ticket office; the map and the highlighted step follow Lina's words, then she adds a museum to tomorrow and the trip screen shows it with Undo |
| UC-83 | HUM-04 | A traveler tells Lina their name and nut allergy, she uses both, then the traveler erases them |

## Work packages

HUM-01 to HUM-04 go to WP-28, UXQ-01 to WP-29, SOL and WSF to WP-36, KID to WP-37 and GRP to WP-38 (see
`docs/WORK_PACKAGES.md`).  `tools/check_traceability.py` counts all 111 requirements of v1.3.
