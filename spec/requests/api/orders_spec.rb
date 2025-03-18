require 'rails_helper'

RSpec.describe "Api::Orders", type: :request do
  let(:user) { create(:user) }
  let(:product) { create(:product) }
  
  before do
    sign_in user
  end

  describe "POST /api/orders" do
    let(:valid_attributes) do
      {
        order: {
          order_items_attributes: [
            { product_id: product.id, quantity: 2 }
          ]
        }
      }
    end

    context "with valid parameters" do
      it "creates a new order" do
        expect {
          post api_orders_path, params: valid_attributes
        }.to change(Order, :count).by(1)

        expect(response).to have_http_status(:created)
        expect(json_response[:status]).to eq('success')
      end
    end

    context "with invalid parameters" do
      it "does not create a new order" do
        expect {
          post api_orders_path, params: { order: { invalid_param: true } }
        }.not_to change(Order, :count)

        expect(response).to have_http_status(:unprocessable_entity)
        expect(json_response[:status]).to eq('error')
      end
    end
  end

  describe "PATCH /api/orders/:id/status" do
    let(:order) { create(:order, user: user) }

    context "with valid parameters" do
      it "updates the order status" do
        patch api_order_path(order), params: { order: { status: 'completed' } }

        expect(response).to have_http_status(:ok)
        expect(json_response[:status]).to eq('success')
        expect(order.reload.status).to eq('completed')
      end
    end

    context "with invalid parameters" do
      it "does not update the order" do
        patch api_order_path(order), params: { order: { status: 'invalid_status' } }

        expect(response).to have_http_status(:unprocessable_entity)
        expect(json_response[:status]).to eq('error')
      end
    end
  end
end 