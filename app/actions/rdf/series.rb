# frozen_string_literal: true

require "erb"

module RepecwpHanami
  module Actions
    module Rdf
      # Ported from the Rails app's `get 'priseri', to: 'series#index', format: true`
      # alias (GET /series.rdf, i.e. series#index responding to
      # `format.rdf { render rdf: @series }`). See Rdf::Archives's comment
      # for why this renders plain ERB rather than going through
      # Hanami::View.
      class Series < RepecwpHanami::Action
        TEMPLATE_PATH = Hanami.app.root.join("app", "templates", "series", "index.rdf.erb").freeze
        private_constant :TEMPLATE_PATH

        def handle(_request, response)
          series_list = RepecwpHanami::Repos::SeriesRepo.new.all
          response.content_type = "text/plain; charset=utf-8"
          response.body = ERB.new(TEMPLATE_PATH.read, trim_mode: "-").result_with_hash(series_list: series_list)
        end
      end
    end
  end
end
