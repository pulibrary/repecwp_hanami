# Ported from the Rails app's app/views/archives/show.json.jbuilder. The
# `archive` local replaces the `@archive` ivar (see RendersJbuilder).
# `created_at`/`updated_at` are called out explicitly as ISO 8601 strings
# rather than left to `extract!`'s default `Time#to_json` - this app
# intentionally doesn't load ActiveSupport's JSON core extensions (see
# RendersJbuilder's comment on why actionview/full ActiveSupport aren't
# pulled in), so without this a raw `Time` would serialize via `Time#to_s`
# instead (`"2026-01-01 00:00:00 +0000"`, not
# `"2026-01-01T00:00:00+00:00"`) - not what Rails, with its own full
# ActiveSupport::JSON encoding, actually serves here.
json.extract! archive, :id, :handle, :name, :maintainer_email, :description, :url
json.created_at archive.created_at&.iso8601
json.updated_at archive.updated_at&.iso8601
