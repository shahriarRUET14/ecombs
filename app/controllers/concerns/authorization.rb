module Authorization
  extend ActiveSupport::Concern

  included do
    rescue_from CanCan::AccessDenied do |exception|
      redirect_to root_path, alert: exception.message
    end
  end

  def current_ability
    @current_ability ||= Ability.new(current_user)
  end
end 