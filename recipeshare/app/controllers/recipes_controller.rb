class RecipesController < ApplicationController
  before_action :authenticate_user!, except: %i[index show]
  before_action :set_recipe, only: %i[show edit update destroy]
  before_action :authorize_recipe, only: %i[show edit update destroy]
  after_action :verify_authorized, except: :index

  def index
    @recipes = Recipe.includes(:user, :categories)
                     .recent
                     .page(params[:page])
                     .per(12)
    @categories = Category.by_name
  end

  def show
    @comment = Comment.new
    @comments = @recipe.comments.includes(:user).recent
  end

  def new
    @recipe = current_user.recipes.build
    authorize @recipe
    load_form_data
  end

  def edit
    load_form_data
  end

  def create
    @recipe = current_user.recipes.build(recipe_params)
    authorize @recipe

    if @recipe.save
      redirect_to @recipe, notice: "Recipe was successfully created."
    else
      load_form_data
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @recipe.update(recipe_params)
      redirect_to @recipe, notice: "Recipe was successfully updated."
    else
      load_form_data
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @recipe.destroy!
    redirect_to recipes_url, notice: "Recipe was successfully deleted."
  end

  private

  def set_recipe
    @recipe = Recipe.includes(:user, :ingredients, :categories)
                    .find(params[:id])
  end

  def authorize_recipe
    authorize @recipe
  end

  def load_form_data
    @categories = Category.by_name
    @ingredients = Ingredient.by_name
    # Build 3 blank ingredient lines for new recipes
    3.times { @recipe.recipe_ingredients.build } if @recipe.recipe_ingredients.empty?
  end

  def recipe_params
    params.require(:recipe).permit(
      :title,
      :description,
      :instructions,
      :image_url,
      category_ids: [],
      recipe_ingredients_attributes: %i[
        id
        ingredient_id
        quantity
        unit
        _destroy
      ]
    )
  end
end
