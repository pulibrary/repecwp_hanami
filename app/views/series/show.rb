# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Series
      # Ported from `series/show.html.erb` + `SeriesController#show`
      # (public -- the Rails controller skips `authenticate_user!` for it).
      class Show < RepecwpHanami::View
        include Deps["repos.series_repo"]

        # Exposes the series matching the `id:` input the route provides.
        #
        # @return [RepecwpHanami::Structs::Series] combined with its `papers`
        expose(:series) { |id:| series_repo.get_with_papers(id.to_i) }
      end
    end
  end
end
