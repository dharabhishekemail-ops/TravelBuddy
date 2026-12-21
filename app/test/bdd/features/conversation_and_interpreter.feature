Feature: Talking with Lina and through her
  Lina speaks in natural, warm sentences of her own, not a reading of the
  screen; every fact in them matches the screen.  The conversation model
  is not connected yet (WP-11, WP-14): @pending.

  @pending @HUM-01 @CON-03
  Scenario: Brief and warm while walking, calm steps when something goes wrong
    Given I chat with Lina while walking
    When I say "I think I lost my wallet"
    Then her tone changes to calm, short steps
    And her reply is not a word-for-word reading of the screen
    And every number and name she says is on the screen

  @pending @HUM-04
  Scenario: She remembers what I told her, and forgets on request
    Given I told Lina "I'm allergic to nuts"
    When I ask "What can I eat here?"
    Then dishes with nuts are not suggested and she says why
    And after I say "forget my allergy" she no longer uses it

  @pending @CON-02 @CON-05
  Scenario: Pause and continue a long conversation
    When I say "wait" during her answer
    Then she stops at once
    And "go on" continues from where she stopped

  @pending @NFR-01 @CON-04
  Scenario: She answers quickly enough to feel like a person
    When I ask a short question with a good connection
    Then her first words start within 1.5 seconds

  @pending @INT-01 @INT-02 @INT-03
  Scenario: Interpreting at a pharmacy keeps critical meaning
    Given I speak Bengali and the pharmacist speaks Japanese
    When I say "I am allergic to penicillin"
    Then the pharmacist hears the allergy and the drug name correctly
    And numbers and drug names are shown on screen for both to read

  @pending @INT-04 @INT-05
  Scenario: Noisy places and privacy
    Given a loud station
    When the interpreter cannot hear clearly
    Then it asks to repeat instead of guessing
    And nothing heard is kept after the conversation
