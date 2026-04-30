Feature: User Login
  As a user
  I want to log in to the web application
  So that I can access my account and personal data

  Background:
    Given the login page is open
    And the database contains a user with email "john@example.com" and password "SecurePass123"

  Scenario: Successful login with valid credentials
    When I enter email "john@example.com"
    And I enter password "SecurePass123"
    And I click the login button
    Then I should be redirected to the dashboard
    And I should see the message "Welcome, John!"

  Scenario: Failed login with incorrect password
    When I enter email "john@example.com"
    And I enter password "WrongPassword"
    And I click the login button
    Then I should remain on the login page
    And I should see the error message "Invalid email or password"

  Scenario: Failed login with non-existent email
    When I enter email "nonexistent@example.com"
    And I enter password "SecurePass123"
    And I click the login button
    Then I should remain on the login page
    And I should see the error message "Invalid email or password"

  Scenario: Login with empty email field
    When I leave the email field empty
    And I enter password "SecurePass123"
    And I click the login button
    Then I should remain on the login page
    And I should see the validation error "Email is required"

  Scenario: Login with empty password field
    When I enter email "john@example.com"
    And I leave the password field empty
    And I click the login button
    Then I should remain on the login page
    And I should see the validation error "Password is required"

  Scenario: Login with invalid email format
    When I enter email "invalid-email-format"
    And I enter password "SecurePass123"
    And I click the login button
    Then I should remain on the login page
    And I should see the validation error "Please enter a valid email address"
