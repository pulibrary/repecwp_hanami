# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Papers
      # Ported from papers#index (`@papers = Paper.all`).
      class Index < RepecwpHanami::View
        expose :papers do
          RepecwpHanami::Repos::PaperRepo.new.all
        end
      end
    end
  end
end
