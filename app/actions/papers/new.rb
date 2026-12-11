# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Papers
      # Ported from papers#new (`@paper = Paper.new`). Requires login; the
      # view always renders a blank form (see
      # RepecwpHanami::Views::Papers::New's comment) but still needs
      # `all_series` to build the Series `<select>`.
      class New < RepecwpHanami::Action
        before :require_login!

        def handle(_request, response)
          response[:all_series] = RepecwpHanami::Repos::SeriesRepo.new.all
        end
      end
    end
  end
end
