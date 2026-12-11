# frozen_string_literal: true

require "capybara/rspec"

# Mirrors the Rails app's `rails_helper.rb` (`config.include Capybara::DSL`,
# `Capybara.javascript_driver = :selenium`): wires Capybara up to drive
# Hanami's own Rack app so spec/system/**/*_spec.rb has somewhere to point
# `visit` at once there are routes/actions/views for it to hit.
#
# No JS driver is configured yet (no selenium-webdriver in the Gemfile) -
# every spec/system example is marked `pending` for now (see spec/system/)
# rather than actually exercised with `js: true`.
Capybara.app = Hanami.app
