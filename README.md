# Ticket Management System

A lightweight **Rails 8** application for managing tickets with complete **CRUD** functionality. The system allows users to create, view, update, and delete tickets with attributes such as title, description, assignee, reporter, status, priority, due date, and tags.

---

## Overview

This project demonstrates a clean and functional ticket management workflow built with modern Ruby on Rails. It focuses on simplicity, validation, and test coverage while leaving room for future enhancements.

---

## Contents

* Environment Setup
* Ruby & Rails Versions
* Dependencies
* Project Configuration
* Database Initialization
* Running the Application
* Test Suite
* Core Features
* Deployment Notes
* Design Assumptions
* Planned Enhancements

---

## Environment Setup

The application was developed and verified on **Ubuntu 22.04**.

Install required system packages:

```bash
sudo apt-get update -qq
sudo apt-get install -y apt-utils
sudo apt-get install -y -qq libsqlite3-dev
sudo apt-get install -y -qq mysql-client libmysqlclient-dev
sudo apt-get install -y git
sudo apt-get install -y curl
sudo apt-get install -y libkrb5-dev
sudo apt-get install -y libmagickwand-dev imagemagick
```

---

##  Ruby & Rails Versions

* **Ruby:** 3.3.0
* **Rails:** 8.0.4

Ruby version management is handled using **RVM** (recommended).

### Install RVM and Ruby

```bash
curl -sSL https://rvm.io/mpapis.asc | gpg --import -
curl -sSL https://rvm.io/pkuczynski.asc | gpg --import -
curl -sSL https://get.rvm.io | bash -s stable

source /etc/profile.d/rvm.sh
echo rvm_autoupdate_flag=2 >> ~/.rvmrc
rvm reload
rvm requirements

rvm install ruby-3.3.0
rvm alias create default ruby-3.3.0
ruby -v
```

---

## Dependencies

* SQLite3 (development & test)
* MySQL client libraries (optional / future use)
* A modern web browser (Chrome, Firefox)

---

## Project Configuration

Clone the repository and install dependencies:

```bash
git clone https://github.com/naidupotturu/Ticket-Magement-System.git
cd Ticket-Magement-System 
bundle install
```

---

## Database Initialization

Set up the database schema and seed sample data:

```bash
rails db:create
rails db:migrate
rails db:seed
```

Seeding creates default users and sample tickets.

---

## Running the Application

Start the Rails server:

```bash
rails server
```

Visit the application in your browser:

```
http://localhost:3000
```

---

## Running Tests

The project uses **RSpec** for testing.

```bash
rails db:create RAILS_ENV=test
rails db:migrate RAILS_ENV=test
bundle exec rspec
```

Model validations and CRUD behavior are covered.

---

## Ticket Features

* **Create, Read, Update, Delete** tickets
* **Search & Filter** by title, status
* **Modal-based views** for ticket details
* **Validations** for status and description length
* **Tags** stored as comma-separated values

### Status Options

```ruby
["New", "In Progress", "Blocked", "Completed"]
```

---

## Deployment Notes

* Deploy as a standard Rails application
* Configure production database credentials in `config/database.yml`
* Precompile assets if required:

```bash
rails assets:precompile RAILS_ENV=production
```

---

## Design Assumptions

* Users must exist before tickets can be assigned
* Tags are stored as plain comma-separated strings
* Ticket descriptions are limited to **1000 characters**
* Ticket details are displayed using modal popups instead of dedicated pages

---

## Planned Enhancements

* **Sorting:** Order tickets by status or due date
* **Users Module:** Provides user management functionality to support assigning and reporting tickets within the system
* **Advanced Filters:** Enables filtering tickets based on date ranges, assigned users, and reporting users.
* **Pagination:** Improve performance for large ticket sets
* **UI/UX Improvements:** Responsive layout, accessibility, visual indicators
* **Authentication & Authorization:** User login and role-based access
---

## Summary

This Ticket Management System serves as a solid foundation for a real-world issue tracking tool, emphasizing clarity, maintainability, and extensibility.
