# frozen_string_literal: true

# Copied from the Rails app's spec/requests/health_monitor_spec.rb, converted
# to Hanami/RSpec syntax: dropped `require 'rails_helper'` (no equivalent -
# spec_helper.rb is auto-required via .rspec instead), and swapped Rails'
# `response`/`have_http_status` (rspec-rails-only) for `last_response` and a
# plain status check, matching the Rack::Test setup already wired up for
# `type: :request` specs in spec/support/requests.rb.
#
# Marked `pending`: there's no `/health.json` route/action in Hanami yet
# (config/routes.rb is still just the generated placeholder comment).
# Un-pend once a health-check action and route exist.
RSpec.describe "health monitor", type: :request, pending: "a /health.json route/action isn't ported yet" do
  describe "GET /health.json" do
    it "returns 200" do
      get "/health.json"
      expect(last_response.status).to eq(200)
      expect(last_response.body).to include("OK")
    end
  end
end
