class ApplicationController < ActionController::API
  include Authorization
  before_action :configure_permitted_parameters, if: :devise_controller?
  before_action :set_cors_headers

  protected

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [:name, :phone, :address])
    devise_parameter_sanitizer.permit(:account_update, keys: [:name, :phone, :address])
  end

  private

  def set_cors_headers
    headers['Access-Control-Allow-Origin'] = '*'
    headers['Access-Control-Allow-Methods'] = 'POST, PUT, DELETE, GET, OPTIONS'
    headers['Access-Control-Request-Method'] = '*'
    headers['Access-Control-Allow-Headers'] = 'Origin, X-Requested-With, Content-Type, Accept, Authorization'
  end
end
