require "faker"

puts "Cleaning database..."

Review.destroy_all
Restaurant.destroy_all

puts "Creating restaurants..."

categories = ["chinese", "italian", "japanese", "french", "belgian"]

10.times do
  restaurant = Restaurant.create!(
    name: Faker::Restaurant.name,
    address: Faker::Address.full_address,
    phone_number: Faker::PhoneNumber.phone_number,
    category: categories.sample
  )

  puts "Created #{restaurant.name}"

  rand(2..5).times do
    Review.create!(
      content: Faker::Restaurant.review,
      rating: rand(1..5),
      restaurant: restaurant
    )
  end
end

puts "Finished!"
