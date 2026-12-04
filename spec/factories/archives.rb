# frozen_string_literal: true

Factory.define(:archive) do |f|
  f.name { Faker::Lorem.words(number: 2).join(" ") }
  f.handle { Faker::Lorem.word }
  f.timestamps
end
