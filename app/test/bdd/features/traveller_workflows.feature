Feature: A traveller's whole journey, tapped and typed through the real screens
  Abhishek, 30-Dec-2026: test the entire user workflow, all scenarios, as on a real device, end to end.
  Every step below is a tap, a typed word or something a person can see: no shortcuts through Lina's actions.
  The travellers come from the cross-border journeys (docs/testing/JOURNEYS_20261229.md).

  @ACC-01 @GLB-02 @SAF-01 @UX-01 @PRV-04 @UXQ-01
  Scenario Outline: A first-time traveller plans a trip in their own language and sees the right help
    Given my phone is set to "<phone>"
    And the phone is a <device>
    When I open the app for the first time
    Then the app speaks "<ui>"
    When I start my first trip
    And I choose the destination by typing "<search>"
    Then the destination button shows <iso> in my language
    When I type the place "<place>"
    And I choose the dates 2027-04-12 to 2027-04-18
    And I save the trip
    Then Today leads with "<place>" in <iso>
    And nothing on the screen is cut off
    When I open the Help tab
    Then the emergency title names <iso> in my language
    And there is a call button for each of <iso>'s emergency numbers
    And nothing on the screen is cut off

    Examples:
      | phone | device      | ui | search  | iso | place  |
      | bn-BD | phone       | bn | রাশিয়া | RU  | Moscow |
      | pt-BR | small phone | pt | Tóquio  | JP  | Tokyo  |
      | ar-EG | tablet      | ar | باريس   | FR  | Paris  |
      | ko-KR | small phone | ko | 이탈리아 | IT  | Rome   |
      | en-NG | phone       | en | London  | GB  | London |

  @GRP-01 @GRP-02 @AGT-02 @ACC-05
  Scenario Outline: Two travellers share costs in a foreign currency, settled in their own
    Given my phone is set to "<phone>"
    When I open the app for the first time
    And I start my first trip
    And I choose the destination by typing "<search>"
    And I type the place "<place>"
    And I choose the dates 2027-04-12 to 2027-04-18
    And I add the traveller "<friend>"
    And I save the trip
    And I open the budget of the active trip
    Then the budget is in <home>
    When I enter flights 1000, stay 200 and food 50 and save the budget
    Then the trip's budget is 4290 <home>
    When I add the expense "Dinner" of <amount> <foreign> at <rate> <home> each, paid by me
    Then the shared costs total <total> <home>
    And "<friend>" owes me half of it
    And nothing on the screen is cut off

    Examples:
      | phone | search | place  | friend | home | foreign | amount | rate  | total   |
      | bn-BD | Moscow | Moscow | Ayesha | BDT  | RUB     | 5400   | 1.341 | 7241.40 |
      | pt-BR | Japão  | Tokyo  | Bruna  | BRL  | JPY     | 2400   | 0.037 | 88.80   |

  @WAL-01 @WAL-02 @WAL-07 @HUM-03
  Scenario: A ticket typed in Bengali is kept, shown as ready, and Lina finds it by a word of it
    Given my phone is set to "bn-BD"
    And a trip to RU called "মস্কো"
    And the app is open
    When I add the ticket "মস্কো মেট্রো পাস" valid today
    Then the wallet lists "মস্কো মেট্রো পাস"
    When I ask Lina's actions to find "মেট্রো"
    Then she finds "মস্কো মেট্রো পাস"
    And nothing on the screen is cut off

  @MED-01 @MED-02 @MED-03
  Scenario: A traveller adds a twice-daily medicine at home and confirms it
    Given a trip to RU called "Moscow"
    And the app is open
    When I add the medicine "Metformin 500 mg" with instructions "One tablet with food" at 08:00
    And I confirm the medicine after reading it back
    Then the medicines list shows "Metformin 500 mg"
    And nothing on the screen is cut off

  @MED-05 @MED-03
  Scenario: A traveller who refused notifications is told, opens the settings, and the reminders come back
    Given a trip to RU called "Moscow"
    And the phone refuses notifications
    And the app is open
    When I add the medicine "Metformin 500 mg" with instructions "One tablet with food" at 08:00
    And I confirm the medicine after reading it back
    Then the medicines list shows "Metformin 500 mg"
    And the medicines say reminders appear only inside the app
    And nothing on the screen is cut off
    When I tap Open settings on the reminders notice
    Then the phone's settings open for TravelBuddy
    When I allow notifications there and come back to the app
    Then the reminders notice is gone
    And the medicines list shows "Metformin 500 mg"

  @KID-01 @KID-02 @SAF-05
  Scenario: A parent makes a child card and sets a meeting point the child can show
    Given a trip to JP called "Tokyo"
    And the app is open
    When I make a child card for "Sofía", age 7, parent phone "+51 555 0100", staying at "Hotel Gracery"
    And I set the meeting point "Main gate of Senso-ji"
    Then the child card shows "Sofía"
    And the child card shows "Main gate of Senso-ji"
    And nothing on the screen is cut off

  @WSF-02 @SOL-02
  Scenario: Before a taxi, a solo traveller records the car and plate
    Given a trip to SA called "Riyadh"
    And the app is open
    When I record a ride with plate "AB 1234" in a "White Toyota Camry"
    Then the ride records list "AB 1234"
    And nothing on the screen is cut off

  @HUM-03 @UX-01 @UX-02
  Scenario: Lina keeps talking while she shows a screen
    Given a trip to JP called "Tokyo"
    And the app is open
    When I start a conversation with Lina
    And the conversation is live
    And Lina's action shows the Help screen
    Then the Help screen is open
    And Lina is still there, small, and the same conversation
    When I open Lina again from the bubble
    Then the conversation is on top
    When I end the conversation from the bubble
    Then Lina is gone

  @ACC-02 @GLB-02 @PRV-04
  Scenario: Changing the app's language and text size in Settings changes every screen
    Given a trip to JP called "Kyoto"
    And the app is open
    When I change the app language to "ja"
    Then the app speaks "ja"
    When I set the text size to the largest
    And I open the Trips tab
    Then nothing on the screen is cut off

  @PRV-02 @PRV-03 @DAT-04
  Scenario: Delete everything asks first, then leaves nothing on the phone
    Given a trip to JP called "Kyoto"
    And the app is open
    When I add the ticket "Shinkansen" valid today
    And I tap Delete everything and confirm
    Then nothing of mine is left on the phone

  @PRV-01 @PRV-02
  Scenario: I take a copy of everything the app keeps, and nothing else leaves the phone
    Given a trip to JP called "Kyoto"
    And the app is open
    When I add the ticket "Shinkansen" valid today
    And I tap Export my data
    Then the share sheet offers one file with the trip "Kyoto" and the ticket "Shinkansen"
    And the trip "Kyoto" is still on the phone

  @HUM-03 @DAT-04 @AGT-02
  Scenario: What Lina changes can be undone in one tap
    Given a trip to JP called "Tokyo"
    And the app is open
    When Lina's action sets a budget of 9000 a night in JPY
    Then the trip has a budget
    And I see "Lina made this change."
    When I tap Undo
    Then the trip has no budget

  @ACC-05 @UX-01
  Scenario: Two trips: I choose which one is active, and Today follows
    Given a trip to JP called "Kyoto"
    And a trip to IT called "Rome"
    And the app is open
    Then Today leads with the trip "Rome"
    When I make the trip "Kyoto" active from the Trips screen
    Then Today leads with the trip "Kyoto"

  @INT-01 @INT-02 @GLB-03
  Scenario Outline: The interpreter opens with my language and the destination's
    Given my phone is set to "<phone>"
    And a trip to <iso> called "<trip>"
    And the app is open
    When I open the interpreter
    Then I speak "<mine>" and they speak "<theirs>"

    Examples:
      | phone | iso | trip   | mine | theirs |
      | bn-BD | RU  | Moscow | bn   | ru     |
      | pt-BR | JP  | Tokyo  | pt   | ja     |
      | ar-EG | FR  | Paris  | ar   | fr     |

  @AGT-01 @AGT-02 @HUM-03
  Scenario: "Plan my trip to Pondicherry": Lina makes the trip and the plan is in the app
    Given my phone is set to "bn-BD"
    And the app is open
    When Lina makes a trip to Pondicherry and saves a 3-day plan with how to get there from Kolkata
    Then the plan opens with 3 days, how to get there and its sources
    And the trip card shows a 3-day plan
    And nothing on the screen is cut off

  @HUM-02 @LOC-04 @ACC-03 @DAT-06
  Scenario: "Nearest kiosk? I am in Dum Dum metro station": Lina checks where I am first
    Given my phone is set to "bn-BD"
    And my phone is at Dum Dum, Kolkata
    And the app is open
    When Lina's action looks up where I am
    Then Lina is told "Dum Dum, Kolkata, West Bengal, India" within about 100 m
    And the screen shows where I am with a map link
    And nothing on the screen is cut off

  @ACC-03 @DAT-06
  Scenario: Location refused: Lina is told to ask, and the screen says how to allow it
    Given my phone does not allow TravelBuddy its location
    And the app is open
    When Lina's action looks up where I am
    Then Lina is told to ask where I am
    And the screen says location is not allowed, with a way to the phone's settings

  @HUM-01 @LOC-04 @ACC-03
  Scenario Outline: "Show me the map from Pondicherry airport to Le Café": the route is on screen
    Given my phone is set to "<locale>"
    And the phone is a <device>
    And the app is open
    When Lina's action shows the route from "Puducherry Airport, Puducherry" to "Le Café, Goubert Avenue, Puducherry" by taxi
    Then the screen shows the route from "Puducherry Airport, Puducherry" to "Le Café, Goubert Avenue, Puducherry"
    And the route opens in Google Maps by car
    And nothing on the screen is cut off

    Examples:
      | locale | device      |
      | bn-IN  | small phone |
      | en     | tablet      |

  @HUM-01 @LOC-04 @ACC-03
  Scenario Outline: "Where can I get a good coffee in Pondicherry?": the café Lina recommends is on screen with its photos
    Given my phone is set to "<locale>"
    And the phone is a <device>
    And Google has photos of "Le Café"
    And the app is open
    When Lina's action shows "Le Café" in "Puducherry" as a café she recommends
    Then the screen shows "Le Café" with its photos and the photographer's credit
    And nothing on the screen is cut off
    And the café's directions open from the screen

    Examples:
      | locale | device      |
      | hi-IN  | small phone |
      | ja     | tablet      |

  @REV-02 @SAF-01 @HUM-03
  Scenario Outline: When today's conversations are used up, Lina still points a <who> to help
    Given my phone is set to "<locale>"
    And a trip to JP called "Tokyo"
    And the app is open
    When I start a conversation with Lina but today's conversations are used up
    Then the screen says when new conversations start
    And nothing on the screen is cut off
    When I tap Emergency numbers on the used-up card
    Then the Help screen shows Japan's numbers

    Examples:
      | who                   | locale |
      | traveller from Dhaka  | bn-BD  |
      | traveller from Riyadh | ar-SA  |

  @ACC-02 @GLB-03 @HUM-01
  Scenario Outline: A traveller whose language the app's screens lack has Lina speak it
    Given my phone is set to "<phone>"
    When I open the app for the first time
    And I start my first trip
    And I choose the destination by typing "<search>"
    And I choose "<native>" for the guide's replies
    And I save the trip
    And I start a conversation with Lina and press Start
    Then Lina is asked to speak "<code>"
    And nothing on the screen is cut off
    When I end the conversation

    Examples:
      | phone | search   | native     | code |
      | kk-KZ | Turkey   | Қазақ тілі | kk   |
      | sw-KE | Tanzania | Kiswahili  | sw   |
      | bn-BD | Japan    | বাংলা      | bn   |

  @ACC-02
  Scenario: A trip whose reply language Lina set to a regional tag still opens for editing
    Given a trip to JP called "Kyoto" replying in "en-US"
    And the app is open
    When I open the trip "Kyoto" for editing
    Then the guide's replies show "en-US"
    And nothing on the screen is cut off

  @ACC-02 @GLB-03
  Scenario Outline: A phone in a language the screens lack hears Lina in it without choosing
    Given my phone is set to "<phone>"
    When I open the app for the first time
    Then the app speaks "en"
    When I start my first trip
    And I choose the destination by typing "<search>"
    And I save the trip
    And I start a conversation with Lina and press Start
    Then Lina is asked to speak "<code>"
    When I end the conversation

    Examples:
      | phone | search  | code  |
      | kk-KZ | Turkey  | kk    |
      | sw-KE | Kenya   | sw    |
      | en-NG | Nigeria | en-GB |

