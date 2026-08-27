require "rails_helper"

RSpec.describe Category, type: :model do
  describe "validations" do
    subject { build(:category, name: "Test Category") }

    it { is_expected.to validate_presence_of(:name) }
    it { is_expected.to validate_length_of(:name).is_at_most(50) }
  end

  describe "uniqueness" do
    before { create(:category, name: "Dessert") }

    it "rejects duplicate names case-insensitively" do
      dup = build(:category, name: "dessert")
      expect(dup).not_to be_valid
    end
  end
end
