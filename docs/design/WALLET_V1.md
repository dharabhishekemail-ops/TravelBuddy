# Wallet v1 (WP-17): specified and built 27-Dec-2026

Why now: the Wallet tab was a placeholder and is out of the app until it is real (Apple guideline 2.1, commit
26cac2f).  This is the first version that can ship: on the phone only, offline, no partners, no OCR service.

## Requirements it meets, and how far

| Requirement | v1 | Left for later |
|---|---|---|
| WAL-01 import and organise | Photo of a ticket or pass (camera or photo library, `image_picker`, already approved); the original kept unchanged; title, kind, traveler, trip, valid from / until, notes entered or confirmed by the traveler | PDFs and share-sheet imports; reading the text automatically (on-device OCR, a library to review first) |
| WAL-02 explain and retrieve by voice | `wallet.find` for Lina: "show my train ticket" opens the best match | Highlighting fields read from the image |
| WAL-03 present safely | Full-screen original, brightness hint, works in airplane mode; EXPIRED shown on expired items, never presented as valid | Rotating QR codes (issuer hand-off) |
| WAL-06 lifecycle | Upcoming, valid today, expired from the dates; "used" marked by the traveler | Provider status updates |
| WAL-07 right item | A request with two possible matches asks which one; another traveler's item is named, never shown silently as yours | Unlock prompts |

## Data and storage (the child-card machinery, proven over many review rounds)

* `WalletItem {id, kind (ticket, pass, booking, document), title, travelerId?, tripId?, validFrom?, validUntil?,
  used, notes, photo}`; dates as calendar dates in the item's own sense (a rail pass valid until 18 April is
  valid all of that day).
* `WalletBook` on the pattern of `ChildCardBook`: one change at a time, unreadable data set aside and recoverable,
  deleted items scrubbed from backups, photos stored by file name (iOS moves the app folder on updates) and swept
  when no item uses them.  `FilePhotoStore` gets a folder parameter (`wallet`) instead of a copy.
* Stays on the phone; never sent to the server or to Lina's model except the facts an action returns (title,
  kind, validity, traveler name), as with every action.

## Actions (HUM-03: the screens and Lina use the same ones)

`wallet.list` (look), `wallet.find {query, travelerId?}` (look; opens the item or asks which), `wallet.save`
(commit; screens only for photos), `wallet.markUsed` (commit), `wallet.delete` (commit), `wallet.discardSetAside`
(commit).  Their declarations regenerate `worker/src/app_tools.json` (the fixture test).

## Screens (the design system of 25-Dec: tb_layout spacing, capped headings, PageColumn)

* Wallet tab back in the bar (More returns to the gear).
* List: sections Valid now, Upcoming, Expired (quieter, EXPIRED label); each row: kind icon, title, traveler,
  dates; empty state that explains what to add, with the add button.
* Add / edit: take a photo or choose one, then the fields; save only with a title.
* Item view: the original full screen (pinch to zoom), title and validity above it, EXPIRED in red when expired,
  "Mark as used", edit, delete with confirmation.

## Tests and checks

Book tests (recovery, photos, scrub), action tests, screen tests at 320 pt and 2x text, the BDD scenarios in
`wallet_and_bookings.feature` that v1 covers moved from @pending to running, the harness render at all sizes and
three languages, about 20 new strings in 18 languages.

## Estimate

One focused block of about 3 hours, then a TestFlight build and an Android build.

## Built (27-Dec-2026)

As specified, with these details settled while building:

* The storage machinery moved out of the child-card book into `core/photo_record_book.dart`
  (`PhotoRecordBook<T>`); the child cards and the wallet are thin subclasses.  The child-card tests ran unchanged.
* An expired item is shown under Used or expired, with a red banner naming the date, an EXPIRED stripe across
  the photo (also full screen), and no "Mark as used".  Expired wins over used.
* `wallet.find` scores the request's words against title, holder, notes and kind; among equal matches a usable
  item comes first; more than one usable match opens the wallet and returns them, so Lina asks which.
* The action-only rule test now also guards `save` and `delete` (it did not before), and covers the wallet.
* The date range picker sets both days; one day is a range of one.  Dates are the phone's calendar days.
