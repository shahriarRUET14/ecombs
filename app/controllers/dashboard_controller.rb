class DashboardController < ApplicationController
  before_action :authenticate_user!

  def index
    @products = Product.all
    @orders = current_user.orders.includes(:order_items, :products)
  end
end 