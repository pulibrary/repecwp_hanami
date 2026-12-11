# frozen_string_literal: true

# Ported from the Rails app's spec/factories/users.rb. FactoryBot has no
# built-in notion of a ROM/Sequel repo (it expects an ActiveRecord-style
# `.new(attrs).save!`), so `initialize_with`/`to_create` redirect
# persistence through RepecwpHanami::Repos::UserRepo instead - this is
# FactoryBot's documented pattern for persisting through something other
# than `YourModel.new`/`#save!`.
FactoryBot.define do
  factory :user, class: "RepecwpHanami::Structs::User" do
    sequence(:uid) { |n| "username#{n}" }
    provider { "entra_id" }

    initialize_with { RepecwpHanami::Repos::UserRepo.new.create(attributes) }
    to_create { |instance| instance }

    factory :princeton_admin do
      role { "admin" }
      uid { "admin" }
    end

    factory :valid_princeton_patron do
      role { "reader" }
      uid { "reader" }
    end

    factory :unauthorized_princeton_patron do
      role { "foo" }
      uid { "foo" }
    end
  end
end
