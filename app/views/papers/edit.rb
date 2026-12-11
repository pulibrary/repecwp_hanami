# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Papers
      # Ported from papers#edit, via the same `set_paper` before_action as
      # #show; see Papers::New's comment re: series_options.
      class Edit < RepecwpHanami::View
        expose :paper

        expose :series_options do |all_series:|
          all_series.to_a.map { |s| [s.sectionurlid, s.id] }
        end
      end
    end
  end
end
