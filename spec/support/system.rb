# frozen_string_literal: true

require "capybara/rspec"
require "selenium-webdriver"

# Wires Capybara up to drive Hanami's own Rack app so
# spec/system/**/*_spec.rb has somewhere to point `visit` at.
Capybara.app = Hanami.app

# Capybara's built-in `:selenium` registration defaults to Chrome - not
# available in this environment (only Firefox is installed). Registering a
# headless Firefox driver explicitly gets the same "real JS" behavior
# `js: true` specs need. Selenium Manager (bundled with the
# selenium-webdriver gem since 4.6) downloads a matching geckodriver on
# first use - no separate binary install required.
Capybara.register_driver :selenium_firefox_headless do |app|
  options = Selenium::WebDriver::Firefox::Options.new
  options.add_argument("--headless")
  Capybara::Selenium::Driver.new(app, browser: :firefox, options: options)
end

Capybara.javascript_driver = :selenium_firefox_headless
