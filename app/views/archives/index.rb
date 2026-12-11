# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Archives
      # Ported from archives#index in the Rails app's
      # app/controllers/archives_controller.rb (`@archives = Archive.all`).
      # `archives` is expected to come from the eventual index action's own
      # exposure of the same name (RepecwpHanami::Repos::ArchiveRepo results) -
      # no action exists yet to supply it.
      class Index < RepecwpHanami::View
        expose :archives
      end
    end
  end
end
