# frozen_string_literal: true

# Copied from the Rails app's spec/requests/series_spec.rb, converted to
# Hanami/RSpec syntax: dropped `require 'rails_helper'`; the Rails route
# helper `series_index_path` became the literal path (matching the
# convention already used in spec/requests/root_spec.rb, since Hanami has no
# generated route helpers of that name here); `response`/`have_http_status`
# (rspec-rails-only) became `last_response`/a plain status check.
#
# Marked `pending`: there's no series route/action in Hanami yet. This was
# always just the Rails scaffold-generated placeholder spec, never "real"
# coverage - see spec/system/series_spec.rb for the actual series behavior
# (also pending). Un-pend once a series index action/route exists.
RSpec.describe "Series", type: :request, pending: "a series action/route isn't ported yet" do
  describe "GET /series" do
    it "works! (now write some real specs)" do
      get "/series"
      expect(last_response.status).to eq(200)
    end
  end
end
