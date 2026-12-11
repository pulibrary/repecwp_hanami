# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Archives
      # Ported from archives#index in the Rails app's
      # app/controllers/archives_controller.rb (`@archives = Archive.all`).
      class Index < RepecwpHanami::View
        expose :archives do
          RepecwpHanami::Repos::ArchiveRepo.new.all
        end
      end
    end
  end
end
