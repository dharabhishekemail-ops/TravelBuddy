Feature: Lina and the screen always say the same thing
  HUM-03: whatever Lina says, the screen shows, from the same data.  A
  scenario fails if Lina states any fact (a name, a number, a date) that is
  not visible on the screen she opened, or if she answers without an action.
  Lina's understanding is simulated (WP-11 not connected); the actions,
  facts, gate, presenter and screens are the real app.

  @HUM-03 @SAF-01 @UX-01
  Scenario Outline: Emergency numbers for my trip, asked in <language>
    Given a trip to Japan called "Kyoto in spring"
    When I ask Lina "<request>"
    Then Lina and the screen agree
    And the Help screen is open
    And Lina says "110"
    And Lina says "119"
    And Lina says "you press call"

    Examples:
      | language | request                        |
      | English  | What's the police number?      |
      | Japanese | 日本の緊急番号は？               |
      | Bengali  | জরুরি নম্বর কত?                  |

  @HUM-03 @SAF-01
  Scenario: The sync check itself catches a number that is not on the screen
    Given a trip to Japan called "Kyoto in spring"
    When I ask Lina "What's the police number?"
    Then Lina and the screen agree
    # Japan's note contains "#7119" and "#9110": a number inside other text
    # is not a number shown.
    And the sync check rejects a reply that also says "7119"
    And the sync check rejects a reply that also says "911"
    And the sync check rejects a reply that also says "999"

  @HUM-03 @SAF-01 @GLB-01
  Scenario: Emergency numbers for another country open that country's card
    Given a trip to Japan called "Kyoto in spring"
    When I ask Lina "What is the emergency number in Thailand?"
    Then Lina and the screen agree
    And the country screen is open
    And Lina says "191"

  @HUM-03 @SAF-01
  Scenario: Without a trip she asks which country instead of guessing
    Given no trip yet
    When I ask Lina "What's the police number?"
    Then Lina says "Tell me which country"
    And the Help screen is open

  @HUM-03 @UX-01 @ACC-05
  Scenario: Making a trip active marks it on the Trips screen
    Given a trip to Japan called "Kyoto in spring"
    And a trip to Italy called "Rome with Mum"
    When I ask Lina "Make Kyoto my active trip"
    Then Lina and the screen agree
    And Lina says "Kyoto in spring is now your active trip"

  @HUM-03 @ACC-05
  Scenario: Listing trips names exactly the trips on screen
    Given a trip to Japan called "Kyoto in spring"
    And a trip to Italy called "Rome with Mum"
    When I ask Lina "Show me my trips"
    Then Lina and the screen agree
    And Lina says "Kyoto in spring"
    And Lina says "Rome with Mum"

  @HUM-03 @ACC-01
  Scenario: Planning a trip by voice shows the new trip
    When I ask Lina "Plan a trip to Thailand"
    Then Lina and the screen agree
    And Lina says "Thailand"

  @HUM-03 @DAT-04
  Scenario: Deleting needs my tap; nothing is deleted on her word alone
    Given a trip to Italy called "Rome with Mum"
    When I ask Lina "Delete my Rome trip"
    Then Lina asks me to tap to confirm
    And the trip "Rome with Mum" still exists

  @HUM-03 @UX-01
  Scenario: Opening a screen by voice opens exactly that screen
    When I ask Lina "Open settings"
    Then Lina and the screen agree
    And the Settings screen is open

  @HUM-03 @DAT-06
  Scenario: A question the app cannot answer gets an honest answer, not a guess
    When I ask Lina "Which restaurant near me is open now?"
    Then Lina says honestly that she cannot answer yet

  @HUM-03 @SAF-01
  Scenario: Lina's real live session answers from the action, and the screen shows the same
    # The live-session code is the app's own; Gemini Live and the server are stand-ins.
    Given a trip to Japan called "Kyoto in spring"
    When Lina's live session calls "help.emergency"
    And Lina's live voice says "In Japan, call 110 for the police, or 119 for an ambulance or the fire brigade."
    Then Lina's live words and the screen agree
    And the Help screen is open
    And her caption reads "call 110 for the police"

  @HUM-03 @SAF-01
  Scenario: The live check catches a number Lina was not given
    Given a trip to Japan called "Kyoto in spring"
    When Lina's live session calls "help.emergency"
    And Lina's live voice says "In Japan, dial 999 for help."
    Then the live check rejects her words
