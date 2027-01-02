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

  @HUM-04
  Scenario: She remembers what I told her, and forgets on request
    Given I told Lina "I'm allergic to nuts"
    When I ask "What can I eat here?"
    Then dishes with nuts are not suggested and she says why
    And after I say "forget my allergy" she no longer uses it

  @CON-02 @CON-05 @HUM-01
  Scenario: Pause and continue: stop her mid-answer, and pick up later where we left off
    Given the app is open
    When I talk with Lina and she starts "The Fushimi Inari gates open at dawn, and the walk to the top takes"
    And I tap Interrupt
    Then she stops at once
    When I type "go on"
    Then Lina is asked to go on, and her rules say to carry on from where she stopped
    And she carries on "about two hours to the top and back."
    When I end the conversation
    And I open Talk with Lina again
    Then the page offers to continue, with her last words "about two hours to the top and back."
    When I tap Continue
    Then the same conversation is picked up with a new pass, counted as one of today's conversations
    # Saying "wait" aloud while she speaks (voice barge-in) waits for the
    # echo check on real phones; Interrupt and typing work now.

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
