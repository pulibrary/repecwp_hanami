# Ported from the Rails app's app/views/series/show.json.jbuilder, with the
# same real-column-name substitution as series_index.json.jbuilder (see its
# comment) and the same explicit `iso8601` timestamps as
# archives_show.json.jbuilder (see its comment).
json.extract! series, :id, :name, :handle, :sectionurlid
json.created_at series.created_at&.iso8601
json.updated_at series.updated_at&.iso8601
