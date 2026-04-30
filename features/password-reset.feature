Feature: Password Reset
  As a user who forgot my password
  I want to reset my password
  So that I can regain access to my account

  Background:
    Given the password reset page is open
    And the database contains a user with email "john@example.com"

  Scenario: Successful password reset request
    When I enter email "john@example.com"
    And I click the request reset button
    Then I should see the message "Password reset link sent to your email"
    And a password reset email should be sent to "john@example.com"

  Scenario: Password reset request with non-existent email
    When I enter email "nonexistent@example.com"
    And I click the request reset button
    Then I should see the message "If this email is registered, you will receive a password reset link"
    And no email should be sent

  Scenario: Successful password reset with valid token
    Given I have received a password reset email with a valid token
    When I click the reset link from the email
    And I enter new password "NewSecurePass456"
    And I confirm new password "NewSecurePass456"
    And I click the confirm reset button
    Then I should be redirected to the login page
    And I should see the message "Password has been successfully reset"
    And I should be able to log in with email "john@example.com" and password "NewSecurePass456"

  Scenario: Password reset fails with expired token
    Given I have received a password reset email with an expired token
    When I click the reset link from the email
    Then I should see the error message "Password reset link has expired"
    And I should be redirected to the password reset request page

  Scenario: Password reset fails with invalid token
    When I manually navigate to the password reset page with an invalid token
    Then I should see the error message "Invalid password reset link"
    And I should be redirected to the password reset request page

  Scenario: Password reset fails with mismatched passwords
    Given I have received a password reset email with a valid token
    When I click the reset link from the email
    And I enter new password "NewSecurePass456"
    And I confirm new password "DifferentPass789"
    And I click the confirm reset button
    Then I should remain on the password reset page
    And I should see the validation error "Passwords do not match"
