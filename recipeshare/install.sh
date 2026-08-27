#!/usr/bin/env bash
set -euo pipefail

echo "==> Installing RecipeShare..."

# 1. Install Ruby dependencies
echo "==> Installing gems..."
bundle install

# 2. Database setup (idempotent — db:prepare = create + migrate)
echo "==> Setting up database..."
ruby bin/rails db:prepare

# 3. Seed demo data (idempotent — safe to re-run)
echo "==> Seeding demo data..."
ruby bin/rails db:seed

echo ""
echo "========================================="
echo "  RecipeShare is ready!"
echo ""
echo "  Start: bundle exec rails server -b 0.0.0.0 -p 3000"
echo "  Demo login: cenius@cenius.ai / cenius"
echo "========================================="
