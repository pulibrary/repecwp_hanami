# frozen_string_literal: true

# Same ROM::Factory system as archives/papers/series - no FactoryBot
# needed here, since `config.rom` (spec/support/factories.rb) already
# knows how to persist straight through the `users` relation.
Factory.define(:user) do |f|
  f.sequence(:uid) { |n| "username#{n}" }
  f.provider { "entra_id" }
  f.timestamps
end

Factory.define(princeton_admin: :user) do |f|
  f.role { "admin" }
  f.uid { "admin" }
end

Factory.define(valid_princeton_patron: :user) do |f|
  f.role { "reader" }
  f.uid { "reader" }
end

Factory.define(unauthorized_princeton_patron: :user) do |f|
  f.role { "foo" }
  f.uid { "foo" }
end
