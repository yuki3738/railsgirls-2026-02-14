require 'rails_helper'

RSpec.describe Comment, type: :model do
  describe "validations" do
    it "is valid with user_name, body, and idea" do
      comment = build(:comment)
      expect(comment).to be_valid
    end

    it "is invalid without a user_name" do
      comment = build(:comment, user_name: nil)
      expect(comment).not_to be_valid
      expect(comment.errors[:user_name]).to include("can't be blank")
    end

    it "is invalid without a body" do
      comment = build(:comment, body: nil)
      expect(comment).not_to be_valid
      expect(comment.errors[:body]).to include("can't be blank")
    end
  end

  describe "associations" do
    it "belongs to an idea" do
      association = described_class.reflect_on_association(:idea)
      expect(association.macro).to eq :belongs_to
    end
  end
end
