Feature: Help in an emergency, for anyone including an older traveler
  SAF-01: the numbers of the trip's country are first on Help, offline and
  without a pass.  The app opens the dialer; the traveler presses call.
  PRV-04 (accessible paths): large text, big buttons, plain words, nothing cut off.

  Background:
    Given a trip to Japan called "Kyoto in spring"

  @SAF-01
  Scenario: The trip's numbers are first, each service named
    When I open the Help tab
    Then I see "Emergency in Japan"
    And the button for 110 reads "Police 110"
    And the button for 119 reads "Ambulance · Fire 119"
    And I see "not yet checked by a local speaker"

  @SAF-01
  Scenario: Tapping a number opens the dialer with that number, nothing more
    When I open the Help tab
    And I tap the call button for 110
    Then the phone's dialer opens with 110

  @SAF-01
  Scenario: A tablet that cannot call says so, with the number
    Given the phone cannot make calls
    When I open the Help tab
    And I tap the call button for 119
    Then nothing was dialled
    And I see "Dial 119 from a phone"

  @PRV-04 @SAF-01
  Scenario: At the largest text size everything still fits and is easy to tap
    Given the text size is the largest
    When I open the Help tab
    Then nothing on the screen is cut off
    And every button on the screen is at least 48 points tall
    And I see "Police"
    And I see "110"
