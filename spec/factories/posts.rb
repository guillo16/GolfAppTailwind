FactoryBot.define do
  factory :post do
    title { "MyString" }
    subtitle { "MyString" }
    slug { "MyString" }
    excerpt { "MyText" }
    status { 1 }
    published_at { "2026-06-22 09:38:27" }
    user { nil }
  end
end
