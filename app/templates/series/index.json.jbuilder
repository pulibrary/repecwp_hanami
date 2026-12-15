# Kept as a jbuilder template (see app/templates/archives/index.json.jbuilder's
# comment for why).
#
# :title/:sectionid/:sectionpath don't match the series schema (:name/
# :sectionurlid - there's no :sectionpath at all) - this is stale,
# never-updated scaffold output, kept as-is rather than silently fixed.
json.array!(series_list) do |series|
  json.extract! series, :id, :title, :sectionid, :sectionpath
  json.url "/series/#{series.id}.json"
end
