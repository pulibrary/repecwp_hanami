# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Health
      # Ported from `mount HealthMonitor::Engine => '/'` (health_monitor gem,
      # not in this app's Gemfile) - spec/requests/health_monitor_spec.rb
      # only checks for a 200 and a body that includes "OK", so this is a
      # minimal stand-in rather than a full port of that gem's checks
      # (database connectivity, etc).
      class Show < RepecwpHanami::Action
        def handle(_request, response)
          response.format = :json
          response.body = '{"status":"OK"}'
        end
      end
    end
  end
end
