# Ported from the Rails app's app/views/archives/index.json.jbuilder,
# unchanged apart from the `archives` local (was the `@archives` ivar - see
# RendersJbuilder) and the self-link, which is a plain relative path here
# rather than Rails' `archive_url(archive, format: :json)` (no named-route-
# helper layer in this app - see JSON::ArchivesIndex's comment on why `url`
# ends up being this self-link rather than the archive's own `url` column,
# same as Rails: `extract!` below still pulls the real column in first,
# then `json.url` immediately overwrites it, exactly as the original does).
json.array!(archives) do |archive|
  json.extract! archive, :id, :handle, :name, :maintainer_email, :description, :url
  json.url "/archives/#{archive.id}.json"
end
