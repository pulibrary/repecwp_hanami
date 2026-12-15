# frozen_string_literal: true

# This was always just a scaffold-generated placeholder spec, never "real"
# coverage - see spec/system/series_spec.rb for the actual series behavior.
RSpec.describe "Series", type: :request do
  describe "GET /series" do
    it "works! (now write some real specs)" do
      get "/series"
      expect(last_response.status).to eq(200)
    end
  end
end
