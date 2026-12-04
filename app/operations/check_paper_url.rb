# frozen_string_literal: true

require "faraday"

module RepecwpHanami
  module Operations
    # Ported from Paper#check_url (app/models/paper.rb in the Rails app): pings
    # a paper's url and returns the HTTP response.
    class CheckPaperUrl < RepecwpHanami::Operation
      def call(paper)
        paper.url.nil? ? nil : step(check(paper.url))
      end

      private

      def check(url)
        Success(Faraday.get(url))
      rescue Faraday::Error => e
        Failure(e.message)
      end
    end
  end
end
