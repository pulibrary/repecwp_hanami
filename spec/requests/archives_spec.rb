# frozen_string_literal: true

# This was always just a scaffold-generated placeholder spec, never "real"
# coverage - see spec/system/archives_spec.rb for the actual archives
# behavior.
RSpec.describe "Archives", type: :request do
  describe "GET /archives" do
    it "works! (now write some real specs)" do
      get "/archives"
      expect(last_response.status).to eq(200)
    end
  end
end
