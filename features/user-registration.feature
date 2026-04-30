Feature: User Registration
  As a new user
  I want to register for an account
  So that I can create an account and access the platform

  Background:
    Given the registration page is open
    And the database is cleared of test users

  Scenario: Successful registration with valid data
    When I enter email "newuser@example.com"
    And I enter first name "John"
    And I enter last name "Doe"
    And I enter password "SecurePass123"
    And I confirm password "SecurePass123"
    And I accept the terms and conditions
    And I click the register button
    Then I should be redirected to the login page
    And I should see the message "Registration successful! Please log in."

  Scenario: Registration fails with existing email
    Given the database contains a user with email "existing@example.com"
    When I enter email "existing@example.com"
    And I enter first name "Jane"
    And I enter last name "Smith"
    And I enter password "SecurePass123"
    And I confirm password "SecurePass123"
    And I accept the terms and conditions
    And I click the register button
    Then I should remain on the registration page
    And I should see the error message "Email already in use"

  Scenario: Registration fails with password mismatch
    When I enter email "newuser@example.com"
    And I enter first name "John"
    And I enter last name "Doe"
    And I enter password "SecurePass123"
    And I confirm password "DifferentPass123"
    And I accept the terms and conditions
    And I click the register button
    Then I should remain on the registration page
    And I should see the validation error "Passwords do not match"

  Scenario: Registration fails without accepting terms
    When I enter email "newuser@example.com"
    And I enter first name "John"
    And I enter last name "Doe"
    And I enter password "SecurePass123"
    And I confirm password "SecurePass123"
    And I do not accept the terms and conditions
    And I click the register button
    Then I should remain on the registration page
    And I should see the error message "You must accept the terms and conditions"

  Scenario: Registration fails with weak password
    When I enter email "newuser@example.com"
    And I enter first name "John"
    And I enter last name "Doe"
    And I enter password "123456"
    And I confirm password "123456"
    And I accept the terms and conditions
    And I click the register button
    Then I should remain on the registration page
    And I should see the validation error "Password must be at least 8 characters and contain uppercase, lowercase, and numbers"

  Scenario: Registration fails with missing required fields
    When I enter email "newuser@example.com"
    And I leave the first name field empty
    And I enter last name "Doe"
    And I enter password "SecurePass123"
    And I confirm password "SecurePass123"
    And I accept the terms and conditions
    And I click the register button
    Then I should remain on the registration page
    And I should see the validation error "First name is required"
