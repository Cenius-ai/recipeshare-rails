class UsersController < ApplicationController
  def show
    @user = User.find(params[:id])
    @recipes = @user.recipes.includes(:user, :categories).recent.page(params[:page]).per(12)
  end
end
