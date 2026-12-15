# frozen_string_literal: true

# Was the generated scaffold placeholder (`root` undefined, so `GET /`
# 404'd). Root is now routed (see config/routes.rb) to render the same
# thing as GET /series.
RSpec.describe "Root", type: :request do
  it "renders the series listing, same as GET /series" do
    get "/"

    expect(last_response.status).to eq(200)
    expect(last_response.body).to include("Series Listings")
  end
end
