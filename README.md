# README

This is a Rails API-only application that provides a backend endpoints for authentication and user management.
Its based on the tutorial from [Rails 7: API-only app with Devise and JWT for authentication](https://sdrmike.medium.com/rails-7-api-only-app-with-devise-and-jwt-for-authentication-1397211fb97c).

Its built with Rails 7 and Ruby 3.3.

For learning purposes, it uses Devise for authentication and JWT for token-based authentication.

It uses the following technologies:

- Rails 7
- Ruby 3.3
- Devise for authentication
- JWT for token-based authentication
- JSONAPI-Serializer for serializing the API responses

Has a simple user model with name, email, and password.

## Features

- User registration
- User login
- User logout
- User profile (GET /api/v1/user)

## Endpoints:
### POST /signup
  - Creates a new user
  - Request body:
  ```json
   {
    "user": {
        "email": "test@test.com",
        "password": "123456"
        "name": "John Doe"
    }
  }
  ```
### POST /login
  - Logs in a user
  - Request body:
  ```json
  {
    "user": {
        "email": "test@test.com",
        "password": "123456"
    }
  }
  ```
### POST /logout
  - Logs out a user
  - No request body required
  - Add bearer token to the Authorization header

### GET /api/v1/user
  - Returns the current user
  - No request body required
  - Add bearer token to the Authorization header

## Setup

1. Clone the repository
2. Run `bundle install` to install the dependencies
3. Run `rails db:create` to create the database
4. Run `rails db:migrate` to run the migrations
5. Run `rails s` to start the server
