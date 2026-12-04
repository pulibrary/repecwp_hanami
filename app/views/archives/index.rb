# frozen_string_literal: true

module RepecwpHanami
  module Views
    # View presenters for the Archives resource, paired with
    # `app/templates/archives/**`. Ported from `ArchivesController` +
    # `app/views/archives/**/*.html.erb` in the source Rails app.
    module Archives
      # Ported from `archives/index.html.erb` + `ArchivesController#index`
      # (public -- the Rails controller skips `authenticate_user!` for it).
      class Index < RepecwpHanami::View
        include Deps["repos.archive_repo"]

        # @return [Array<RepecwpHanami::Structs::Archive>] every archive
        expose(:archives) { archive_repo.all }
      end
    end
  end
end
