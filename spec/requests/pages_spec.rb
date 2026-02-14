require 'rails_helper'

RSpec.describe "Pages", type: :request do
  describe "GET /" do
    it "returns http success" do
      get root_url
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /pages/about" do
    it "returns http success" do
      get pages_about_url
      expect(response).to have_http_status(:success)
    end
  end
end
