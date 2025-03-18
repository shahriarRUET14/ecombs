module Api
  class UsersController < ApplicationController
    before_action :authenticate_user!
    before_action :authorize_admin!

    def index
      users = if params[:high_spending]
        User.joins(:orders)
            .group('users.id')
            .having('SUM(orders.total_amount) > ?', 1000)
      else
        User.all
      end

      render json: {
        status: :success,
        data: UserSerializer.new(users).serializable_hash[:data]
      }
    end

    private

    def authorize_admin!
      unless current_user.has_role?(:admin)
        render json: { 
          status: :error, 
          message: 'Unauthorized access' 
        }, status: :unauthorized
      end
    end
  end
end 