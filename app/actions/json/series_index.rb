# frozen_string_literal: true

require "json"

module RepecwpHanami
  module Actions
    module JSON
      # Ported from `series#index` responding to `format.json {}`
      # (app/views/series/index.json.jbuilder in Rails), reached at both
      # `GET /series.json` and the legacy `GET /priseri.json` alias (see
      # Rdf::Series's comment on the matching `.rdf` alias).
      #
      # The Rails jbuilder template extracts `:title, :sectionid,
      # :sectionpath` - none of which are real `Series` columns (`name`,
      # `handle`, `sectionurlid` are the real equivalents, confirmed by
      # app/templates/series/show.html.erb's own field labels: `handle` is
      # labelled "Section ID" there, `sectionurlid` "Section Path"). Calling
      # that jbuilder template in Rails would raise `NoMethodError` the
      # moment this endpoint was ever actually hit - a stale scaffold
      # artifact, not a working, if differently-named, format. Ported using
      # the real column names instead, since there's no meaningful way to
      # "replicate" a method that doesn't exist.
      #
      # Same self-link caveat as JSON::ArchivesIndex: `url` is a relative
      # path to the show-JSON endpoint, standing in for Rails' absolute
      # `series_url(series, format: :json)` - series has no `url` column of
      # its own, so there's no shadowing concern here.
      class SeriesIndex < RepecwpHanami::Action
        def handle(_request, response)
          series_list = RepecwpHanami::Repos::SeriesRepo.new.all.map do |series|
            series.to_h.slice(:id, :name, :handle, :sectionurlid).merge(
              url: "/series/#{series.id}.json"
            )
          end

          response.format = :json
          response.body = series_list.to_json
        end
      end
    end
  end
end
