# RecipeShare

A Ruby on Rails web application for sharing and discovering recipes. Features include user authentication, recipe management with ingredients and categories, comments, full-text search, and image URLs. Built with server-rendered ERB views and styled with Bootstrap.

## Tech Stack
- **Ruby** 3.3.11
- **Rails** 7.2.3.1
- **Database**: SQLite (development), PostgreSQL (production)
- **Authentication**: Devise ~> 4.9
- **Authorization**: Pundit ~> 2.3
- **Frontend**: Bootstrap 5.3, SCSS, importmap-rails
- **Pagination**: Kaminari ~> 1.2
- **Testing**: RSpec 6.1, FactoryBot 6.4, Faker 3.2, Shoulda Matchers 6.1

## Project Layout
- `app/controllers/` - Application controllers (home, recipes, categories, comments, search, users)
- `app/models/` - ActiveRecord models (User, Recipe, Ingredient, Category, Comment, join models)
- `app/views/` - ERB templates for all pages, including Devise and Kaminari partials
- `app/assets/` - Stylesheets, fonts, images
- `app/javascript/` - JavaScript entry point using importmap
- `config/` - Rails configuration, routes, initializers
- `db/` - Migrations and seed data
- `spec/` - RSpec test suite (models, requests, factories)
- `Dockerfile` - Production Docker setup with multi-stage build
- `.env.example` - Environment variable template

## Quick Start
See [INSTALL.md](INSTALL.md) for detailed setup and [USAGE.md](USAGE.md) for usage instructions.

## Environment Variables
The following environment variables are used (set via `.env` or directly):
- `DB_HOST`, `DB_USERNAME`, `DB_PASSWORD` – PostgreSQL connection details in production
- `RAILS_ENV` – application environment (default: development)
- `RAILS_MASTER_KEY` – required for production; see `config/master.key`

## License
License information not specified.