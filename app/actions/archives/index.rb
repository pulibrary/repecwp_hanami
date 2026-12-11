# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Archives
      # Ported from archives#index (`@archives = Archive.all`, public -
      # `skip_before_action :authenticate_user!, only: [:show, :index]`).
      class Index < RepecwpHanami::Action
        def handle(_request, response)
          response[:archives] = RepecwpHanami::Repos::ArchiveRepo.new.all
        end
      end
    end
  end
end
