# frozen_string_literal: true

require "json"

module RepecwpHanami
  module Actions
    module Health
      # Performs two checks: `database` and `file_absence`.
      #
      # The database check is just `connection.execute('SELECT 1')` against
      # every connection pool. The file_absence check fails if a given file
      # exists - meant as a manual "pull this instance out of the load
      # balancer" switch. The file itself is never checked in - ops/deploy
      # tooling creates it on demand, so this just needs to look for it at
      # the same path, not create it.
      #
      # Response shape: a `results` array of per-check
      # `{name:, message:, status:}` hashes, an overall `status`, and a
      # `timestamp` - with a 503 instead of 200 if any check fails.
      class Show < RepecwpHanami::Action
        REMOVE_FROM_NGINX_PATH = Hanami.app.root.join("public", "remove-from-nginx").freeze
        private_constant :REMOVE_FROM_NGINX_PATH

        def handle(_request, response)
          results = [check_database, check_file_absence]
          healthy = results.all? { |result| result[:status] == "OK" }

          response.status = healthy ? 200 : 503
          response.format = :json
          response.body = {
            results: results,
            status: healthy ? "OK" : "ERROR",
            timestamp: Time.now.iso8601
          }.to_json
        end

        private

        # @return [Hash] `{name:, message:, status:}`, "OK" or "ERROR"
        def check_database
          Hanami.app["db.gateway"].connection.execute("SELECT 1")
          {name: "Database", message: "", status: "OK"}
        rescue StandardError => e
          {name: "Database", message: e.message, status: "ERROR"}
        end

        # @return [Hash] `{name:, message:, status:}`, "OK" or "ERROR"
        def check_file_absence
          if REMOVE_FROM_NGINX_PATH.exist?
            {name: "FileAbsence", message: "Unwanted file #{REMOVE_FROM_NGINX_PATH} exists!", status: "ERROR"}
          else
            {name: "FileAbsence", message: "", status: "OK"}
          end
        end
      end
    end
  end
end
