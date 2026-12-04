# frozen_string_literal: true

require "faraday"

module RepecwpHanami
  module Operations
    # Ports `Paper#check_url` from the Rails `Paper` model
    # (app/models/paper.rb in the source Rails app), which called
    # `Faraday.get(self.url)` when the paper had a url, and did nothing
    # (returned `nil`) otherwise.
    #
    # Unlike the original, a failed request surfaces as a
    # `Dry::Monads::Result::Failure` instead of letting the underlying
    # `Faraday::Error` propagate.
    class CheckPaperUrl < RepecwpHanami::Operation
      # @param paper [RepecwpHanami::Structs::Paper] the paper to check
      # @return [Dry::Monads::Result::Success(Faraday::Response)] the GET
      #   response, when the paper has a url
      # @return [Dry::Monads::Result::Success(nil)] when the paper has no url
      # @return [Dry::Monads::Result::Failure(String)] if the request raises
      def call(paper)
        paper.url.nil? ? nil : step(check(paper.url))
      end

      private

      # @param url [String]
      # @return [Dry::Monads::Result::Success(Faraday::Response)]
      # @return [Dry::Monads::Result::Failure(String)] if the GET raises a Faraday::Error
      def check(url)
        Success(Faraday.get(url))
      rescue Faraday::Error => e
        Failure(e.message)
      end
    end
  end
end
