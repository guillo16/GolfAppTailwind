FactoryBot.define do
  factory :course do
    title { "Golf Fundamentals" }
    description { "Introduction to golf" }

    user

    trait :with_photo do
      after(:build) do |course|
        course.photo.attach(
          io: Rails.root.join("spec/fixtures/files/photo.jpg").open,
          filename: "photo.jpg",
          content_type: "image/jpeg"
        )
      end
    end
  end
end
