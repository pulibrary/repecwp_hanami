# frozen_string_literal: true

require "capybara/rspec"
require "selenium-webdriver"

# Mirrors the Rails app's `rails_helper.rb` (`config.include Capybara::DSL`,
# `Capybara.javascript_driver = :selenium`): wires Capybara up to drive
# Hanami's own Rack app so spec/system/**/*_spec.rb has somewhere to point
# `visit` at once there are routes/actions/views for it to hit.
Capybara.app = Hanami.app

# The Rails app's `Capybara.javascript_driver = :selenium` relied on
# Capybara's built-in `:selenium` registration, which defaults to Chrome -
# not available in this environment (only Firefox is installed). Registering
# a headless Firefox driver explicitly gets the same "real JS" behavior
# `js: true` specs need. Selenium Manager (bundled with the
# selenium-webdriver gem since 4.6) downloads a matching geckodriver on
# first use - no separate binary install required.
Capybara.register_driver :selenium_firefox_headless do |app|
  options = Selenium::WebDriver::Firefox::Options.new
  options.add_argument("--headless")
  Capybara::Selenium::Driver.new(app, browser: :firefox, options: options)
end

Capybara.javascript_driver = :selenium_firefox_headless
