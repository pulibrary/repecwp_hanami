# Kept as a jbuilder template - register it with Tilt for the :json format
# once that's wired up; not done yet here, this is views-only.
json.array!(archives) do |archive|
  json.extract! archive, :id, :handle, :name, :maintainer_email, :description, :url
  json.url "/archives/#{archive.id}.json"
end
