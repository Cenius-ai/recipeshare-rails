class Recipe < ApplicationRecord
  belongs_to :user

  has_many :recipe_ingredients, dependent: :destroy
  has_many :ingredients, through: :recipe_ingredients

  has_many :recipe_categories, dependent: :destroy
  has_many :categories, through: :recipe_categories

  has_many :comments, dependent: :destroy

  accepts_nested_attributes_for :recipe_ingredients,
                                allow_destroy: true,
                                reject_if: :all_blank

  validates :title, presence: true, length: { maximum: 200 }
  validates :instructions, presence: true
  validates :description, length: { maximum: 2000 }, allow_blank: true
  validates :image_url, format: { with: URI::DEFAULT_PARSER.make_regexp(%w[http https]),
                                  message: "must be a valid HTTP/HTTPS URL" },
                        allow_blank: true

  scope :recent, -> { order(created_at: :desc) }

  scope :search, ->(query) {
    return none if query.blank?

    if ActiveRecord::Base.connection.adapter_name.downcase == "postgresql"
      left_joins(:ingredients)
        .where(
          "to_tsvector('english', recipes.title) @@ plainto_tsquery('english', ?) OR " \
          "to_tsvector('english', COALESCE(recipes.description, '')) @@ plainto_tsquery('english', ?) OR " \
          "to_tsvector('english', COALESCE(ingredients.name, '')) @@ plainto_tsquery('english', ?)",
          query, query, query
        )
        .distinct
    else
      term = "%#{query}%"
      left_joins(:ingredients)
        .where(
          "recipes.title LIKE ? OR recipes.description LIKE ? OR ingredients.name LIKE ?",
          term, term, term
        )
        .distinct
    end
  }
end
