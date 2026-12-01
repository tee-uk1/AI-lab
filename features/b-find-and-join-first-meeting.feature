@story-B
Feature: Find and join the first meeting
  One home with the Start Here link, the calendar and links out to TJH's other tools.

  Background:
    Given the demo data is reset
    And the demo date is Fri 20 Nov 2026

  @loom
  Scenario: Join is within 3 clicks of finishing sign-up
    Given Sam Okafor has just finished sign-up and is on the Hub home
    When Sam counts the clicks to the Join button of the Weekly Volunteer Meeting on Wed 25 Nov 2026
    Then it is 3 clicks or fewer

  Scenario: Start Here opens the ClickUp page
    Given I am Sam Okafor on the Hub home
    When I click "Start here"
    Then the ClickUp page "START HERE: Key Documents" opens in a new tab
    And the Hub stays open in its own tab

  Scenario: Every launchpad tool is reachable from the Hub
    Given I am Sam Okafor
    When I open the launchpad
    Then I see link cards for Slack, ClickUp, Google Drive, the volunteer tracker spreadsheet, OKRs, the roadmap and role descriptions

  @loom
  Scenario Outline: Meeting time shows in each volunteer's own time zone
    Given I am <persona>
    When I look at the Weekly Volunteer Meeting on Wed 25 Nov 2026 on Home and on the Calendar
    Then both show it at <local time> with the <time zone> time zone name next to it

    Examples:
      | persona     | local time | time zone     |
      | Sam Okafor  | 18:00      | Europe/London |
      | Priya Shah  | 23:30      | Asia/Kolkata  |

  @widened
  Scenario: The Hub links out and never copies other tools
    Given I am Sam Okafor
    When I open any launchpad card
    Then it links out to the tool (or a "#" placeholder)
    And no ClickUp, Slack, Drive or spreadsheet content is shown inside the Hub
