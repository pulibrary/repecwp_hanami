# frozen_string_literal: true

module RepecwpHanami
  class Routes < Hanami::Routes
    # Ported from the Rails app's `config/routes.rb`: `resources
    # :archives/:series/:papers` plus `root 'series#index'`. The
    # `priseri`/`priarch` legacy RDF routes, the per-series `pri_handle`
    # routes, and `/auth/entra_id/callback`/`/logout` are deliberately not
    # ported yet (no RDF/JSON templates, no real OmniAuth login flow --
    # see the views/CSS turns' scoping notes and layer-mapping.md §4/§6).
    root to: "series.index"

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
  end
end
