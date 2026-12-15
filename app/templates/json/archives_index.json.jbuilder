# The self-link is a plain relative path (no named-route-helper layer in
# this app - see JSON::ArchivesIndex's comment on why `url` ends up being
# this self-link rather than the archive's own `url` column: `extract!`
# below still pulls the real column in first, then `json.url` immediately
# overwrites it).
json.array!(archives) do |archive|
  json.extract! archive, :id, :handle, :name, :maintainer_email, :description, :url
  json.url "/archives/#{archive.id}.json"
end
