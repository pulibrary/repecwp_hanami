# frozen_string_literal: true

# Copied from the Rails app's spec/requests/health_monitor_spec.rb, converted
# to Hanami/RSpec syntax: dropped `require 'rails_helper'` (no equivalent -
# spec_helper.rb is auto-required via .rspec instead), and swapped Rails'
# `response`/`have_http_status` (rspec-rails-only) for `last_response` and a
# plain status check, matching the Rack::Test setup already wired up for
# `type: :request` specs in spec/support/requests.rb.
#
RSpec.describe "health monitor", type: :request do
  describe "GET /health.json" do
    it "returns 200" do
      get "/health.json"
      expect(last_response.status).to eq(200)
      expect(last_response.body).to include("OK")
    end
  end
end
