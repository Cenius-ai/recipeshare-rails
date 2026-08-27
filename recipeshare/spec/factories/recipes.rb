FactoryBot.define do
  factory :recipe do
    association :user
    title { Faker::Food.dish }
    description { Faker::Food.description[0..200] }
    instructions { "Step 1. #{Faker::Lorem.sentence}\nStep 2. #{Faker::Lorem.sentence}\nStep 3. #{Faker::Lorem.sentence}" }
    image_url { "https://example.com/#{SecureRandom.hex(8)}.jpg" }
  end
end
