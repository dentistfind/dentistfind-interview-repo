FactoryBot.define do
  factory :patient do
    sequence(:first_name) { |n| "John#{n}" }
    sequence(:last_name) { |n| "Doe#{n}" }
    sequence(:email) { |n| "john#{n}@example.com" }
    phone { "555-0000" }
    date_of_birth { Date.new(1990, 1, 1) }
  end
end
