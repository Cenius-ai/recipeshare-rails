require 'rails_helper'

RSpec.describe RecipeCategory, type: :model do
  describe "validations" do
    it "prevents duplicate recipe-category pairs" do
      recipe = create(:recipe)
      category = create(:category, name: "Dessert")
      create(:recipe_category, recipe: recipe, category: category)
      duplicate = build(:recipe_category, recipe: recipe, category: category)
      expect(duplicate).not_to be_valid
    end
  end

  describe "associations" do
    it "belongs to recipe" do
      expect(RecipeCategory.new).to respond_to(:recipe)
    end

    it "belongs to category" do
      expect(RecipeCategory.new).to respond_to(:category)
    end
  end
end
