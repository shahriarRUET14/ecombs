# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

# Clear existing data
puts "Cleaning database..."
Product.destroy_all
# We need to clear the users first before the roles due to foreign key constraints
User.destroy_all
Role.destroy_all

# Create roles
puts "Creating roles..."
# Make sure roles are created correctly first
admin_role = Role.find_or_create_by!(name: 'admin')
customer_role = Role.find_or_create_by!(name: 'customer')

# Verify roles were created
puts "Roles created: #{Role.count} roles"

# Create admin
puts "Creating admin..."
admin = User.create!(
  email: 'admin@example.com',
  password: 'password123',
  name: 'Admin User',
  phone: '1234567890',
  address: '123 Admin Street'
)

# Remove any existing roles and assign only admin role
admin.roles = [admin_role]
puts "Admin user has admin role: #{admin.has_role?(:admin)}"
puts "Admin user has customer role: #{admin.has_role?(:customer)} (should be false)"

# Create customers
puts "Creating customers..."
10.times do |i|
  customer = User.create!(
    email: Faker::Internet.unique.email,
    password: 'password123',
    name: Faker::Name.name,
    phone: Faker::PhoneNumber.phone_number,
    address: Faker::Address.full_address
  )
  # Remove any existing roles and assign only customer role
  customer.roles = [customer_role]
  puts "Customer #{i+1} has customer role: #{customer.has_role?(:customer)}"
  puts "Customer #{i+1} has admin role: #{customer.has_role?(:admin)} (should be false)"
end

# Create sample products
puts "Creating sample products..."
products_data = [
  { name: 'Gaming Laptop', price: 1299.99, stock: 50, description: 'High-performance gaming laptop' },
  { name: 'iPhone 15 Pro', price: 999.99, stock: 100, description: 'Latest iPhone model' },
  { name: 'Sony WH-1000XM4', price: 349.99, stock: 75, description: 'Premium noise-cancelling headphones' },
  { name: 'iPad Pro 12.9"', price: 1099.99, stock: 30, description: 'Latest iPad Pro model' },
  { name: 'Apple Watch Series 8', price: 399.99, stock: 45, description: 'Latest Apple Watch model' }
]

products_data.each do |product_data|
  Product.create!(product_data)
end

puts "Created #{Product.count} products"

# Final verification
puts "Final verification:"
puts "Total roles: #{Role.count}"
puts "Users with admin role: #{User.with_role(:admin).count}"
puts "Users with customer role: #{User.with_role(:customer).count}"

puts "Seed completed!"