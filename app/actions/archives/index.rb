# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Archives
      # Ported from `ArchivesController#index` (public -- `authenticate_user!`
      # was skipped for it). Nothing to do here: {RepecwpHanami::Views::Archives::Index}
      # fetches its own data (layer-mapping.md §7).
      class Index < RepecwpHanami::Action
      end
    end
  end
end
