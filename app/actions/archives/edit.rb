# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Archives
      # Ported from `ArchivesController#edit`. Rails required any
      # signed-in user to reach this -- the form itself is what
      # {RepecwpHanami::Views::Archives::Edit} admin-gates.
      class Edit < RepecwpHanami::Action
        before :require_authentication
      end
    end
  end
end
