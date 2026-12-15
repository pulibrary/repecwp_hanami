# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Series
      # See Archives::Show's comment on `id:`.
      class Edit < RepecwpHanami::View
        expose :series do |id:|
          RepecwpHanami::Repos::SeriesRepo.new.get(id.to_i)
        end
      end
    end
  end
end
