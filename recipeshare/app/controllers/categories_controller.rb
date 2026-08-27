class CategoriesController < ApplicationController
  def show
    @category = Category.find(params[:id])
    @recipes = Recipe.includes(:user, :categories)
                     .joins(:recipe_categories)
                     .where(recipe_categories: { category_id: @category.id })
                     .recent
                     .page(params[:page])
                     .per(12)
  end
end
