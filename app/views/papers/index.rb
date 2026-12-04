# frozen_string_literal: true

module RepecwpHanami
  module Views
    # View presenters for the Papers resource, paired with
    # `app/templates/papers/**`. Ported from `PapersController` +
    # `app/views/papers/**/*.html.erb` in the source Rails app.
    module Papers
      # Ported from `papers/index.html.erb` + `PapersController#index`.
      # Rails required any signed-in user (not just admins) to reach this
      # action -- that auth check belongs on the future `Actions::Papers::Index`
      # (layer-mapping.md §3/§4), not here; this view only renders.
      class Index < RepecwpHanami::View
        include Deps["repos.paper_repo"]

        # @return [Array<RepecwpHanami::Structs::Paper>] every paper,
        #   each combined with its series
        expose(:papers) { paper_repo.all }
      end
    end
  end
end
