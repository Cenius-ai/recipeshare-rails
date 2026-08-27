require "rails_helper"

RSpec.describe "Recipes", type: :request do
  let(:user) { create(:user) }
  let(:other_user) { create(:user, email: "other@example.com") }
  let(:recipe) { create(:recipe, user: user) }

  describe "GET /recipes" do
    it "returns the recipe index page" do
      get recipes_path
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("All Recipes")
    end
  end

  describe "GET /recipes/:id" do
    it "returns the recipe show page" do
      get recipe_path(recipe)
      expect(response).to have_http_status(:ok)
      expect(response.body).to include(recipe.title)
    end
  end

  describe "GET /recipes/new" do
    context "when not signed in" do
      it "redirects to sign in" do
        get new_recipe_path
        expect(response).to redirect_to(new_user_session_path)
      end
    end

    context "when signed in" do
      before { sign_in user }

      it "returns the new recipe form" do
        get new_recipe_path
        expect(response).to have_http_status(:ok)
        expect(response.body).to include("New Recipe")
      end
    end
  end

  describe "POST /recipes (recipe creation — critical path)" do
    context "when signed in" do
      before { sign_in user }

      it "creates a recipe with valid params and redirects to show" do
        post recipes_path, params: {
          recipe: {
            title: "Test Recipe",
            description: "A test recipe description",
            instructions: "Step 1. Do something.",
            image_url: "https://example.com/photo.jpg"
          }
        }

        expect(response).to redirect_to(recipe_path(Recipe.last))
        follow_redirect!
        expect(response.body).to include("Test Recipe")
        expect(response.body).to include("Recipe was successfully created.")
      end

      it "assigns the current user as the recipe owner" do
        post recipes_path, params: {
          recipe: {
            title: "Ownership Test",
            instructions: "Step 1. Verify owner."
          }
        }

        expect(Recipe.last.user).to eq(user)
      end

      it "enforces Pundit authorization — only signed-in users may create" do
        expect_any_instance_of(RecipePolicy).to receive(:create?).and_call_original

        post recipes_path, params: {
          recipe: {
            title: "Policy Check Recipe",
            instructions: "Step 1. Verify policy called."
          }
        }

        expect(response).to redirect_to(recipe_path(Recipe.last))
      end

      it "creates a recipe with nested ingredients" do
        ingredient = create(:ingredient, name: "test flour")
        category   = create(:category, name: "Test Baking")

        post recipes_path, params: {
          recipe: {
            title: "Nested Ingredient Recipe",
            instructions: "Step 1. Mix ingredients.",
            category_ids: [category.id],
            recipe_ingredients_attributes: {
              "0" => {
                ingredient_id: ingredient.id,
                quantity: "2.5",
                unit: "cups",
                _destroy: "false"
              }
            }
          }
        }

        created = Recipe.last
        expect(created.ingredients).to include(ingredient)
        expect(created.categories).to include(category)
        expect(created.recipe_ingredients.first.quantity).to eq(2.5)
        expect(created.recipe_ingredients.first.unit).to eq("cups")
      end

      it "rejects invalid recipe data (empty title)" do
        post recipes_path, params: {
          recipe: {
            title: "",
            instructions: ""
          }
        }

        expect(response).to have_http_status(:unprocessable_entity)
        expect(response.body).to include("error")
      end
    end

    context "when not signed in" do
      it "redirects to sign in (auth required for create)" do
        post recipes_path, params: {
          recipe: { title: "Test", instructions: "Steps" }
        }

        expect(response).to redirect_to(new_user_session_path)
      end
    end
  end

  describe "GET /recipes/:id/edit" do
    context "when the owner is signed in" do
      before { sign_in user }

      it "returns the edit form" do
        get edit_recipe_path(recipe)
        expect(response).to have_http_status(:ok)
        expect(response.body).to include("Edit Recipe")
      end
    end

    context "when a different user is signed in" do
      before { sign_in other_user }

      it "redirects with an unauthorized alert" do
        get edit_recipe_path(recipe)
        expect(response).to redirect_to(root_path)
        follow_redirect!
        expect(response.body).to include("not authorized")
      end
    end
  end

  describe "PATCH /recipes/:id" do
    context "when the owner is signed in" do
      before { sign_in user }

      it "updates the recipe" do
        patch recipe_path(recipe), params: {
          recipe: { title: "Updated Title" }
        }

        expect(response).to redirect_to(recipe_path(recipe))
        expect(recipe.reload.title).to eq("Updated Title")
      end
    end

    context "when a different user is signed in" do
      before { sign_in other_user }

      it "does not update and redirects" do
        patch recipe_path(recipe), params: {
          recipe: { title: "Hacked Title" }
        }

        expect(response).to redirect_to(root_path)
        expect(recipe.reload.title).not_to eq("Hacked Title")
      end
    end
  end

  describe "DELETE /recipes/:id" do
    context "when the owner is signed in" do
      before { sign_in user }

      it "deletes the recipe" do
        delete recipe_path(recipe)

        expect(response).to redirect_to(recipes_path)
        expect(Recipe.find_by(id: recipe.id)).to be_nil
      end
    end

    context "when a different user is signed in" do
      before { sign_in other_user }

      it "does not delete the recipe" do
        delete recipe_path(recipe)

        expect(response).to redirect_to(root_path)
        expect(Recipe.find_by(id: recipe.id)).to be_present
      end
    end
  end
end
