Feature: Lina as travel agent: plan, choose, book, and offers without app releases
  Lina plans the whole trip within my budget, shows how she planned it, lets me
  choose, and books only what I confirm with a tap.  Every price is a live quote
  from a named provider; offers are data the server adds without an app release.
  Requirements v1.4 (AGT, OFR), WP-39.  Phase 1 (estimate and link) runs the
  trip's hand-off; flights search, review and book run against a stand-in
  for the provider's test mode; the rest is @pending.

  @AGT-04
  Scenario: A trip hands off to the provider's own site with the trip filled in
    Given a trip to Japan called "Spring"
    When I open the Trips tab
    And I tap Find stays on the trip "Spring"
    Then Booking.com opens searching for "Japan"
    And I see "TravelBuddy is not part of the booking"

  @AGT-04 @HUM-03
  Scenario: Lina finds flights, and nothing is booked until I tap Book on the full price
    Given flight booking is on in the provider's test mode with fares from Dhaka to Moscow
    When Lina searches flights from "DAC" to "SVO"
    Then I see the fares with "$320.00" first, the price Lina was told
    When Lina opens the fare "off_fast"
    Then I see "Total to pay" with "$455.50", the bags and the change and refund rules
    And nothing has been booked
    When I fill in "Nusrat" "Jahan" with "+8801711000000", accept the conditions and tap Book
    Then I see "You're booked" with the reference "RZPNX8"
    And my Wallet keeps "Flight Dhaka to Moscow" with "RZPNX8"

  @AGT-04
  Scenario: Before booking opens in the app, a fare hands off to Google Flights with the search filled in
    Given flight search is on but booking in the app is not open
    When Lina searches flights from "DAC" to "SVO"
    And Lina opens the fare "off_cheap"
    Then I see "Booking inside TravelBuddy opens soon"
    And I tap "Open Google Flights" and Google Flights opens for "DAC" to "SVO"

  @AGT-04 @HUM-03 @KID-01
  Scenario: A family books a hotel from its trip, and nothing is booked until I tap Book on the full price
    Given hotel booking is on in the provider's test mode with hotels in Moscow
    And a family trip to Moscow called "Winter" with a child of 7
    When I open the Trips tab
    And I tap Find stays on the trip "Winter"
    Then the hotel search shows "Moscow" for 3 nights with 2 adults and a child of 7
    When I search hotels and open "Hotel Tverskaya"
    And I choose the room with breakfast and free cancellation
    Then I see "Total to pay" with "$360.00", what is paid at the hotel and the free cancellation
    And nothing has been booked at the hotel
    When I enter the guest "Nusrat" "Jahan" with "+8801711000000", accept the terms and tap Book
    Then I see the hotel's reference "AFE33SE2"
    And my Wallet keeps "Hotel Tverskaya" with "AFE33SE2"

  @pending @AGT-01 @HUM-03
  Scenario: The trip brief is built by conversation and shown as it grows
    Given my app is in English and my currency is Indian rupees
    When I tell Lina "I want to go to Japan for 10 days in April, budget 5 lakh rupees, direct flights"
    Then the screen shows the brief: Japan, 10 days in April, budget INR 5,00,000, direct flights only
    And Lina asks only how many people travel
    And nothing is searched until I answer

  @pending @AGT-02
  Scenario: The plan shows its budget breakdown, its sources and its reasons
    Given my brief for Japan is complete
    When Lina drafts the plan
    Then the budget breakdown adds up exactly to the total shown in rupees
    And every flight and stay price names its provider and the time it was quoted
    And local transport and food are labelled as estimates with their basis
    And each choice says why it was chosen

  @pending @AGT-02
  Scenario: A budget that cannot be met is said plainly, with the nearest plans
    Given my budget is lower than the cheapest direct flights and stay for those dates
    When Lina drafts the plan
    Then she says the budget cannot be met with direct flights in April
    And she offers the nearest plans: other dates, a flight with one stop, a cheaper area
    And no plan over budget is shown as within budget

  @pending @AGT-03 @HUM-03
  Scenario: I choose among options by tapping or by telling Lina, and the total follows
    Given the plan shows three flight options and three stay options
    When I tell Lina "take the second flight"
    Then the second flight is selected on the screen
    And the stay dates and the total are updated at once
    And the previous flight can be restored with one tap

  @AGT-04 @HUM-03
  Scenario: Nothing is booked without my tap on the full price and terms
    Given flights can be booked in test mode
    When I ask Lina to book the 09:00 flight from DAC to MOW
    Then the screen shows the full price with every fee, the cancellation terms, the baggage and the traveler names
    And nothing is booked until I tap to confirm
    And a booking is shown as booked only after the provider confirms it

  @AGT-05 @AGT-04
  Scenario: I cancel a booking from the Wallet, on the airline's terms, shown first
    Given flights can be booked in test mode
    When I ask Lina to book the 09:00 flight from DAC to MOW
    And nothing is booked until I tap to confirm
    And a booking is shown as booked only after the provider confirms it
    And I open the booking in the Wallet and tap Cancel booking
    Then the airline's refund and its deadline are shown before anything is cancelled
    And after I confirm, the booking is cancelled once and the Wallet says so

  @AGT-04 @KID-01
  Scenario: A provider without in-app booking hands off with my choice filled in
    Given hotel booking is on in the provider's test mode with hotels in Moscow
    And a family trip to Moscow called "Winter" with a child of 7
    When I open the Trips tab
    And I tap Find stays on the trip "Winter"
    And I search hotels and open "Hotel Tverskaya"
    And I choose the rate paid at the hotel
    And I tap Book on Booking.com
    Then Booking.com opens with "Hotel Tverskaya", the dates of "Winter" and the family filled in
    And the page says it is paid and booked with the hotel

  @pending @AGT-05 @AGT-04
  Scenario: The airline moves my flight and the trip follows
    Given my return flight is booked
    When the airline moves it two hours later
    Then I am told the new time and Lina explains my options
    And the trip and my airport reminder follow the new time

  @pending @AGT-06
  Scenario: Commission never changes the order, and it is always said
    Given one stay earns TravelBuddy a commission and a cheaper one does not
    When I sort the stays by price
    Then the cheaper stay is first
    And the stay that earns a commission says so where it is shown

  @pending @OFR-01 @OFR-02 @AGT-06
  Scenario: A voucher added on the server appears without an app update and is true at booking
    Given a stay provider's 10 % voucher for April bookings in Japan is added to the offers catalogue
    When Lina drafts my plan with that provider's stay
    Then the stay shows the voucher with its source and terms
    And when I prepare the booking the voucher is checked with the provider
    And the price shown is the price charged

  @pending @OFR-01
  Scenario: An offer switched off disappears at once
    Given the voucher is switched off in the catalogue
    When I open my plan again
    Then the voucher is no longer shown or applied
