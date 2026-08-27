FactoryBot.define do
  factory :comment do
    association :user
    association :recipe
    body { Faker::Lorem.paragraph(sentence_count: 2) }
  end
end
