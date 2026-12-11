# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Papers
      # Ported from papers#show, via the `set_paper` before_action. `paper`
      # is expected to already have its `series` combined (PaperRepo#get
      # does this) - app/views/helpers.rb's series_link/format_handle rely
      # on it.
      class Show < RepecwpHanami::View
        expose :paper
      end
    end
  end
end
