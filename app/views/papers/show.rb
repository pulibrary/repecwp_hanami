# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Papers
      # Ported from `papers/show.html.erb` + `PapersController#show`
      # (public -- the Rails controller skips `authenticate_user!` for
      # only this one action, unlike index/new/edit).
      class Show < RepecwpHanami::View
        include Deps["repos.paper_repo"]

        # Exposes the paper matching the `id:` input the route provides.
        #
        # @return [RepecwpHanami::Structs::Paper] combined with its series
        expose(:paper) { |id:| paper_repo.get(id.to_i) }
      end
    end
  end
end
