# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Papers
      # Ported from papers#edit, via the same `set_paper` before_action as
      # #show - see Archives::Show's comment on `id:`, and Papers::New's
      # comment re: series_options/all_series.
      class Edit < RepecwpHanami::View
        expose :paper do |id:|
          RepecwpHanami::Repos::PaperRepo.new.get(id.to_i)
        end

        expose :all_series, private: true do
          RepecwpHanami::Repos::SeriesRepo.new.all
        end

        expose :series_options do |all_series|
          all_series.to_a.map { |s| [s.sectionurlid, s.id] }
        end
      end
    end
  end
end
