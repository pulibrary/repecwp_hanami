# frozen_string_literal: true

require "json"

module RepecwpHanami
  module Actions
    module Health
      # Ported from `mount HealthMonitor::Engine => '/'` (health_monitor gem,
      # not in this app's Gemfile). That gem registers a `database` check by
      # default (`HealthMonitor::Configuration#initialize` always calls
      # `database`, even though the Rails app's own
      # config/initializers/health_monitor.rb only explicitly configures
      # `file_absence` on top of it) - the database check itself is just
      # `connection.execute('SELECT 1')` against every connection pool
      # (lib/health_monitor/providers/database.rb). `file_absence`
      # (lib/health_monitor/providers/file_absence.rb) fails the check if a
      # given file exists - meant as a manual "pull this instance out of the
      # load balancer" switch, same `public/remove-from-nginx` filename the
      # Rails initializer configured (the file itself was never checked in -
      # ops/deploy tooling creates it on demand - so this just needs to look
      # for it at the same path, not create it).
      #
      # Response shape mirrors the gem's own JSON output
      # (`HealthMonitor.check`/`HealthController#check`): a `results` array
      # of per-check `{name:, message:, status:}` hashes, an overall
      # `status`, and a `timestamp` - with a 503 instead of 200 if any check
      # fails, same as the gem's `service_unavailable` on an "ERROR" result.
      class Show < RepecwpHanami::Action
        # Ported from the Rails initializer's `file_config.filename =
        # "public/remove-from-nginx"`.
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
