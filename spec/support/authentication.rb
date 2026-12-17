# frozen_string_literal: true

require "cgi"

# Every driver (rack_test and Selenium alike) sends a real request through
# the actual Rack session middleware rather than instantiating an action
# directly, so this can't just stub session state in place. Visiting the
# test-only /__test__/sign_in backdoor
# (spec/support/actions/test_sign_in_create.rb) achieves the same thing: it's a real
# request, so Rack::Session::Cookie signs and sets the session cookie in the
# browser/cookie jar, exactly as a real sign-in would, and every later
# `visit` in the example reuses it - works the same way whether that's
# Capybara's in-process rack_test driver or an actual Selenium browser.
def sign_in(user)
  visit "/__test__/sign_in?provider=#{CGI.escape(user.provider)}&uid=#{CGI.escape(user.uid)}"
end
