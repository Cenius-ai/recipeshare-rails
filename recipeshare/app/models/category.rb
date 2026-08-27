class Category < ApplicationRecord
  has_many :recipe_categories, dependent: :restrict_with_error
  has_many :recipes, through: :recipe_categories

  validates :name, presence: true, uniqueness: { case_sensitive: false }, length: { maximum: 50 }

  scope :by_name, -> { order(:name) }
end
