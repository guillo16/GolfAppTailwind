# spec/factories/slots.rb
FactoryBot.define do
  factory :slot do
    association :course
    date       { Date.tomorrow }
    start_time { "09:00" }
    price      { 25.00 }
    capacity   { 4 }
  end
end
