# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Papers
      # Ported from `PapersController#show` (the one Papers action
      # that's public -- Rails only skipped `authenticate_user!` for
      # `:show`, unlike archives/series which also skip it for `:index`).
      class Show < RepecwpHanami::Action
      end
    end
  end
end
