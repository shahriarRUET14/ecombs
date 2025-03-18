module Api
  module Admin
    class OrdersController < ApplicationController
      before_action :authenticate_admin!
      before_action :set_order, only: [:show, :update]

      def index
        @orders = Order.all
        render json: @orders
      end

      def show
        render json: @order
      end

      def update
        if @order.update(order_params)
          render json: @order
        else
          render json: { errors: @order.errors.full_messages }, status: :unprocessable_entity
        end
      end

      private

      def set_order
        @order = Order.find(params[:id])
      rescue ActiveRecord::RecordNotFound
        render json: { error: 'Order not found' }, status: :not_found
      end

      def order_params
        params.require(:order).permit(:status)
      end

      def authenticate_admin!
        unless current_user&.admin?
          render json: { error: 'Unauthorized' }, status: :unauthorized
        end
      end
    end
  end
end
