Feature: The place I am in, food, discounts, like a local guide
  Lina as guide and planner: she describes where I am, suggests what fits my
  itinerary and my time, and is open about anything paid.  Location,
  camera, places and merchant campaigns are not built yet (WP-20, WP-25):
  all @pending.

  @pending @LOC-01 @LOC-02 @HUM-01 @HUM-02
  Scenario: Describe the place I am standing in, like a tour guide
    Given I am at Sensō-ji's Kaminarimon gate, simulated position and camera
    When I ask Lina "Tell me about this place"
    Then she names the place the screen shows, with a short story and its source
    And legend and history are labelled as such
    And she stops when I say "that's enough"

  @pending @LOC-03 @DAT-02
  Scenario: A closed museum is never recommended
    Given the museum closes at 17:00 and it is 16:40
    When I ask Lina "What can I visit now?"
    Then the museum is not suggested, or is shown "closes in 20 minutes"

  @pending @ADV-02 @ADV-03 @ADV-06
  Scenario: A merchant discount that fits my itinerary, disclosed
    Given a café on my walking route offers 10 % to travelers this week
    And I prefer vegetarian food
    When I ask Lina "Somewhere for coffee on the way?"
    Then the café is marked "Promoted" on the screen and Lina says it is promoted
    And the offer is rechecked as valid before it is shown
    And a non-vegetarian place is not offered

  @pending @ADV-06
  Scenario: A discount that has ended is not offered
    Given the campaign ended an hour ago
    When I open my offers
    Then it is not shown as available, and Lina does not mention it

  @pending @ADV-01
  Scenario: A merchant publishes an offer and only eligible travelers see it
    Given a merchant publishes an offer for travelers to Asakusa this week
    Then travelers with a trip to Asakusa this week can see it
    And nobody else is shown it

  @LOC-04 @KID-03
  Scenario: Practical services for a family: toilet, baby-changing room, stroller, child fares
    Given the app is open
    When I ask Lina "Where's a baby-changing room?"
    Then the family page opens with the same list Lina was given
    And the baby-changing room is one tap away, in the phone's maps app
    And a stairs-only route is flagged and child fares are called estimates

  @pending @LOC-04 @KID-03
  Scenario: Inside a station: the floor and exit of the lift and baby-changing room
    Given I travel with a pushchair inside a large station
    When I ask Lina "Where's a lift and a baby-changing room?"
    Then the route avoids stairs and the room is in this station
    And the map and Lina name the same floor and exit
    # Needs a sourced indoor data provider for stations; none is licensed yet.

  @pending @LOC-05
  Scenario: Availability from a partner is labelled as such
    Given a partner reports two tables free at 19:00
    Then the screen shows "via partner, checked 2 minutes ago"
