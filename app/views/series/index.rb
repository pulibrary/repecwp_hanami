# frozen_string_literal: true

module RepecwpHanami
  module Views
    # View presenters for the Series resource, paired with
    # `app/templates/series/**`. Ported from `SeriesController` +
    # `app/views/series/**/*.html.erb` in the source Rails app.
    module Series
      # Ported from `series/index.html.erb` + `SeriesController#index`
      # (public -- the Rails controller skips `authenticate_user!` for it).
      class Index < RepecwpHanami::View
        include Deps["repos.series_repo"]

        # @return [Array<RepecwpHanami::Structs::Series>] every series,
        #   each combined with its `papers` (for the per-row paper count)
        expose(:series) { series_repo.all_with_papers }
      end
    end
  end
end
