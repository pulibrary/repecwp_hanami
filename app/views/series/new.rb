# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Series
      # Ported from `series/new.html.erb`. See
      # {RepecwpHanami::Views::Archives::New} for why this is a plain
      # stand-in rather than a repo-backed struct. Only the fields
      # `series_params` actually permitted (layer-mapping.md's §16 note
      # on reconciling against existing behavior applies here too --
      # `pri_handle`/`base_url` were never permitted, so the Rails form
      # never had fields for them, and neither does this one).
      class New < RepecwpHanami::View
        BlankSeries = Struct.new(
          :id, :name, :provider_name, :provider_homepage, :provider_institution,
          :maintainer_name, :maintainer_email, :series_type, :handle, :sectionurlid
        )
        private_constant :BlankSeries

        expose(:series) { BlankSeries.new }
      end
    end
  end
end
