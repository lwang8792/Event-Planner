# Event Planner

## Project Description

Event Planner is a Ruby on Rails web application that allows users to create, browse, and register for events. Users can create accounts, manage their own events, register for events created by others, and participate in event discussions through comments.

## Main Features

* User sign up, login, and logout
* Event creation, editing, and deletion
* Event registration and cancellation
* Event categories
* Filter events by category
* Comment on events
* Edit and delete your own comments
* My Events page showing:
  * Events created by the user
  * Events the user has registered for
* Authorization to prevent users from editing or deleting content that belongs to other users
* Event images displayed by category

## Models and Associations

### User

* has_many :events
* has_many :registrations
* has_many :comments
* has_many :registered_events, through: :registrations

### Event

* belongs_to :user
* belongs_to :category
* has_many :registrations
* has_many :comments

### Category

* has_many :events

### Registration

* belongs_to :user
* belongs_to :event

### Comment

* belongs_to :user
* belongs_to :event

## How to Run the Application

1. Clone the repository

```bash
git clone https://github.com/lwang8792/Event-Planner.git
cd event_planner
```

2. Install dependencies

```bash
bundle install
```

3. Set up the database

```bash
rails db:create
rails db:migrate
rails db:seed
```

4. Start the server

```bash
rails server
```

5. Open your browser and visit:

```text
http://localhost:3000
```

## Sample Users

After running:

```bash
rails db:seed
```

you can use the sample users created in the seed file.

## Known Limitations

* Event images are based on category and are not uploaded individually.
* No admin account functionality is implemented.
* Events cannot currently be filtered by date.

## Technologies Used

* Ruby on Rails
* SQLite3
* HTML
* CSS
* ActiveRecord
* Rails Sessions Authentication
