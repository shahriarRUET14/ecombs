# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Clear existing data
puts "Cleaning database..."
Role.destroy_all
User.destroy_all

# Create roles
puts "Creating roles..."
admin_role = Role.create!(name: 'admin')
customer_role = Role.create!(name: 'customer')

# Create admin
puts "Creating admin..."
admin = User.create!(
  email: 'admin@example.com',
  password: 'password123',
  name: 'Admin User',
  phone: '1234567890',
  address: '123 Admin Street'
)
admin.add_role(:admin)

# Create customers
puts "Creating customers..."
10.times do
  customer = User.create!(
    email: Faker::Internet.unique.email,
    password: 'password123',
    name: Faker::Name.name,
    phone: Faker::PhoneNumber.phone_number,
    address: Faker::Address.full_address
  )
  customer.add_role(:customer)
end

# Create sample products
def create_sample_products
  products_data = [
    { name: 'Laptop', price: 999.99, stock: 50, description: 'High-performance laptop' },
    { name: 'Smartphone', price: 599.99, stock: 100, description: 'Latest smartphone model' },
    { name: 'Headphones', price: 199.99, stock: 75, description: 'Noise-cancelling headphones' },
    { name: 'Tablet', price: 399.99, stock: 30, description: 'Lightweight tablet' },
    { name: 'Smartwatch', price: 299.99, stock: 45, description: 'Fitness tracking smartwatch' }
  ]

  products_data.each do |product_data|
    Product.create!(product_data)
  end

  puts "Created #{Product.count} products"
end

# Run seeds
create_sample_products

puts "Seed completed!"