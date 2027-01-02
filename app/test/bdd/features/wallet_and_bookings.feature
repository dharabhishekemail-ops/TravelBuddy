Feature: Wallet: tickets, passes, bookings, documents, and buying them
  Lina as inventory keeper: she knows what I carry, presents the right item at
  the right moment, and never shows an expired or someone else's ticket as
  valid.  Wallet v1 (WP-17, 27-Dec-2026) runs the expired-pass and family
  scenarios; reading tickets (OCR), times of day and buying (WP-19, WP-33)
  are still @pending.

  @WAL-01 @ART-01 @ART-04 @ART-05
  Scenario: Import a ticket from a photo and confirm the important fields
    Given I photograph a paper rail ticket
    When the app reads it
    Then date, train, car and seat are shown for me to confirm before saving
    And the original image is kept

  @WAL-02 @WAL-07 @HUM-03
  Scenario: "Show my train ticket" shows the right one, now
    Given I hold tickets for today 18:10 and tomorrow 09:00
    When I ask Lina "Show my train ticket"
    Then the screen opens today's 18:10 ticket full screen with its code
    And Lina names the same train, time, car and seat

  @WAL-03 @WAL-06 @DAT-02
  Scenario: An expired pass is never presented as valid
    Given my museum pass expired yesterday
    When I ask Lina "Show my museum pass"
    Then the screen marks it EXPIRED with the date
    And Lina says it has expired and does not say "here is your pass"

  @WAL-07 @ACC-05
  Scenario: A family's tickets: each person sees their own
    Given tickets for me, my mother and my son on the same train
    When I ask Lina "Show my mother's ticket"
    Then her ticket is shown, with her name, not mine

  @WAL-04 @WAL-05 @DAT-04
  Scenario: Buying a ticket never happens without my tap, and never twice
    Given flights can be booked in test mode
    When I ask Lina to book the 09:00 flight from DAC to MOW
    Then the screen shows the full price with every fee, the cancellation terms, the baggage and the traveler names
    And nothing is booked until I tap to confirm
    And a booking is shown as booked only after the provider confirms it
    And a fare already ordered is never ordered again, and I am told to check my email

  @pending @ART-02 @ART-03 @ART-06
  Scenario: Reading a menu or sign live keeps its meaning and structure
    Given the camera shows a printed menu with prices
    When I freeze the picture
    Then each dish keeps its own price in the translation
    And untranslated parts are marked, not hidden
