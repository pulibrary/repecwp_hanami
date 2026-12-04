# frozen_string_literal: true

Factory.define(:user) do |f|
  f.provider { "entra_id" }
  f.uid { Faker::Alphanumeric.alphanumeric(number: 10) }
  f.role { nil }
  f.timestamps
end
