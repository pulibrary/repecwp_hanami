# Ported from the Rails app's app/views/series/index.json.jbuilder, kept as
# a jbuilder template (see app/templates/archives/index.json.jbuilder's
# comment for why). `@series` became the `series_list` exposure;
# `series_url(series, format: :json)` became a literal path.
#
# :title/:sectionid/:sectionpath don't match the series schema (:name/
# :sectionurlid - there's no :sectionpath at all) - this was already stale,
# never-updated scaffold output in the Rails app; ported as-is rather than
# silently fixed, same as the rest of this file-for-file port.
json.array!(series_list) do |series|
  json.extract! series, :id, :title, :sectionid, :sectionpath
  json.url "/series/#{series.id}.json"
end
