# Lina: everything by conversation, and the screen agrees (HUM-03, HUM-04)

Design note, 14-Dec-2026.  Screens: design canvas, page "Lina · talk to do anything"
(https://claude.ai/artifact/DH6Smr6RZAXrcVtMVAh7dq).

## The rule

**What Lina says is what the screen shows.**  There is one set of actions in the app.  A button and a request to
Lina run the same action, with the same checks, so they cannot disagree.

```
 touch ──► Action ◄── Lina (speech / text, any language)
             │
             ├─ runs on the app's own state (trips, wallet, reminders, child cards, settings)
             ├─ the screen shows the result (the same screen a tap would open), marked "by Lina", with Undo
             └─ Lina says the result, from the action's result - never from her own guess
```

## The parts

1. **Action registry** (`lib/core/action_registry.dart`, actions in `lib/core/app_actions.dart`).  Each thing a screen can do is declared once: a name
   (`trip.addItem`), its typed parameters, a description the language model reads, a risk level, and the function
   that runs it.  The screens call these functions instead of doing the work inline.  Tests scan the app's code and
   fail if a screen changes data any other way, or if an action that changes something has no screen that uses it
   (HUM-03 acceptance 1; the recorded spoken requests come with WP-11).
2. **Risk levels.**  *Look* (show a ticket, open a map) runs at once.  *Change* (add a trip item, set a reminder)
   runs at once and shows Undo.  *Commit* (pay, book, send, share location, call) is prepared and shown; only the
   traveler's tap runs it.  Lina is told the level and words her answer to match ("I've prepared it, tap Send").
3. **Presenter.**  Every action result names what to show: a screen and the item or step to highlight.  The app
   opens it beside the conversation (UX-01: the useful prop).  For a route, Lina speaks one step at a time and the
   presenter highlights that step; the words and the highlight come from the same step list.
4. **Conversation engine** (WP-11).  A multilingual model with function calling receives: the traveler's words
   (speech recognised on the phone where the language allows, else in the service), the list of actions with their
   descriptions, and the consented context (trip, place, time, the current screen, a camera frame when the traveler
   asks with the camera open).  It answers with action calls and words.  The app runs the calls through the
   registry, then lets Lina speak the result.  She answers in the traveler's language; the screen stays in the app
   language.
5. **Memory** (HUM-04).  Facts the traveler allows Lina to keep (name, allergy, preferences, emergency contact) are
   stored on the phone only, listed on "Lina and you", editable and erasable at once.  Nothing is sent except what a
   single request needs.
6. **Honesty.**  An action that does not exist yet is not invented: Lina says she cannot do it yet and the presenter
   shows where it is on screen.  She never reports something done before the action returned success.

## What can be built now, and what waits

| Step | Needs | Status |
|---|---|---|
| Name in the app, greeting, labels in 18 languages | nothing | done 14-Dec-2026 ("Meet Lina": she cannot hold a conversation yet, so the button does not promise one) |
| Action registry for the existing screens and the parity tests | nothing | done 14-Dec-2026: `lib/core/action_registry.dart`, `lib/core/app_actions.dart`; 23 actions (app, trips, medicine, settings, child cards); every screen change goes through them (a test scans the code); look / change / commit levels; Lina's commit requests are prepared for a tap through the existing DAT-04 gate; changes by Lina carry Undo; the declarations an AI model calls are generated from the same specs. Not offered to Lina, by design: typing a medicine (MED-01) and photo files |
| Presenter (open and highlight from an action result) | registry | done 16-Dec-2026: `lib/core/presenter.dart`; every result of a request (`ActionRegistry.invoke`) reaches it, a tap does not move the screen; the home shell opens every screen an action can name, closing pages on top one at a time and only if they agree to (an editor that is saving holds the screen and the presenter reports nothing shown), keeping the guide's page for a request about Lina and leaving a page already opened for the same request; a named trip is marked on the Trips list and scrolled into view; an item that is gone opens its list and the presenter reports what was really shown, so Lina never describes something not on screen. Step-by-step route highlighting waits for the maps source (WP-20) |
| "Lina and you" screen: her name, your name, tone, memory list | nothing | done 15-Dec-2026: `lib/guide/guide_profile.dart`, `guide_profile_screen.dart`; reached from More and the guide screen; seven actions (guide.profile, setName, setCallMe, setTone, remember, forget, forgetAll; remembering and forgetting everything need a tap); her greeting uses your name; tone and memories say honestly that they take effect once she can talk |
| Conversation engine, speech recognition, any language | the model key and budget (WP-11, Abhishek's cost decision) | waiting |
| Camera context in conversation | WP-11 and HUM-02 | waiting |
| Routes and maps (the ticket office example) | a maps and transit source (WP-20, cost decision) | waiting |
