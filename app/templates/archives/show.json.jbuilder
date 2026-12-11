# Ported from the Rails app's app/views/archives/show.json.jbuilder, kept as
# a jbuilder template (see index.json.jbuilder's comment). `@archive` became
# the `archive` exposure.
json.extract! archive, :id, :handle, :name, :maintainer_email, :description, :url, :created_at, :updated_at
