# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Archives
      # Ported from `archives/show.html.erb` + `ArchivesController#show`
      # (public -- the Rails controller skips `authenticate_user!` for it).
      class Show < RepecwpHanami::View
        include Deps["repos.archive_repo"]

        # Exposes the archive matching the `id:` input the route provides.
        #
        # @return [RepecwpHanami::Structs::Archive]
        expose(:archive) { |id:| archive_repo.get(id.to_i) }
      end
    end
  end
end
