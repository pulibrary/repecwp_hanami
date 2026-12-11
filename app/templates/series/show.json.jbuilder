# Ported from the Rails app's app/views/series/show.json.jbuilder, kept as
# a jbuilder template. `@series` became the `series` exposure. Same stale
# :title/:sectionid/:sectionpath fields as index.json.jbuilder - see its
# comment.
json.extract! series, :id, :title, :sectionid, :sectionpath, :created_at, :updated_at
