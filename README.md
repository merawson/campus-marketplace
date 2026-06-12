# Campus Marketplace

## Project Description

Campus Marketplace is a Ruby on Rails web application that allows students to buy and sell used items within a campus community. Users can create accounts, list items for sale, browse available listings, search and filter items, and save items to a personal wishlist.

The application utilizes Rails MVC architecture, ActiveRecord associations, authentication, authorization, CRUD operations, validations, and search/filtering.

---

## Main Features

### User Accounts

* User registration
* User login
* User logout
* Session persistence using Rails sessions
* Password encryption using `has_secure_password`

### Item Listings

* Create new item listings
* View all item listings
* Edit existing listings
* Delete listings
* View detailed information for each item

### Categories

* Organize items into categories
* Filter items by category
* Category management for administrators

### Wishlist

* Save items to a personal wishlist
* Remove items from wishlist
* View all wishlist items

### Search and Filtering

* Search items by title
* Filter items by category

### Authorization

* Users may edit or delete only their own items
* Users cannot modify other users' items
* Only administrators may manage categories

---

## Models and Associations

### User

* has_many :items
* has_many :favorites
* has_many :favorite_items, through: :favorites

### Item

* belongs_to :user
* belongs_to :category
* has_many :favorites

### Category

* has_many :items

### Favorite

* belongs_to :user
* belongs_to :item

---

## Validations

### User

* Name must be present
* Email must be present
* Email must be unique

### Item

* Title must be present
* Description must be present
* Price must be greater than or equal to 0
* Condition must be present

### Category

* Name must be present
* Name must be unique

### Favorite

* User may favorite an item only once

---

## How to Run the Application

Clone the repository:

```bash
git clone <repository-url>
cd campus_marketplace
```

Install dependencies:

```bash
bundle install
```

Set up the database:

```bash
rails db:migrate
```

Load sample data:

```bash
rails db:seed
```

Start the Rails server:

```bash
rails server
```

Open:

```text
http://localhost:3000
```

---

## Sample Accounts

### Administrator

Email:

```text
admin@example.com
```

Password:

```text
password
```

### Regular User

Email:

```text
alice@example.com
```

Password:

```text
password
```

### Regular User

Email:

```text
bob@example.com
```

Password:

```text
password
```

---

## Seed Data

The application includes sample data through `db/seeds.rb`:

* Administrator account
* Multiple users
* Multiple categories
* Multiple marketplace listings

Run:

```bash
rails db:seed
```

to load the sample data.

---

## AWS Deployment Environment

This application is designed to be deployable to AWS.

Typical deployment configuration:

* Ruby on Rails application server
* SQLite development database
* AWS EC2 instance
* GitHub repository integration
* Production web server configuration

Deployment instructions can be adapted for AWS Elastic Beanstalk or EC2 environments.

---

## Screenshots

Screenshots of the following pages may be included:

* Home Page
* Login Page
* Item Listings
* Item Detail Page
* Wishlist Page
* Category Management Page

---

## Known Limitations

* No image uploads for items
* No messaging between buyers and sellers
* No purchase or payment functionality
* Basic styling only

---

## Technologies Used

* Ruby
* Ruby on Rails
* SQLite3
* HTML
* CSS
* BCrypt

---

## Author

CSEN 164 Final Project

Campus Marketplace
