FactoryBot.define do
  factory :user do
    sequence(:name) { |n| "test_user_#{n}" }
    password { "mypassword" }
  end
end
