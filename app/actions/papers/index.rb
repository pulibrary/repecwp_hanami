# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Papers
      # Ported from `PapersController#index`. Unlike archives/series,
      # Rails did *not* skip `authenticate_user!` for papers#index --
      # any signed-in user (not just an admin) can reach it.
      class Index < RepecwpHanami::Action
        before :require_authentication
      end
    end
  end
end
