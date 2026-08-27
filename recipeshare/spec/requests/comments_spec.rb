require "rails_helper"

RSpec.describe "Comments", type: :request do
  let(:user) { create(:user) }
  let(:recipe) { create(:recipe, user: user) }

  describe "POST /recipes/:recipe_id/comments (comment creation — critical path)" do
    context "when signed in" do
      before { sign_in user }

      it "creates a comment on a recipe and displays it" do
        post recipe_comments_path(recipe), params: {
          comment: { body: "This looks delicious!" }
        }

        expect(response).to redirect_to(recipe_path(recipe))
        follow_redirect!
        expect(response.body).to include("This looks delicious!")
        expect(response.body).to include("Comment added.")
      end

      it "assigns the comment to the current user" do
        post recipe_comments_path(recipe), params: {
          comment: { body: "Ownership check comment." }
        }

        expect(Comment.last.user).to eq(user)
        expect(Comment.last.recipe).to eq(recipe)
      end

      it "rejects an empty comment body" do
        post recipe_comments_path(recipe), params: {
          comment: { body: "" }
        }

        expect(response).to have_http_status(:unprocessable_entity)
      end
    end

    context "when not signed in" do
      it "redirects to sign in (auth required for comment creation)" do
        post recipe_comments_path(recipe), params: {
          comment: { body: "Nice recipe!" }
        }

        expect(response).to redirect_to(new_user_session_path)
      end
    end
  end

  describe "DELETE /recipes/:recipe_id/comments/:id" do
    let(:comment) { create(:comment, recipe: recipe, user: user) }

    context "when the comment owner is signed in" do
      before { sign_in user }

      it "deletes the comment" do
        delete recipe_comment_path(recipe, comment)

        expect(response).to redirect_to(recipe_path(recipe))
        expect(Comment.find_by(id: comment.id)).to be_nil
      end
    end

    context "when a different user is signed in" do
      let(:other_user) { create(:user, email: "other@example.com") }
      before { sign_in other_user }

      it "does not delete another user's comment" do
        delete recipe_comment_path(recipe, comment)

        expect(response).to redirect_to(recipe_path(recipe))
        expect(Comment.find_by(id: comment.id)).to be_present
      end
    end

    context "when not signed in" do
      it "redirects to sign in" do
        delete recipe_comment_path(recipe, comment)

        expect(response).to redirect_to(new_user_session_path)
      end
    end
  end
end
