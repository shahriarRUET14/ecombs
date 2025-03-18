class UserSerializer
  include JSONAPI::Serializer
  
  attributes :id, :email, :name, :phone, :address, :created_at
  
  attribute :roles do |user|
    user.roles.pluck(:name)
  end
end 