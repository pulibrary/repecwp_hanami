# frozen_string_literal: true

# Copied from the Rails app's spec/requests/archives_spec.rb, converted to
# Hanami/RSpec syntax: dropped `require 'rails_helper'`; the Rails route
# helper `archives_path` became the literal path (matching the convention
# already used in spec/requests/root_spec.rb, since Hanami has no generated
# route helpers of that name here); `response`/`have_http_status`
# (rspec-rails-only) became `last_response`/a plain status check.
#
# Marked `pending`: there's no archives route/action in Hanami yet. This was
# always just the Rails scaffold-generated placeholder spec, never "real"
# coverage - see spec/system/archives_spec.rb for the actual archives
# behavior (also pending). Un-pend once an archives index action/route
# exists.
RSpec.describe "Archives", type: :request, pending: "an archives action/route isn't ported yet" do
  describe "GET /archives" do
    it "works! (now write some real specs)" do
      get "/archives"
      expect(last_response.status).to eq(200)
    end
  end
end
