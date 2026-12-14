# frozen_string_literal: true

require "json"

module RepecwpHanami
  module Actions
    module JSON
      # Ported from `archives#index` responding to `format.json {}`
      # (app/views/archives/index.json.jbuilder in Rails), reached at both
      # `GET /archives.json` and the legacy `GET /priarch.json` alias (see
      # Rdf::Archives's comment on the matching `.rdf` alias).
      #
      # The jbuilder template extracts the archive's own `:url` column, then
      # immediately overwrites it with `archive_url(archive, format:
      # :json)` (a scaffold-generated self-link, added after every
      # `extract!` call) - so in Rails' actual JSON output, an archive's
      # real `url` column is never visible from the index endpoint, only
      # its own show-JSON link. That's very likely an unintentional
      # scaffold artifact rather than a deliberate design, but it's what
      # Rails actually serves, so it's replicated here rather than quietly
      # "fixed" - `url` below is the self-link, not the column. (Contrast
      # JSON::ArchivesShow, which exposes the real column under `url` with
      # no shadowing - the jbuilder show template has no such override.)
      # The self-link itself is a relative path rather than Rails'
      # absolute `archive_url` - there's no `default_url_options`/named
      # route helper layer here to build one from, and every other link in
      # this port (e.g. app/templates/archives/index.html.erb) already
      # uses a plain relative path instead.
      class ArchivesIndex < RepecwpHanami::Action
        def handle(_request, response)
          archives = RepecwpHanami::Repos::ArchiveRepo.new.all.map do |archive|
            archive.to_h.slice(:id, :handle, :name, :maintainer_email, :description).merge(
              url: "/archives/#{archive.id}.json"
            )
          end

          response.format = :json
          response.body = archives.to_json
        end
      end
    end
  end
end
