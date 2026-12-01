# Lovable prompt 4 (20 Nov 2026): acceptance test run

Built from: the Step 4 scenarios in [features/](../features/) (drafted 20 Nov, Three Amigos review by Kevin
and Trav before sending). Send AFTER prompt 3 has been run and its results recorded in the workbook.
Paste everything below the line. The five .feature files are inlined (21 Nov), because Lovable replied to the first
send that it had only placeholders.

---

Here are the acceptance scenarios for the TJH Volunteer Hub, written in Gherkin (Given / When / Then),
one file per feature. Please do this in order:

1. Reset the demo data before each scenario. Treat the demo date as midday on the date given.
2. Run every scenario by clicking through with the Demo date picker and persona switcher. Don't assume
   anything already works.
3. Report a table: feature, scenario, PASS or FAIL, and what you saw. Skip scenarios tagged @manual and
   say so.
4. Then fix every FAIL, without changing anything that passed, and re-run only the scenarios you fixed.
5. If a scenario needs data you don't have (for example nobody in one of the statuses), add fictional
   seed data rather than changing the scenario, and tell me what you added.
6. If a scenario contradicts something you already built, don't pick a side: list it and ask me.

Keep light and dark mode, brand colours, the demo banner and everything else that already works.

When you've finished, give me the final table and list any new assumptions you made.

THE SCENARIOS (five feature files, A to E)

=== a-sign-up-and-agree.feature ===

@story-A
Feature: Sign up and agree
  A new volunteer can't start without agreeing to TJH volunteer policies.

  Background:
    Given the demo data is reset
    And the demo date is Fri 20 Nov 2026

  @loom
  Scenario: Sign-up can't finish without the agreement
    Given I am a new volunteer on the sign-up page
    When I enter the name "Sam Okafor" and a made-up email
    And I leave the policy agreement unticked
    Then I can't finish sign-up
    And no welcome email appears in the Outbox

  @loom
  Scenario: Agreeing finishes sign-up
    Given I am a new volunteer on the sign-up page
    When I enter the name "Sam Okafor" and a made-up email
    And I tick that I agree to TJH volunteer policies
    And I finish sign-up
    Then I land on the Hub home
    And Support's volunteer list shows Sam Okafor as "Active"
    And the Outbox has one welcome email to Sam Okafor dated 20 Nov 2026

  @widened
  Scenario: Name and email are both needed
    Given I am a new volunteer on the sign-up page
    When I tick the policy agreement but leave the email blank
    Then I can't finish sign-up

  @widened
  Scenario: Placeholder policy text only
    When I open the policy text on the sign-up page
    Then it is marked as placeholder text, not TJH's real policies

=== b-find-and-join-first-meeting.feature ===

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

=== c-attendance-on-join.feature ===

@story-C
Feature: Attendance as a side effect of joining
  Support knows who attended without anyone typing it in. "Attended" means clicked Join in the Hub.

  Background:
    Given the demo data is reset
    And the demo date is Wed 25 Nov 2026

  @loom
  Scenario: Clicking Join records attendance
    Given I am Priya Shah
    When I click Join on today's Weekly Volunteer Meeting
    Then the placeholder meeting link opens in a new tab
    And when I switch to Alex Morgan (Support), the attendance list for that meeting shows Priya Shah
    And nobody typed anything in

  Scenario: Not clicking Join means not on the list
    Given Priya Shah has clicked Join on today's Weekly Volunteer Meeting
    And Sam Okafor has not
    When Alex Morgan (Support) opens the attendance list for that meeting
    Then Priya Shah is listed
    And Sam Okafor is not

  @widened
  Scenario: Joining twice counts once
    Given I am Priya Shah
    When I click Join on today's Weekly Volunteer Meeting twice
    Then the attendance list for that meeting shows Priya Shah once

  @widened
  Scenario: Joining one meeting doesn't mark another
    Given I am Priya Shah
    When I click Join on a working group meeting
    Then the attendance list for the Weekly Volunteer Meeting does not show Priya Shah

=== d-volunteer-status.feature ===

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

=== e-emails-in-outbox.feature ===

@story-E
Feature: The right email at the right moment
  Every email is a preview in the Outbox (to, subject, body, date). Nothing is really sent.

  Background:
    Given the demo data is reset

  Scenario: Welcome after sign-up
    # Also covered in a-sign-up-and-agree.feature
    Given the demo date is Fri 20 Nov 2026
    When Sam Okafor finishes sign-up
    Then the Outbox has one welcome email to Sam Okafor

  @loom
  Scenario: Agenda and reminder the day before the Weekly Volunteer Meeting
    Given Sam Okafor and Priya Shah are Active
    When the demo date is Tue 24 Nov 2026
    Then the Outbox has an agenda email and a reminder email with the Join link for each Active volunteer, for Wed 25 Nov 2026
    And each email shows the meeting time in the recipient's own time zone with the time zone name

  @widened
  Scenario: No agenda or reminder too early
    When the demo date is Mon 23 Nov 2026
    Then the Outbox has no agenda or reminder for Wed 25 Nov 2026

  @widened
  Scenario: No agenda or reminder to anyone not Active
    Given Priya Shah has a break covering Wed 25 Nov 2026
    When the demo date is Tue 24 Nov 2026
    Then the Outbox has no agenda or reminder to Priya Shah for that meeting

  @loom
  Scenario: One missed-meeting reminder, Active volunteers only
    Given Sam Okafor is Active
    And Priya Shah has a break covering Wed 25 Nov 2026
    And Tom is Lapsed
    And nobody clicks Join on the Weekly Volunteer Meeting on Wed 25 Nov 2026
    When the demo date is Thu 26 Nov 2026
    Then the Outbox has exactly one encouraging reminder to Sam Okafor
    And none to Priya Shah, Tom, or anyone Stepped back

  Scenario: No missed-meeting reminder for someone who joined
    Given Sam Okafor is Active
    And Sam clicked Join on the Weekly Volunteer Meeting on Wed 25 Nov 2026
    When the demo date is Thu 26 Nov 2026
    Then the Outbox has no missed-meeting reminder to Sam Okafor

  Scenario: Taking a break
    Given the demo date is Fri 20 Nov 2026
    When Priya Shah books a break from 2 Dec 2026, back on 18 Dec 2026
    Then the Outbox has a notice to Support that Priya is taking a break
    And a message to Priya thanking her and saying she's always welcome back

  Scenario: Stepping back
    Given the demo date is Fri 20 Nov 2026
    When Priya Shah chooses "I'm stepping back"
    Then the Outbox has a notice to Support that Priya has stepped back
    And a message to Priya thanking her, wishing her luck and saying she's always welcome back, to volunteer or to ask for help

  Scenario: Lapsing
    Given Tom is Active and last logged in on Fri 20 Nov 2026
    When the demo date is Sat 12 Dec 2026
    Then the Outbox has one "you're always welcome" message to Tom

  @widened
  Scenario: The lapse message is sent once
    Given Tom lapsed on 12 Dec 2026 and has had the "you're always welcome" message
    When the demo date is Sat 19 Dec 2026
    Then the Outbox still has only one such message to Tom

  @manual
  Scenario: Warm tone, never guilt-tripping
    When Kevin and Trav read every email type in the Outbox
    Then each one reads as friendly and encouraging
    And none blames the volunteer for missing, pausing, stepping back or lapsing
