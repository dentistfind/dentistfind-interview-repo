# Clear existing data
Patient.destroy_all

# Create sample patients
10.times do |i|
  Patient.create!(
    first_name: "John#{i}",
    last_name:  "Doe#{i}",
    email:      "john#{i}@example.com",
    phone:      "555-000#{i}",
    date_of_birth: Date.new(1980 + i, 1, 1)
  )
end

puts "Seeded #{Patient.count} patients."
