# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Archives
      # Ported from archives#show (`@archive = Archive.find(params[:id])`,
      # via the `set_archive` before_action).
      class Show < RepecwpHanami::View
        expose :archive
      end
    end
  end
end
