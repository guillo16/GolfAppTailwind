FactoryBot.define do
  factory :course do
    title { "Golf Fundamentals" }
    description { "Introduction to golf" }

    user
  end
end
