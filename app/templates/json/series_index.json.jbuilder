# Uses `name`, `handle`, `sectionurlid` - the real `Series` columns -
# rather than `title`, `sectionid`, `sectionpath`, none of which are real
# columns (confirmed by app/templates/series/show.html.erb's own field
# labels: `handle` is labelled "Section ID" there, `sectionurlid` "Section
# Path"). Do not "fix" this back to `title`/`sectionid`/`sectionpath` -
# those were never valid attributes, so doing so would break this
# endpoint. The self-link is a plain relative path (see
# archives_index.json.jbuilder's comment on why).
json.array!(series_list) do |series|
  json.extract! series, :id, :name, :handle, :sectionurlid
  json.url "/series/#{series.id}.json"
end
