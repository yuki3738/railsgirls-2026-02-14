FactoryBot.define do
  factory :comment do
    user_name { "MyString" }
    body { "MyText" }
    association :idea
  end
end
