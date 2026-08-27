require "rails_helper"

RSpec.describe Recipe, type: :model do
  describe "validations" do
    subject { build(:recipe) }

    it { is_expected.to validate_presence_of(:title) }
    it { is_expected.to validate_length_of(:title).is_at_most(200) }
    it { is_expected.to validate_presence_of(:instructions) }
    it { is_expected.to validate_length_of(:description).is_at_most(2000) }
  end

  describe "associations" do
    it { is_expected.to belong_to(:user) }
    it { is_expected.to have_many(:recipe_ingredients).dependent(:destroy) }
    it { is_expected.to have_many(:ingredients).through(:recipe_ingredients) }
    it { is_expected.to have_many(:recipe_categories).dependent(:destroy) }
    it { is_expected.to have_many(:categories).through(:recipe_categories) }
    it { is_expected.to have_many(:comments).dependent(:destroy) }
  end

  describe "scopes" do
    describe ".recent" do
      it "returns recipes ordered by created_at descending" do
        older = create(:recipe, created_at: 2.days.ago)
        newer = create(:recipe, created_at: 1.day.ago)

        expect(Recipe.recent.first).to eq(newer)
      end
    end

    describe ".search" do
      it "returns recipes matching the title" do
        match = create(:recipe, title: "Chocolate Cake")
        no_match = create(:recipe, title: "Vanilla Ice Cream")

        results = Recipe.search("chocolate")
        expect(results).to include(match)
        expect(results).not_to include(no_match)
      end

      it "returns nothing for blank query" do
        create(:recipe, title: "Something")
        expect(Recipe.search("")).to be_empty
      end
    end
  end

  describe "accepts_nested_attributes_for" do
    it "accepts nested attributes for recipe_ingredients" do
      ingredient = create(:ingredient)
      recipe = build(:recipe, user: create(:user))

      recipe.recipe_ingredients_attributes = [
        { ingredient_id: ingredient.id, quantity: 2, unit: "cups" }
      ]
      recipe.save!

      expect(recipe.ingredients).to include(ingredient)
    end
  end

  describe "image_url validation" do
    it "accepts valid HTTP URLs" do
      recipe = build(:recipe, image_url: "https://example.com/photo.jpg")
      expect(recipe).to be_valid
    end

    it "accepts blank image_url" do
      recipe = build(:recipe, image_url: "")
      expect(recipe).to be_valid
    end

    it "rejects invalid URLs" do
      recipe = build(:recipe, image_url: "not-a-url")
      expect(recipe).not_to be_valid
    end
  end
end
