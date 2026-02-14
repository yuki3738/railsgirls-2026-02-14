require 'rails_helper'

RSpec.describe Idea, type: :model do
  describe "validations" do
    it "is valid with a name" do
      idea = build(:idea)
      expect(idea).to be_valid
    end

    it "is invalid without a name" do
      idea = build(:idea, name: nil)
      expect(idea).not_to be_valid
      expect(idea.errors[:name]).to include("can't be blank")
    end
  end

  describe "associations" do
    it "has many comments" do
      association = described_class.reflect_on_association(:comments)
      expect(association.macro).to eq :has_many
    end

    it "destroys associated comments when destroyed" do
      idea = create(:idea)
      create(:comment, idea: idea)
      expect { idea.destroy }.to change(Comment, :count).by(-1)
    end
  end
end
