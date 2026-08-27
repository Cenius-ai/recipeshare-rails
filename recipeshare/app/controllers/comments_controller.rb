class CommentsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_recipe

  def create
    @comment = @recipe.comments.build(comment_params)
    @comment.user = current_user

    if @comment.save
      redirect_to @recipe, notice: "Comment added."
    else
      @comments = @recipe.comments.includes(:user).recent
      flash.now[:alert] = "Comment could not be saved."
      render "recipes/show", status: :unprocessable_entity
    end
  end

  def destroy
    @comment = @recipe.comments.find(params[:id])

    if @comment.user == current_user
      @comment.destroy
      redirect_to @recipe, notice: "Comment removed."
    else
      redirect_to @recipe, alert: "You can only delete your own comments."
    end
  end

  private

  def set_recipe
    @recipe = Recipe.find(params[:recipe_id])
  end

  def comment_params
    params.require(:comment).permit(:body)
  end
end
