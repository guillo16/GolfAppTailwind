# spec/factories/bookings.rb
FactoryBot.define do
  factory :booking do
    association :slot
    association :user
    status { :confirmed }

    trait :cancelled do
      status { :cancelled }
    end
  end
end
