require 'rails_helper'

RSpec.describe "Api::Products", type: :request do
  describe "GET /api/products" do
    before do
      create_list(:product, 3)
    end

    it "returns all products" do
      get api_products_path
      
      expect(response).to have_http_status(:ok)
      expect(json_response[:status]).to eq('success')
      expect(json_response[:data].length).to eq(3)
    end
  end

  describe "GET /api/products/:id" do
    let(:product) { create(:product) }

    it "returns the requested product" do
      get api_product_path(product)
      
      expect(response).to have_http_status(:ok)
      expect(json_response[:status]).to eq('success')
      expect(json_response[:data][:id].to_i).to eq(product.id)
    end

    it "returns not found for non-existent product" do
      get api_product_path(id: 999999)
      
      expect(response).to have_http_status(:not_found)
      expect(json_response[:status]).to eq('error')
    end
  end
end 