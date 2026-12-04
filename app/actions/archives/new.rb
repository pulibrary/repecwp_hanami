# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Archives
      # Ported from `ArchivesController#new`. Rails required any
      # signed-in user to reach this (not just an admin) -- the form
      # itself is what {RepecwpHanami::Views::Archives::New} admin-gates.
      class New < RepecwpHanami::Action
        before :require_authentication
      end
    end
  end
end
