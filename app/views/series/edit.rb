# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Series
      # Ported from `series/edit.html.erb`. Same "real struct loads
      # regardless of admin status, only the form itself is gated" shape
      # as {RepecwpHanami::Views::Archives::Edit}.
      class Edit < RepecwpHanami::View
        include Deps["repos.series_repo"]

        # Exposes the series matching the `id:` input the route provides.
        #
        # @return [RepecwpHanami::Structs::Series]
        expose(:series) { |id:| series_repo.get(id.to_i) }
      end
    end
  end
end
