require 'rails_helper'

RSpec.describe RecipeIngredient, type: :model do
  describe "validations" do
    it "allows blank quantity" do
      ri = build(:recipe_ingredient, quantity: nil)
      expect(ri).to be_valid
    end

    it "rejects negative quantity" do
      ri = build(:recipe_ingredient, quantity: -1)
      expect(ri).not_to be_valid
    end

    it "rejects zero quantity" do
      ri = build(:recipe_ingredient, quantity: 0)
      expect(ri).not_to be_valid
    end

    it "allows positive quantity" do
      ri = build(:recipe_ingredient, quantity: 2.5)
      expect(ri).to be_valid
    end

    it "limits unit to 50 characters" do
      ri = build(:recipe_ingredient, unit: "a" * 51)
      expect(ri).not_to be_valid
    end
  end

  describe "associations" do
    it "belongs to recipe" do
      expect(RecipeIngredient.new).to respond_to(:recipe)
    end

    it "belongs to ingredient" do
      expect(RecipeIngredient.new).to respond_to(:ingredient)
    end
  end
end
