module Api
  class BaseController < ApplicationController
    before_action :authenticate_user!
    
    private

    def authenticate_user!
      if request.headers['Authorization'].present?
        token = request.headers['Authorization'].split(' ').last
        decoded = JwtToken.decode(token)
        
        if decoded
          @current_user = User.find_by(id: decoded['user_id'])
        end
      end

      unless @current_user
        render json: { 
          status: :error, 
          message: 'Unauthorized access' 
        }, status: :unauthorized
      end
    end

    def current_user
      @current_user
    end
  end
end 