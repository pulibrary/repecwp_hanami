# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Papers
      # Ported from `papers/edit.html.erb`. Same "real struct loads
      # regardless of admin status, only the form itself is gated" shape
      # as {RepecwpHanami::Views::Archives::Edit}.
      class Edit < RepecwpHanami::View
        include Deps["repos.paper_repo", "repos.series_repo"]

        # Exposes the paper matching the `id:` input the route provides.
        #
        # @return [RepecwpHanami::Structs::Paper] combined with its series
        expose(:paper) { |id:| paper_repo.get(id.to_i) }

        # @return [Array<RepecwpHanami::Structs::Series>] options for the
        #   `series_id` select, labeled by `sectionurlid`
        expose(:all_series) { series_repo.all }
      end
    end
  end
end
