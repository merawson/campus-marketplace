Favorite.destroy_all
Item.destroy_all
Category.destroy_all
User.destroy_all

User.create!(
  name: "Admin",
  email: "admin@example.com",
  password: "password",
  password_confirmation: "password",
  admin: true
)

student1 = User.create!(
  name: "Alice",
  email: "alice@example.com",
  password: "password",
  password_confirmation: "password"
)

student2 = User.create!(
  name: "Bob",
  email: "bob@example.com",
  password: "password",
  password_confirmation: "password"
)

books = Category.create!(name: "Textbooks")
electronics = Category.create!(name: "Electronics")
furniture = Category.create!(name: "Furniture")

Item.create!(
  title: "CSEN 164 Textbook",
  description: "Excellent condition",
  price: 40,
  condition: "Used",
  user: student1,
  category: books
)

Item.create!(
  title: "MacBook Charger",
  description: "Works perfectly",
  price: 25,
  condition: "Good",
  user: student2,
  category: electronics
)

Item.create!(
  title: "Desk Lamp",
  description: "LED lamp",
  price: 15,
  condition: "Like New",
  user: student1,
  category: furniture
)
