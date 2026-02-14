require 'rails_helper'

RSpec.describe "/ideas", type: :request do
  let(:valid_attributes) { { name: "Test Idea", description: "A great idea" } }
  let(:invalid_attributes) { { name: "", description: "Missing name" } }

  describe "GET /index" do
    it "renders a successful response" do
      create(:idea)
      get ideas_url
      expect(response).to be_successful
    end
  end

  describe "GET /show" do
    it "renders a successful response" do
      idea = create(:idea)
      get idea_url(idea)
      expect(response).to be_successful
    end
  end

  describe "GET /new" do
    it "renders a successful response" do
      get new_idea_url
      expect(response).to be_successful
    end
  end

  describe "GET /edit" do
    it "renders a successful response" do
      idea = create(:idea)
      get edit_idea_url(idea)
      expect(response).to be_successful
    end
  end

  describe "POST /create" do
    context "with valid parameters" do
      it "creates a new Idea" do
        expect {
          post ideas_url, params: { idea: valid_attributes }
        }.to change(Idea, :count).by(1)
      end

      it "redirects to the created idea" do
        post ideas_url, params: { idea: valid_attributes }
        expect(response).to redirect_to(idea_url(Idea.last))
      end
    end

    context "with invalid parameters" do
      it "does not create a new Idea" do
        expect {
          post ideas_url, params: { idea: invalid_attributes }
        }.to change(Idea, :count).by(0)
      end

      it "renders a response with 422 status" do
        post ideas_url, params: { idea: invalid_attributes }
        expect(response).to have_http_status(:unprocessable_content)
      end
    end
  end

  describe "PATCH /update" do
    context "with valid parameters" do
      it "updates the requested idea" do
        idea = create(:idea)
        patch idea_url(idea), params: { idea: { name: "Updated Name" } }
        idea.reload
        expect(idea.name).to eq("Updated Name")
      end

      it "redirects to the idea" do
        idea = create(:idea)
        patch idea_url(idea), params: { idea: { name: "Updated Name" } }
        expect(response).to redirect_to(idea_url(idea))
      end
    end

    context "with invalid parameters" do
      it "renders a response with 422 status" do
        idea = create(:idea)
        patch idea_url(idea), params: { idea: invalid_attributes }
        expect(response).to have_http_status(:unprocessable_content)
      end
    end
  end

  describe "DELETE /destroy" do
    it "destroys the requested idea" do
      idea = create(:idea)
      expect {
        delete idea_url(idea)
      }.to change(Idea, :count).by(-1)
    end

    it "redirects to the ideas list" do
      idea = create(:idea)
      delete idea_url(idea)
      expect(response).to redirect_to(ideas_url)
    end
  end
end
