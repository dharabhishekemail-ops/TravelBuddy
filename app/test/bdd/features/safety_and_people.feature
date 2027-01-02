Feature: Safety for solo travelers, women, children, families and groups
  The red card of Help is real and tested in help_emergency.feature.  The
  scenarios below need location, contacts, messaging or camera: @pending.

  @pending @SOL-01 @SOL-04 @SAF-04
  Scenario: Returning late alone: a lit route and a check-in on arrival
    Given it is 23:30 and I walk back to my hotel alone
    When I ask Lina "Get me back safely"
    Then the route prefers main, lit streets and says so
    And when I arrive a check-in asks if I am fine
    And if I don't answer in 10 minutes my trusted contact is told where I last was

  @pending @SOL-02 @DAT-05
  Scenario: Arriving at night offline: the briefing still works
    Given I land at 01:10 with no data connection
    When I open Today
    Then I see how to get to my hotel, the emergency numbers and the local currency
    And everything is marked as saved before the flight

  @pending @SOL-03 @HUM-02 @DAT-06
  Scenario: Is this taxi fare usual?
    Given I photograph a taxi meter showing 8,400 yen for 4 km
    When I ask Lina "Is this normal?"
    Then she compares it with the published fare rule, naming its source
    And she says plainly if she is not sure

  @pending @SAF-03
  Scenario: A situational warning is sourced and specific
    Given an official notice about a protest near my hotel tonight
    Then Today shows the warning with its source and time
    And Lina mentions it once, without alarming wording

  @pending @WSF-03 @LOC-03
  Scenario: Dress rules and women-only carriages before a temple visit
    When I ask Lina "What should I know before visiting the temple?"
    Then she names the dress rule and the women-only carriage times on my route
    And both are on the screen with their source

  @KID-01 @KID-02 @SAF-05
  Scenario: A child lost in a crowd: the child card in one tap
    Given a trip to JP called "Tokyo with Arjun"
    And my son's child card is saved
    And we agreed to meet at "Hachiko statue, Shibuya Station"
    When I ask Lina "I can't find my son"
    Then the child card opens full screen with his photo and my number
    And the meeting point we agreed for this place is shown on the card and said by Lina
    And Lina offers to call the local emergency number shown on Help

  @pending @GRP-01 @GRP-03
  Scenario: A group trip keeps everyone on the same plan
    Given a group of five on the same trip
    When the meeting point changes
    Then everyone's screen shows the new point and time
    And Lina tells each person in their own language

  @SAF-02
  Scenario: A lost wallet: calm steps, in order
    Given a trip to JP called "Kyoto"
    When I tell Lina "I lost my wallet"
    Then she gives the steps one at a time and the screen shows the same list
    And the nearest police station is one tap away, in the phone's maps app

  @pending @SAF-04
  Scenario: A trusted contact without the app still gets the alert
    Given my trusted contact has no TravelBuddy app
    When a check-in is missed
    Then the contact gets an SMS and an e-mail with my last known place

  @pending @WSF-01
  Scenario: A discreet SOS that does not show on the screen
    Given I feel unsafe in a taxi
    When I press the side button three times
    Then my trusted contact gets my live position without any visible alert on my screen
    And Lina says nothing aloud

  @WSF-02
  Scenario: A ride record kept with my trip
    Given a trip to JP called "Osaka"
    And TravelBuddy already found where I am: "Osaka Station, north exit"
    When I photograph the taxi's plate and the driver's ID card
    Then both are saved with the time and place, and shared with my trusted contact if I choose

  @GRP-02 @HUM-03
  Scenario: Shared costs add up exactly
    Given four friends share a dinner of 12,000 yen paid by me
    When I ask Lina "Who owes what?"
    Then each owes 3,000 yen, the screen shows the same split
    And the currency and the exchange rate used are named with their date

  @pending @GRP-04
  Scenario: A group decision is counted, not guessed
    Given the group votes between two restaurants, both open now
    Then the result shows each vote, and Lina announces only the winner the screen shows
