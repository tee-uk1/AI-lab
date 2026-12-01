@story-D
Feature: See who's active, away, stepped back or lapsed
  Status changes only by the volunteer, by Support, or by the 21-day no-login rule.

  Background:
    Given the demo data is reset
    And the demo date is Fri 20 Nov 2026

  # Filtering

  @loom
  Scenario Outline: Filtering by status shows exactly those volunteers
    Given the volunteer list has at least one volunteer in each status
    When Alex Morgan (Support) filters the volunteer list by "<status>"
    Then every volunteer listed has the status "<status>"
    And no volunteer with that status is missing

    Examples:
      | status       |
      | Active       |
      | Away         |
      | Stepped back |
      | Lapsed       |

  # Breaks

  Scenario: Away from the first day of a break
    Given I am Priya Shah
    When I book a break from Fri 20 Nov 2026, back on Fri 18 Dec 2026
    Then the volunteer list shows Priya Shah as "Away" on 20 Nov 2026

  Scenario: A break booked for later leaves the volunteer Active until it starts
    Given I am Priya Shah
    When I book a break from Wed 2 Dec 2026, back on Fri 18 Dec 2026
    Then the volunteer list shows Priya Shah as "Active" on 20 Nov 2026
    And as "Away" on 2 Dec 2026

  Scenario: Back to Active on the return date
    Given Priya Shah has a break from 20 Nov 2026, back on 18 Dec 2026
    When the demo date is Fri 18 Dec 2026
    Then the volunteer list shows Priya Shah as "Active"

  Scenario: Setting yourself Active during a break cancels the rest of it
    Given Priya Shah has a break from 20 Nov 2026, back on 18 Dec 2026
    And the demo date is Wed 2 Dec 2026
    When Priya sets herself "Active"
    Then the volunteer list shows Priya Shah as "Active"
    And her break no longer appears

  @widened
  Scenario: A break of up to 3 months is allowed
    Given I am Priya Shah
    When I book a break from Fri 20 Nov 2026, back on Sat 20 Feb 2027
    Then the break is saved

  @widened
  Scenario: A break longer than 3 months is refused
    Given I am Priya Shah
    When I book a break from Fri 20 Nov 2026, back on Sun 21 Feb 2027
    Then I see that breaks can be up to 3 months
    And no break is saved

  @widened
  Scenario: A break starting more than 6 months ahead is refused
    Given I am Priya Shah
    When I book a break from Fri 21 May 2027, back on Mon 24 May 2027
    Then I see that breaks must start within the next 6 months
    And no break is saved

  # 21-day lapse rule

  @loom
  Scenario: Lapsed after 21 days with no login
    Given Tom is Active and last logged in on Fri 20 Nov 2026
    When the demo date is Sat 12 Dec 2026
    Then the volunteer list shows Tom as "Lapsed"
    And shows Tom's last login as 20 Nov 2026

  @widened
  Scenario: Not lapsed on day 21
    Given Tom is Active and last logged in on Fri 20 Nov 2026
    When the demo date is Fri 11 Dec 2026
    Then the volunteer list shows Tom as "Active"

  Scenario: A Lapsed volunteer who logs in is Active again
    Given Tom is Lapsed
    When I switch to Tom
    Then the volunteer list shows Tom as "Active"
    And Tom's last login is today's demo date

  Scenario: No lapse while Away; the clock restarts on the return date
    Given Priya Shah last logged in on Fri 20 Nov 2026
    And Priya has a break from 20 Nov 2026, back on Fri 18 Dec 2026
    When the demo date is Fri 8 Jan 2027
    Then the volunteer list shows Priya Shah as "Active"
    When the demo date is Sat 9 Jan 2027
    Then the volunteer list shows Priya Shah as "Lapsed"

  # Stepping back

  @loom
  Scenario: Stepping back with no reason
    Given I am Priya Shah
    When I choose "I'm stepping back" and leave the reason blank
    Then the volunteer list shows Priya Shah as "Stepped back"

  Scenario: The stepping back reason is seen only by Support
    Given Priya Shah stepped back with the reason "New job, less time"
    When I am Sam Okafor and look at Priya's profile
    Then I don't see the reason
    When I am Alex Morgan (Support)
    Then I see the reason "New job, less time"

  # Who can change status

  Scenario: Support can change a volunteer's status
    Given I am Alex Morgan (Support)
    When I set Tom's status to "Away"
    Then the volunteer list shows Tom as "Away"

  @widened
  Scenario: A volunteer can't change someone else's status
    Given I am Sam Okafor
    When I open Priya Shah's profile
    Then I see no way to change Priya's status

  @widened
  Scenario: No status from anything except the three routes
    Given Priya Shah is Active and logged in today
    When Priya misses the Weekly Volunteer Meeting on Wed 25 Nov 2026
    Then the volunteer list still shows Priya Shah as "Active"
