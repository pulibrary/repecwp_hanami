# frozen_string_literal: true

source "https://rubygems.org"

gem "hanami", "~> 3.0.0"
gem "hanami-assets", "~> 3.0.0"
gem "hanami-action", "~> 3.0.0"
gem "hanami-db", "~> 3.0.0"
gem "hanami-mailer", "~> 3.0.0"
gem "hanami-router", "~> 3.0.0"
gem "hanami-view", "~> 3.0.0"

gem "dry-types", "~> 1.7"
gem "dry-operation", ">= 1.0.1"
gem "dry-validation", "~> 1.11"
gem "i18n", "~> 1.14"
gem "pg"
gem "puma", ">= 7.1"
gem "rake"
gem "sqlite3"

gem "csv"
gem "faraday"
gem "jbuilder"

gem "warden"
gem "omniauth", "~> 2.3"
gem "omniauth-entra-id", "~> 3.1"
gem "rack-protection"

group :development do
  gem "hanami-webconsole", "~> 3.0.0"
  gem "yard"
end

group :development, :test do
  gem "dotenv"
  # Syntax highlighting SQL logs
  gem "rouge"
end

group :cli, :development do
  gem "hanami-reloader", "~> 3.0.0"
end

group :cli, :development, :test do
  gem "hanami-rspec", "~> 3.0.0"
end

group :test do
  # Database
  gem "database_cleaner-sequel"

  # Web integration
  gem "capybara"
  gem "rack-test"
  gem "selenium-webdriver"

  # Test data factories (ported from Rails' spec/factories/users.rb)
  gem "factory_bot"

  # ROM-side factories (spec/factories/{archives,papers,series}.rb) - a
  # separate gem from factory_bot above since FactoryBot has no built-in
  # notion of a ROM/Sequel repo.
  gem "rom-factory"

  # WCAG accessibility auditing (spec/system/accessibility_spec.rb)
  gem "axe-core-api"
  gem "axe-core-rspec"
end
