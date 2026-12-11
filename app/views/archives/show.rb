# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Archives
      # Ported from archives#show (`@archive = Archive.find(params[:id])`,
      # via the `set_archive` before_action). `id:` is pulled straight from
      # the route param - Hanami::Action#view_input merges request params
      # into the view's input alongside the action's own exposures, so the
      # view can depend on a param directly without the action re-exposing
      # it.
      class Show < RepecwpHanami::View
        expose :archive do |id:|
          RepecwpHanami::Repos::ArchiveRepo.new.get(id.to_i)
        end
      end
    end
  end
end
