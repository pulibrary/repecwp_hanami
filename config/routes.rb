# frozen_string_literal: true

module RepecwpHanami
  class Routes < Hanami::Routes
    # Ported from the Rails app's `config/routes.rb`: `resources
    # :archives/:series/:papers` plus `root 'series#index'`.
    root to: "series.index"

    get "/priarch.rdf", to: "archives.rdf"
    get "/priseri.rdf", to: "series.rdf"

    # No route for `/auth/entra_id` itself (the request phase) -- the
    # `OmniAuth::Builder` middleware in config/app.rb intercepts that path
    # before it ever reaches this router, same as in the Rails app
    # (layer-mapping.md §4).
    get "/auth/entra_id/callback", to: "omniauth_callbacks.entra_id"
    get "/auth/failure", to: "omniauth_callbacks.failure"
    get "/logout", to: "sessions.destroy"

    get "/archives", to: "archives.index"
    get "/archives/new", to: "archives.new"
    post "/archives", to: "archives.create"
    get "/archives/:id", to: "archives.show"
    get "/archives/:id/edit", to: "archives.edit"
    patch "/archives/:id", to: "archives.update"
    delete "/archives/:id", to: "archives.destroy"

    get "/series", to: "series.index"
    get "/series/new", to: "series.new"
    post "/series", to: "series.create"
    get "/series/:id", to: "series.show"
    get "/series/:id/edit", to: "series.edit"
    patch "/series/:id", to: "series.update"
    delete "/series/:id", to: "series.destroy"

    get "/papers", to: "papers.index"
    get "/papers/new", to: "papers.new"
    post "/papers", to: "papers.create"
    get "/papers/:id", to: "papers.show"
    get "/papers/:id/edit", to: "papers.edit"
    patch "/papers/:id", to: "papers.update"
    delete "/papers/:id", to: "papers.destroy"

    # Ported from the Rails app's dynamic `Series.find_each { |ser| get
    # "#{ser.pri_handle}/#{ser.pri_handle}", to: 'series#show', id:
    # ser.id, format: true }` loop -- one literal static route baked in
    # per series row at boot, requiring a server restart for a new
    # series' legacy URL to work. Ported here as a single dynamic route
    # instead: looking the series up by `pri_handle` at request time
    # (Actions::Series::PapersRdf) avoids querying the database from
    # routes.rb's class body (fragile -- the DB isn't guaranteed to be
    # up yet whenever this file loads, e.g. asset precompile, console
    # boot, rake tasks), and a new series' RDF dump Just Works without a
    # redeploy. Only the `.rdf` format is ported (the html/json formats
    # the Rails route also supported are already reachable at
    # `/series/:id`, just under a different URL for the same record).
    get "/:pri_handle/:pri_handle2.rdf", to: "series.papers_rdf"
  end
end
