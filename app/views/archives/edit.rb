# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Archives
      # Ported from `archives/edit.html.erb`. Rails required any
      # signed-in user to reach this action, then admin-gated only the
      # `_form` partial itself -- so the real (non-admin) struct still
      # needs to load here, not just for admins.
      class Edit < RepecwpHanami::View
        include Deps["repos.archive_repo"]

        # Exposes the archive matching the `id:` input the route provides.
        #
        # @return [RepecwpHanami::Structs::Archive]
        expose(:archive) { |id:| archive_repo.get(id.to_i) }
      end
    end
  end
end
