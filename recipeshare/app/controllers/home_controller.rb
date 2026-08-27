class HomeController < ApplicationController
  def index
    @recipes = Recipe.includes(:user, :categories).recent.limit(3)
  end
end
