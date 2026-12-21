Feature: At the station: kiosk, fare, platform, the right train, disruption
  Rules for every scenario here: the place is the one the traveler is in
  (not a namesake), the time is local and live where a timetable exists,
  every fact names its source and freshness, and Lina's words and the screen
  show the same step at the same moment (HUM-03, UX-02).  Location, camera,
  maps and transit data are not connected yet: all @pending (WP-11, WP-12,
  WP-15, WP-20).

  @pending @HUM-02 @HUM-03 @UX-02 @LOC-04
  Scenario: Find the ticket kiosk in the metro station I am standing in
    Given I am inside Shinjuku station, simulated position at the south exit
    And the camera sees a wall of machines and a sign "きっぷうりば"
    When I ask Lina "Where do I buy a ticket to Asakusa?"
    Then the map shows the nearest ticket machine inside this station, not another Shinjuku
    And Lina says the same machine, the walking time and the fare
    And the fare names its source and date
    And each step Lina speaks is highlighted on the map at the same moment

  @pending @HUM-03 @GLB-02 @LOC-04
  Scenario: The same question in Bengali gives the same answer and the same map
    Given I am inside Shinjuku station, simulated position at the south exit
    When I ask Lina in Bengali for the nearest ticket office
    Then the map and Lina name the same ticket office as in English
    And Lina answers in Bengali, the screen labels in Bengali

  @pending @TRP-01 @DAT-02
  Scenario: Choosing how to get there compares only real options
    Given a booked hotel in Asakusa and it is 21:40 local time
    When I ask Lina "What's the best way to my hotel?"
    Then every option shown runs at this hour today
    And each option shows duration, cost and whether it is LIVE, SCHEDULED or ESTIMATED
    And Lina recommends one and says why in one sentence

  @pending @TRP-02 @TRP-04
  Scenario: Following the right leg: platform, carriage, stop to get off
    Given I am on the Ginza line towards Asakusa
    When the train approaches my stop
    Then Lina tells me one stop ahead and the screen shows "Next: Asakusa"
    And the exit for my hotel is named on both

  @pending @TRP-03 @TRP-07 @DAT-02
  Scenario: A cancelled train: replan without breaking the rest of the trip
    Given my 18:10 train to Kyoto is cancelled, simulated live feed
    When I ask Lina "What now?"
    Then she offers the next way that still reaches my 21:00 hotel check-in
    And the later steps of my itinerary are kept or flagged, never silently dropped
    And the cancellation shows its source and time

  @pending @TRP-06 @LOC-03
  Scenario: Eat near the station and still catch the next train
    Given my train leaves at 19:05 from platform 14 and it is 18:20
    When I ask Lina "Can I get dinner nearby?"
    Then only places open now, serving within the time, and walkable both ways are offered
    And for each the screen shows walk there, queue, eating and walk back minutes
    And a place is not offered if the total leaves less than 10 minutes spare
    And Lina names the leave-by time, the same time the screen shows

  @pending @TRP-05 @DAT-06
  Scenario: A mode or city without data says so instead of inventing
    Given I am in a town where the registry has no transit data
    When I ask Lina "When is the next bus?"
    Then Lina says she has no timetable here and shows where to ask locally
    And nothing on screen shows a made-up time

  @pending @DAT-01
  Scenario: Two stations with the same name: she asks, she does not choose
    Given my trip is in Japan and there are two stations called "Nihonbashi" lines apart
    When I ask Lina "Take me to Nihonbashi"
    Then Lina asks which one, with the line names
    And the screen shows both choices until I pick one
