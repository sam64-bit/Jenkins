Feature: The Internet App - Login Demo

  @smoke
  Scenario: Valid login should pass
    Given I open the Internet App login page
    When I login with username "tomsmith" and password "SuperSecretPassword!"
    Then I should see message containing "You logged into a secure area!"

  @rerun
  Scenario: Valid login should fail (intentional for rerun demo)
    Given I open the Internet App login page
    When I login with username "tomsmith" and password "wrongPassword"
    Then I should see message containing "Your password is invalid!"