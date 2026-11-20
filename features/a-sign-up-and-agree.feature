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
