class SearchController < ApplicationController
  def index
    @query = params[:q].to_s.strip
    if @query.present?
      @recipes = Recipe.includes(:user, :categories)
                       .search(@query)
                       .page(params[:page])
                       .per(12)
    else
      @recipes = Recipe.none.page(params[:page])
    end
  end
end
