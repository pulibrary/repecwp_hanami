# frozen_string_literal: true

# Was the generated scaffold placeholder (`root` undefined, so `GET /`
# 404'd). The Rails app's `root 'series#index'` is now ported (see
# config/routes.rb) - root renders the same thing as GET /series.
RSpec.describe "Root", type: :request do
  it "renders the series listing, same as GET /series" do
    get "/"

    expect(last_response.status).to eq(200)
    expect(last_response.body).to include("Series Listings")
  end
end
