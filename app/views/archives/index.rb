# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Archives
      class Index < RepecwpHanami::View
        expose :archives do
          RepecwpHanami::Repos::ArchiveRepo.new.all
        end
      end
    end
  end
end
