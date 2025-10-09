FactoryBot.define do
  factory :customer do
    first_name { "Juan" }
    last_name { "Dela Cruz" }
    birthdate { "1994-03-10" }
    phone_number { "09151234567" }
  end
end
