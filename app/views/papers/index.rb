# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Papers
      class Index < RepecwpHanami::View
        expose :papers do
          RepecwpHanami::Repos::PaperRepo.new.all
        end
      end
    end
  end
end
