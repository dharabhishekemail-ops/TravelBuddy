Feature: Safety for solo travelers, women, children, families and groups
  The red card of Help is real and tested in help_emergency.feature.  The
  scenarios below need location, contacts, messaging or camera: @pending.

  @SOL-01 @SAF-04
  Scenario: Going back alone at night: my contact is e-mailed once if I miss my check-in
    Given the app is open
    And check-in alerts are on
    When I ask Lina "I'm walking back alone tonight, tell someone if I don't make it"
    Then the check-in page opens, and Lina was told none is running and only e-mail is available
    When I am "Nusrat" and I name "Rita" at "Rita@Example.com" as my contact
    And Rita presses Confirm in the e-mail
    And I set a check-in in 1 hour with the plan "Dinner in Gulshan, taxi back"
    Then the page shows when to check in and when Rita is e-mailed
    And this phone will remind me before the time
    And a text message and the contact's app are shown as not available yet
    When I miss the check-in and come back to the page
    Then the page says Rita was e-mailed, and when
    When I tap I'm safe
    Then the check-in is ended, Rita is to be told I am safe, and the reminders are gone

  @pending @SOL-04
  Scenario: Returning late alone: a lit route
    Given it is 23:30 and I walk back to my hotel alone
    When I ask Lina "Get me back safely"
    Then the route prefers main, lit streets and says so
    # Needs a sourced street-lighting layer; none is licensed yet.

  @SOL-02 @DAT-05
  Scenario: Arriving at night offline: the briefing still works
    Given a trip to JP called "Tokyo nights" from 2027-04-12 to 2027-04-18
    And my first night's hotel "Hotel Gracery Shinjuku" at "1-19-1 Kabukicho, Shinjuku" is in the Wallet
    And I land at 01:10 with no data connection
    When I open the trip's arrival briefing
    Then I see how to get to my hotel, the emergency numbers and the local currency
    And everything is marked as saved on the phone, with where each fact comes from
    And what nobody has checked yet is said, not guessed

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

  @GRP-01 @HUM-03
  Scenario: Two phones share one trip and stay on the same plan
    Given a trip to JP called "Kyoto" from 2027-04-12 to 2027-04-18
    And sharing trips is on
    When I share the trip from its card as "Nusrat" and send the invitation
    Then the invitation says what to do and carries the code
    When "Rita" joins it on her phone and moves the dates to 2027-04-13 to 2027-04-19
    And I sync the shared trip
    Then my trip runs 2027-04-13 to 2027-04-19 and its card says "Shared with Rita"
    When Rita renames it "Kyoto & Nara" while I rename it "Kyoto trip"
    And I sync the shared trip
    Then the page asks which version everyone keeps, naming Rita
    When I keep mine
    Then Rita's phone gets "Kyoto trip"
    When I stop sharing the trip
    Then the trip stays on my phone and Rita's phone sees that I left

  @GRP-03 @HUM-03
  Scenario: A group that splits up finds each other at one meeting point
    Given a trip to JP called "Kyoto" from 2027-04-12 to 2027-04-18
    And sharing trips is on
    When I share the trip from its card as "Nusrat" and send the invitation
    And "Rita" joins it on her phone
    And Rita, 1.1 km north of the market, shows where she is and sets the meeting point "Nishiki Market, east gate" in two hours
    Then Where everyone is shows the point, its time, that Rita set it, and her walk of about 19 minutes
    And Lina's answer gives the same point, time and walk, and that I do not show where I am
    When I show where I am for 1 hour
    Then Rita sees where I am until an hour from now
    When I stop showing where I am
    Then Rita no longer sees where I am

  @SAF-02
  Scenario: A lost wallet: calm steps, in order
    Given a trip to JP called "Kyoto"
    When I tell Lina "I lost my wallet"
    Then she gives the steps one at a time and the screen shows the same list
    And the nearest police station is one tap away, in the phone's maps app

  @pending @SAF-04
  Scenario: A trusted contact without the app also gets a text message
    Given my trusted contact has no TravelBuddy app
    When a check-in is missed
    Then the contact gets an SMS with my last known place
    # The e-mail is built (SOL-01, above).  SMS waits for a provider and a
    # monthly cap that Abhishek approves (decision 11).

  @WSF-01 @SOL-01
  Scenario: A discreet SOS: hold Help, a silent countdown, my contact gets a live link; a false press sends nothing
    # Neither store lets an app listen to the side or volume buttons, so the
    # discreet triggers are a long press on Help and the app icon's "Quick
    # help" shortcut (tested in sos_test.dart).  Nothing dials by itself.
    Given the app is open
    And my safety contact "Rita" has confirmed, and sharing is on
    When I press and hold Help at the bottom of the screen
    Then Quick help counts down 5 seconds to share with Rita, with Cancel
    And Lina says nothing aloud
    When I let the countdown run out
    Then Rita is e-mailed a link to where I am until the time I chose
    And the emergency numbers and a fake call are one tap away, and nothing dials by itself
    When I tap Stop sharing
    Then the share is ended on the server and nothing more is sent
    When I press and hold Help again and tap Cancel at once
    Then nothing is sent to Rita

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

  @GRP-04 @HUM-03
  Scenario: A group decision is counted, not guessed
    Given a trip to JP called "Kyoto" from 2027-04-12 to 2027-04-18
    And sharing trips is on
    When I share the trip from its card as "Nusrat" and send the invitation
    And "Rita" joins it on her phone
    And Rita declares that she needs step-free access for group choices
    And Lina proposes asking the group "Dinner tonight?" between three restaurants open now, one of them not step-free, and I tap to send it
    Then the not step-free restaurant is left out of the count, saying it is Rita's need
    When Rita votes for "Shigetsu" on her phone and I vote for "Shigetsu" on the page
    And I count the votes
    Then the page shows each vote and "Decided: Shigetsu"
    And Lina announces only the winner the screen shows
