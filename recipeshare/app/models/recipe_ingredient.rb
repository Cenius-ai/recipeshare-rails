class RecipeIngredient < ApplicationRecord
  belongs_to :recipe
  belongs_to :ingredient

  validates :quantity, numericality: { greater_than: 0 }, allow_nil: true
  validates :unit, length: { maximum: 50 }, allow_blank: true
end
