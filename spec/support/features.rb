# frozen_string_literal: true

require "capybara/rspec"

Capybara.app = Hanami.app

# `:selenium_headless` is one of Capybara's own built-in driver
# registrations (registrations/drivers.rb) -- headless Firefox via
# Selenium, same browser the Dockerfile already bundles for the sibling
# Rails app's `:selenium_headless` system tests. `capybara/rspec` (loaded
# above) already switches to `Capybara.javascript_driver` automatically
# for any example tagged `js: true`.
Capybara.javascript_driver = :selenium_headless
