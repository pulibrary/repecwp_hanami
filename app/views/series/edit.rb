# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Series
      # Ported from series#edit (relies on the same `set_series`
      # before_action as #show) - see Archives::Show's comment on `id:`.
      class Edit < RepecwpHanami::View
        expose :series do |id:|
          RepecwpHanami::Repos::SeriesRepo.new.get(id.to_i)
        end
      end
    end
  end
end
