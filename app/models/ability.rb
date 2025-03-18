class Ability
  include CanCan::Ability

  def initialize(user)
    user ||= User.new

    if user.has_role?(:admin)
      can :manage, :all
    elsif user.has_role?(:customer)
      can :read, :all
      # Add more specific permissions for customers here
    end
  end
end 