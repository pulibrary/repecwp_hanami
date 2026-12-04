# frozen_string_literal: true

Factory.define(:paper) do |f|
  f.title { Faker::Lorem.sentence }
  f.papernumber { Faker::Number.number(digits: 4).to_s }
  f.timestamps
end
