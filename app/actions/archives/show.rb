# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Archives
      # Ported from `ArchivesController#show` (public). Nothing to do
      # here: {RepecwpHanami::Views::Archives::Show} fetches its own data
      # from the `id:` route param (layer-mapping.md §7).
      class Show < RepecwpHanami::Action
      end
    end
  end
end
