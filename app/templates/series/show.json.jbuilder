# Same stale :title/:sectionid/:sectionpath fields as index.json.jbuilder -
# see its comment.
json.extract! series, :id, :title, :sectionid, :sectionpath, :created_at, :updated_at
