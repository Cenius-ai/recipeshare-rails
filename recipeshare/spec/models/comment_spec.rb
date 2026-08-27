require "rails_helper"

RSpec.describe Comment, type: :model do
  describe "validations" do
    subject { build(:comment) }

    it { is_expected.to validate_presence_of(:body) }
    it { is_expected.to validate_length_of(:body).is_at_most(2000) }
  end

  describe "associations" do
    it { is_expected.to belong_to(:user) }
    it { is_expected.to belong_to(:recipe) }
  end

  describe "#author_name" do
    it "returns the user's name when present" do
      user = create(:user, name: "Jane Doe")
      comment = create(:comment, user: user)

      expect(comment.author_name).to eq("Jane Doe")
    end

    it "falls back to email prefix when name is not set" do
      user = create(:user, name: "OK", email: "jane.smith@example.com")
      comment = create(:comment, user: user)

      # Override name to simulate a user without a display name
      user.update_columns(name: nil)
      comment.reload

      expect(comment.author_name).to eq("jane.smith")
    end
  end
end
