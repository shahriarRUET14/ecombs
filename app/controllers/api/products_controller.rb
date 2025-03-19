module Api
  class ProductsController < ApplicationController
    before_action :authenticate_user!, except: [:index]
    before_action :authorize_admin!, only: [:update]
    before_action :set_product, only: [:show, :update]

    def index
      @products = Product.all
      render json: @products
    end

    def show
      @product = Product.find(params[:id])
      render json: @product
    rescue ActiveRecord::RecordNotFound
      render json: { error: 'Product not found' }, status: :not_found
    end

    def update
      if @product.update(product_params)
        render json: @product
      else
        render json: { errors: @product.errors.full_messages }, status: :unprocessable_entity
      end
    end

    private

    def set_product
      @product = Product.find(params[:id])
    end

    def product_params
      params.require(:product).permit(:price, :stock)
    end

    def authorize_admin!
      unless current_user.has_role?(:admin)
        render json: { error: 'Unauthorized' }, status: :forbidden
      end
    end
  end
end 