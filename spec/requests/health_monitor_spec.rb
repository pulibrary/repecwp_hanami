# frozen_string_literal: true

# The examples below cover the real database and file-absence checks
# app/actions/health/show.rb performs (via health-monitor's own
# `database`/`file_absence` providers), going beyond a bare "checks for 200
# and OK" test.
RSpec.describe "health monitor", type: :request do
  describe "GET /health.json" do
    it "returns 200" do
      get "/health.json"
      expect(last_response.status).to eq(200)
      expect(last_response.body).to include("OK")
    end

    it "reports both checks by name, with no error message, when everything's healthy" do
      get "/health.json"

      body = JSON.parse(last_response.body)
      expect(body["status"]).to eq("OK")
      expect(body["results"]).to include(
        {"name" => "Database", "message" => "", "status" => "OK"},
        {"name" => "FileAbsence", "message" => "", "status" => "OK"}
      )
    end

    it "returns 503 and an ERROR status when the database is unreachable" do
      allow(Hanami.app["db.gateway"].connection).to receive(:execute).and_raise(Sequel::DatabaseConnectionError, "connection refused")

      get "/health.json"

      body = JSON.parse(last_response.body)
      expect(last_response.status).to eq(503)
      expect(body["status"]).to eq("ERROR")
      expect(body["results"]).to include("name" => "Database", "message" => "connection refused", "status" => "ERROR")
    end

    it "returns 503 and an ERROR status when ops has dropped the remove-from-nginx flag file" do
      flag_path = Hanami.app.root.join("public", "remove-from-nginx")
      FileUtils.touch(flag_path)

      begin
        get "/health.json"
      ensure
        FileUtils.rm_f(flag_path)
      end

      body = JSON.parse(last_response.body)
      expect(last_response.status).to eq(503)
      expect(body["status"]).to eq("ERROR")
      expect(body["results"]).to include(a_hash_including("name" => "FileAbsence", "status" => "ERROR"))
      expect(body["results"].find { |r| r["name"] == "FileAbsence" }["message"]).to include(flag_path.to_s)
    end
  end
end
