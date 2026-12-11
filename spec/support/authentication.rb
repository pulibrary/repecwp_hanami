# frozen_string_literal: true

require "cgi"

# Ported from the Rails app's spec/support/authentication.rb. Rails'
# `sign_in` stubbed `ApplicationController#session` directly
# (`allow_any_instance_of(...)`); that's not available here since every
# driver (rack_test and Selenium alike) sends a real request through the
# actual Rack session middleware instead of instantiating a controller.
# Visiting the test-only /__test__/sign_in backdoor
# (app/actions/test_sign_in/create.rb) achieves the same thing: it's a real
# request, so Rack::Session::Cookie signs and sets the session cookie in the
# browser/cookie jar, exactly as a real sign-in would, and every later
# `visit` in the example reuses it - works the same way whether that's
# Capybara's in-process rack_test driver or an actual Selenium browser.
def sign_in(user)
  visit "/__test__/sign_in?provider=#{CGI.escape(user.provider)}&uid=#{CGI.escape(user.uid)}"
end
