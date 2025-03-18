require 'rails_helper'

RSpec.describe "Api::Users", type: :request do
  let(:admin) { create(:user, :admin) }
  
  before do
    sign_in admin
  end

  describe "GET /api/users" do
    before do
      create_list(:user, 3)
      # Create high-spending user
      user = create(:user)
      create(:order, user: user, total_amount: 1500)
    end

    it "returns all users" do
      get api_users_path
      
      expect(response).to have_http_status(:ok)
      expect(json_response[:status]).to eq('success')
      expect(json_response[:data].length).to eq(5) # 3 regular + 1 high-spending + 1 admin
    end

    it "returns only high-spending users" do
      get api_users_path, params: { high_spending: true }
      
      expect(response).to have_http_status(:ok)
      expect(json_response[:status]).to eq('success')
      expect(json_response[:data].length).to eq(1)
    end
  end
end 