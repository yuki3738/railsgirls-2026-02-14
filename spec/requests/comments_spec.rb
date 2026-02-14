require 'rails_helper'

RSpec.describe "/ideas/:idea_id/comments", type: :request do
  let(:idea) { create(:idea) }
  let(:valid_attributes) { { user_name: "Alice", body: "Great idea!" } }
  let(:invalid_attributes) { { user_name: "", body: "" } }

  describe "POST /create" do
    context "with valid parameters" do
      it "creates a new Comment" do
        expect {
          post idea_comments_url(idea), params: { comment: valid_attributes }
        }.to change(Comment, :count).by(1)
      end

      it "redirects to the idea" do
        post idea_comments_url(idea), params: { comment: valid_attributes }
        expect(response).to redirect_to(idea_url(idea))
      end
    end

    context "with invalid parameters" do
      it "does not create a new Comment" do
        expect {
          post idea_comments_url(idea), params: { comment: invalid_attributes }
        }.to change(Comment, :count).by(0)
      end

      it "redirects to the idea with an alert" do
        post idea_comments_url(idea), params: { comment: invalid_attributes }
        expect(response).to redirect_to(idea_url(idea))
        expect(flash[:alert]).to eq("Comment could not be saved.")
      end
    end
  end

  describe "DELETE /destroy" do
    it "destroys the requested comment" do
      comment = create(:comment, idea: idea)
      expect {
        delete idea_comment_url(idea, comment)
      }.to change(Comment, :count).by(-1)
    end

    it "redirects to the idea" do
      comment = create(:comment, idea: idea)
      delete idea_comment_url(idea, comment)
      expect(response).to redirect_to(idea_url(idea))
    end
  end
end
