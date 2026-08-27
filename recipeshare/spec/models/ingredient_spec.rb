require 'rails_helper'

RSpec.describe Ingredient, type: :model do
  describe "validations" do
    it "is valid with a name" do
      ingredient = build(:ingredient, name: "all-purpose flour")
      expect(ingredient).to be_valid
    end

    it "requires a name" do
      ingredient = build(:ingredient, name: nil)
      expect(ingredient).not_to be_valid
      expect(ingredient.errors[:name]).to include("can't be blank")
    end

    it "enforces unique names case-insensitively" do
      create(:ingredient, name: "Sugar")
      duplicate = build(:ingredient, name: "sugar")
      expect(duplicate).not_to be_valid
      expect(duplicate.errors[:name]).to include("has already been taken")
    end

    it "limits name to 100 characters" do
      ingredient = build(:ingredient, name: "a" * 101)
      expect(ingredient).not_to be_valid
    end
  end

  describe "associations" do
    it "has many recipe_ingredients" do
      expect(Ingredient.new).to respond_to(:recipe_ingredients)
    end

    it "has many recipes through recipe_ingredients" do
      expect(Ingredient.new).to respond_to(:recipes)
    end
  end

  describe "scopes" do
    it "orders by name" do
      create(:ingredient, name: "Zucchini")
      create(:ingredient, name: "Apple")
      expect(Ingredient.by_name.pluck(:name)).to eq(%w[Apple Zucchini])
    end
  end
end
