# frozen_string_literal: true

Factory.define(:series) do |f|
  f.name { Faker::Lorem.words(number: 3).join(" ") }
  f.base_url { "https://example.org/wp/" }
  f.timestamps
end
