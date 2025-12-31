# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
Category.create([
  { name: "Electronics" },
  { name: "Books" },
  { name: "Clothing" }
])

electronics = Category.find_by(name: "Electronics")
Product.create([
  { name: "Laptop", description: "Powerful laptop", price: 999.99, category: electronics },
  { name: "Phone", description: "Smartphone", price: 699.99, category: electronics }
])