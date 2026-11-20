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
