# frozen_string_literal: true

require "faraday"

module RepecwpHanami
  module Structs
    # A RePEc working paper.
    #
    # Instances must come from {RepecwpHanami::Repos::PaperRepo}, whose queries
    # combine the paper's {RepecwpHanami::Structs::Series}; `#format_file_url` relies on that.
    #
    # Ported from the Rails `Paper < ActiveRecord::Base` model.
    class Paper < RepecwpHanami::DB::Struct
      # The full URL of this paper's file on its series' host.
      #
      # @return [String, nil] `nil` when the paper has no series
      def format_file_url
        return if series.nil?

        "#{series.base_url}#{papernumber}"
      end

      # Issues a GET request to this paper's `url`, if any, mirroring the
      # original Rails model's health-check-style method.
      #
      # @return [Faraday::Response, nil] `nil` when the paper has no `url`
      def check_url
        Faraday.get(url) unless url.nil?
      end
    end
  end
end
