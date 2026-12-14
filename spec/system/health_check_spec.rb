# frozen_string_literal: true

# Full behavioral coverage (DB-failure/file-absence-failure stubs, response
# shape) already lives in spec/requests/health_monitor_spec.rb; this confirms
# the endpoint is genuinely reachable through a real browser visit, with no
# in-app link pointing at it (same reasoning as json_formats_spec.rb and
# papers_spec.rb's "paper.rdf" example).
RSpec.describe "health check", type: :feature do
  it "is reachable by a guest at /health.json, with no sign in required" do
    visit "/health.json"

    expect(page).to have_content('"status":"OK"')
  end
end
