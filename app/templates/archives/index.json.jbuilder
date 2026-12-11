# Ported from the Rails app's app/views/archives/index.json.jbuilder,
# kept as a jbuilder template per the rails-to-hanami skill's guidance (don't
# rewrite jbuilder templates - register them with Tilt for the :json format
# once that's wired up; not done yet here, this is views-only). `@archives`
# became the `archives` exposure; `archive_url(archive, format: :json)` (a
# Rails route helper) became a literal path.
json.array!(archives) do |archive|
  json.extract! archive, :id, :handle, :name, :maintainer_email, :description, :url
  json.url "/archives/#{archive.id}.json"
end
