# INSTALL.md

## 1. Prerequisites

- Ruby 3.3+ (see `.ruby-version`)
- Bundler (`gem install bundler`)

No external database server is required — the app uses embedded SQLite.

## 2. One-Command Setup

```bash
sh install.sh
```

This installs gems, creates the SQLite database, runs migrations, and loads seed data — then exits.  Safe to re-run (idempotent).

## 3. Seed Data

The seed step creates:

- **5 demo users** (including `cenius@cenius.ai` / `cenius` — the primary demo account)
- **10 realistic recipes** with full ingredient lists, instructions, and categories
- **12 recipe categories** (Breakfast, Lunch, Dinner, Dessert, Appetizer, Soup & Stew, Salad, Baking, Quick & Easy, Vegetarian, Seafood, Grilling)
- **109 shared ingredients**
- **15 comments** across recipes

All seed data is idempotent — safe to re-run: `ruby bin/rails db:seed`.

## 4. Development Server

```bash
bundle exec rails server -b 0.0.0.0 -p 3000
```

The application will be available at `http://localhost:3000`.

**Demo login:** `cenius@cenius.ai` / `cenius`

## 5. Running Tests

```bash
RAILS_ENV=test ruby bin/rails db:create db:migrate
bundle exec rspec
```

## Troubleshooting

- **`bundle install` fails**: Ensure you have build essentials (`build-essential`) and SQLite development libraries (`libsqlite3-dev`).
- **Asset compilation errors**: Run `ruby bin/rails assets:clobber` to clear old assets, then re-run `ruby bin/rails assets:precompile`.
- **Port already in use**: Kill the existing server process or use a different port: `bundle exec rails server -b 0.0.0.0 -p 3001`.
