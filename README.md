# README

This is a Rails API-only application that provides a backend for the Fluffy Transit mobile app.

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

Endpoints:
- POST /signup
- POST /login
- POST /logout
- GET /me

## Setup

1. Clone the repository
2. Run `bundle install` to install the dependencies
3. Run `rails db:create` to create the database
4. Run `rails db:migrate` to run the migrations
5. Run `rails s` to start the server
