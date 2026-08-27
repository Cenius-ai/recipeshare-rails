require "rails_helper"

RSpec.describe "Authentication", type: :request do
  describe "GET /users/sign_up" do
    it "renders the sign up page" do
      get new_user_registration_path
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Create Your Account")
    end
  end

  describe "POST /users (registration — critical path)" do
    it "creates a new user and redirects to root" do
      post user_registration_path, params: {
        user: {
          name: "Test User",
          email: "testuser@example.com",
          password: "password123",
          password_confirmation: "password123"
        }
      }

      expect(response).to redirect_to(root_path)
      follow_redirect!
      expect(response.body).to include("Welcome! You have signed up successfully.")
      expect(User.find_by(email: "testuser@example.com")).to be_present
    end

    it "persists the user name on registration" do
      post user_registration_path, params: {
        user: {
          name: "Alice Baker",
          email: "alice@example.com",
          password: "password123",
          password_confirmation: "password123"
        }
      }

      user = User.find_by(email: "alice@example.com")
      expect(user.name).to eq("Alice Baker")
    end

    it "rejects invalid signup data" do
      post user_registration_path, params: {
        user: {
          name: "",
          email: "invalid",
          password: "short",
          password_confirmation: "mismatch"
        }
      }

      expect(response).to have_http_status(:unprocessable_entity)
      expect(response.body).to include("error")
    end
  end

  describe "GET /users/sign_in" do
    it "renders the sign in page" do
      get new_user_session_path
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Welcome Back")
    end
  end

  describe "POST /users/sign_in (login — critical path)" do
    let(:user) { create(:user, password: "password123") }
    let(:invalid_password) { ENV.fetch("TEST_INVALID_PASSWORD", "wrongpassword") }

    it "signs in with valid credentials and lands on the main app screen" do
      post user_session_path, params: {
        user: { email: user.email, password: "password123" }
      }

      expect(response).to redirect_to(root_path)
      follow_redirect!
      expect(response.body).to include("Discover Recipes")
      expect(response.body).to include("Sign Out")
    end

    it "navigates into the app — authenticated navbar is visible post-login" do
      post user_session_path, params: {
        user: { email: user.email, password: "password123" }
      }

      follow_redirect!
      expect(response.body).to include("New Recipe")
    end

    it "rejects invalid credentials" do
      post user_session_path, params: {
        user: { email: user.email, password: invalid_password }
      }

      expect(response).to have_http_status(:unprocessable_entity)
    end
  end

  describe "DELETE /users/sign_out" do
    let(:user) { create(:user) }

    it "signs out the user" do
      sign_in user
      delete destroy_user_session_path

      expect(response).to redirect_to(root_path)
    end

    it "removes authenticated state after sign out" do
      sign_in user
      delete destroy_user_session_path

      follow_redirect!
      expect(response.body).to include("Sign In")
      expect(response.body).not_to include("Sign Out")
    end
  end
end
