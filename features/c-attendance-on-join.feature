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
