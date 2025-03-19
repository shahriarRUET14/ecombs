module JwtAuthenticatable
  extend ActiveSupport::Concern

  included do
    # JWT token verification logic
    def authenticate_with_jwt
      header = request.headers['Authorization']
      token = header.split(' ').last if header
      
      begin
        @decoded = JWT.decode(token, Rails.application.credentials.secret_key_base, true, { algorithm: 'HS256' })
        @current_user_id = @decoded[0]['user_id']
        @current_user = User.find(@current_user_id)
      rescue JWT::DecodeError
        render json: { error: 'Invalid token' }, status: :unauthorized
      rescue ActiveRecord::RecordNotFound
        render json: { error: 'User not found' }, status: :not_found
      end
    end

    def current_user
      @current_user ||= User.find(@current_user_id) if @current_user_id
    end
  end
end