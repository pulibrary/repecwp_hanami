# frozen_string_literal: true

require "erb"

module RepecwpHanami
  module Actions
    module Rdf
      # Ported from the Rails app's `get 'priarch', to: 'archives#index', format: true`
      # alias (GET /archives.rdf, i.e. archives#index responding to
      # `format.rdf { render rdf: @archives }`). Renders
      # app/templates/archives/index.rdf.erb directly with plain ERB rather
      # than through Hanami::View, since the expected response has no HTML
      # layout around it - see spec/requests/rdf_files_menu_spec.rb.
      class Archives < RepecwpHanami::Action
        TEMPLATE_PATH = Hanami.app.root.join("app", "templates", "archives", "index.rdf.erb").freeze
        private_constant :TEMPLATE_PATH

        def handle(_request, response)
          archives = RepecwpHanami::Repos::ArchiveRepo.new.all
          response.content_type = "text/plain; charset=utf-8"
          response.body = ERB.new(TEMPLATE_PATH.read, trim_mode: "-").result_with_hash(archives: archives)
        end
      end
    end
  end
end
