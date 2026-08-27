# Usage

After starting the server (`bin/rails server`), access the application at `http://localhost:3000`.

### Home Page
The root URL displays the home page with featured recipes and navigation links.

### User Authentication
- **Sign up**: `http://localhost:3000/users/sign_up`
- **Log in**: `http://localhost:3000/users/sign_in`
- **Edit profile**: `http://localhost:3000/users/edit`

Use curl examples:
```bash
# Log in (Devise session)
curl -X POST http://localhost:3000/users/sign_in \
  -d "user[email]=test@example.com&user[password]=password" \
  -c cookies.txt

# Access authenticated pages
curl -b cookies.txt http://localhost:3000/recipes
```

### Recipes
- **List all recipes**: `http://localhost:3000/recipes`
  Paginated with Kaminari; use `?page=2` to navigate.
- **View a recipe**: `http://localhost:3000/recipes/1`
  Shows details, ingredients, categories, and comments.
- **Create a new recipe** (authenticated): `http://localhost:3000/recipes/new`
  Form includes fields for title, description, image URL, and nested ingredient fields.
- **Search recipes**: `http://localhost:3000/search?query=chicken`
  Full-text search across recipe titles and descriptions.
- **Categories**: `http://localhost:3000/categories/1`
  Lists recipes belonging to a specific category.
- **Comments**: Authenticated users can post comments on recipe pages.

Example curl to search:
```bash
curl http://localhost:3000/search?query=pasta
```

### User Profile
Each user has a public profile page at `http://localhost:3000/users/:id` showing their submitted recipes.

### Seed Data
Run `bin/rails db:seed` to create sample users, recipes, and comments for testing.

Note: Most destructive actions (create, update, delete) require a valid CSRF token and are best performed through the web browser.