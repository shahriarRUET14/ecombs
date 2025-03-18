module Api
  class OrdersController < ApplicationController
    before_action :authenticate_user!
    before_action :set_order, only: [:update]

    def create
      @order = current_user.orders.build(order_params)
      
      if @order.save
        render json: {
          status: :success,
          data: OrderSerializer.new(@order).serializable_hash[:data]
        }, status: :created
      else
        render json: {
          status: :error,
          errors: @order.errors.full_messages
        }, status: :unprocessable_entity
      end
    end

    def update
      if @order.update(order_params)
        render json: {
          status: :success,
          data: OrderSerializer.new(@order).serializable_hash[:data]
        }
      else
        render json: {
          status: :error,
          errors: @order.errors.full_messages
        }, status: :unprocessable_entity
      end
    end

    private

    def set_order
      @order = current_user.orders.find(params[:id])
    rescue ActiveRecord::RecordNotFound
      render json: { 
        status: :error, 
        message: 'Order not found' 
      }, status: :not_found
    end

    def order_params
      params.require(:order).permit(:status, order_items_attributes: [:product_id, :quantity])
    end
  end
end 