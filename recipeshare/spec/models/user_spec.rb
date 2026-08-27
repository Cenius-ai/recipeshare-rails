require "rails_helper"

RSpec.describe User, type: :model do
  describe "validations" do
    subject { build(:user) }

    it { is_expected.to validate_presence_of(:name) }
    it { is_expected.to validate_length_of(:name).is_at_most(100) }
    it { is_expected.to validate_presence_of(:email) }
  end

  describe "associations" do
    it { is_expected.to have_many(:recipes).dependent(:destroy) }
    it { is_expected.to have_many(:comments).dependent(:destroy) }
  end

  describe "devise modules" do
    let(:user) { create(:user) }

    it "authenticates with correct password" do
      expect(user.valid_password?("password123")).to be true
    end

    it "rejects incorrect password" do
      expect(user.valid_password?("wrong")).to be false
    end
  end
end
