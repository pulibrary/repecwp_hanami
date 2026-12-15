# Ported from the Rails app's app/views/series/index.json.jbuilder, with
# one deliberate change: the original extracts `:title, :sectionid,
# :sectionpath`, none of which are real `Series` columns (`name`, `handle`,
# `sectionurlid` are the real equivalents - confirmed by
# app/templates/series/show.html.erb's own field labels: `handle` is
# labelled "Section ID" there, `sectionurlid` "Section Path"). Rendering
# that template in Rails would raise `NoMethodError` the moment this
# endpoint was ever actually hit - a stale scaffold artifact, not a
# working, if differently-named, format - so this uses the real column
# names instead, since there's no meaningful way to "replicate" a method
# that doesn't exist. `series_list`/`series` replace the `@series` ivar/
# block-local the same way, and the self-link is a plain relative path
# (see archives_index.json.jbuilder's comment on why).
json.array!(series_list) do |series|
  json.extract! series, :id, :name, :handle, :sectionurlid
  json.url "/series/#{series.id}.json"
end
