# frozen_string_literal: true

module RepecwpHanami
  class Routes < Hanami::Routes
    # Ported from the Rails app's config/routes.rb: `root 'series#index'`,
    # `resources :archives/:series/:papers`, the `priarch`/`priseri` RDF
    # aliases, `mount HealthMonitor::Engine => '/'` (-> /health.json), the
    # OmniAuth callback (`get 'auth/entra_id/callback', to:
    # 'omniauth_callbacks#entra_id'`), and `logout`.
    #
    # Also ported: `series#show`/`papers#show` each responding to
    # `format.rdf { render rdf: ... }` (`GET /series/:id.rdf`, `GET
    # /papers/:id.rdf` - Rails' `resources` gives every show route an
    # implicit `.:format` suffix; Hanami has no such implicit behavior, so
    # these are explicit routes). `/series/:id.rdf` is what the series
    # index's per-row "View RDF" link points at - Rails' own version of
    # that link instead used a legacy per-series alias
    # (`Series.find_each { |s| get "#{s.pri_handle}/#{s.pri_handle}" }`,
    # generated dynamically per row at boot, one route per series in the
    # database), not ported here: it's a backward-compatible alias for
    # bookmarked pre-Rails URLs, not the primary interface, and doesn't fit
    # Hanami's routes being declared statically rather than generated from
    # a DB query at boot. The plain `/series/:id.rdf` route above serves
    # the exact same content.
    #
    # The OmniAuth *request* path (`/auth/entra_id` itself, POSTed - see
    # app/assets/js/app.js) needs no route here: it's fully intercepted by
    # the `OmniAuth::Builder` middleware mounted in config/app.rb, which
    # redirects straight to the provider and never reaches the router. Only
    # the callback the provider redirects back to, and OmniAuth's own
    # failure redirect (`OmniAuth::FailureEndpoint`, which 404s without a
    # route of its own), need one.
    root to: "series.index"

    get "/archives", to: "archives.index"
    get "/archives/new", to: "archives.new"
    get "/archives/:id", to: "archives.show"
    get "/archives/:id/edit", to: "archives.edit"
    post "/archives", to: "archives.create"
    patch "/archives/:id", to: "archives.update"
    delete "/archives/:id", to: "archives.destroy"

    get "/series", to: "series.index"
    get "/series/new", to: "series.new"
    # Must precede "/series/:id" below - a `:id` segment matches "3.rdf" just
    # as happily as "3" (confirmed empirically: whichever of these two is
    # declared first wins, regardless of how specific the other looks), so
    # the dot-suffixed route has to be checked first or it's never reached.
    get "/series/:id.rdf", to: "rdf.series_show"
    get "/series/:id", to: "series.show"
    get "/series/:id/edit", to: "series.edit"
    post "/series", to: "series.create"
    patch "/series/:id", to: "series.update"
    delete "/series/:id", to: "series.destroy"

    get "/papers", to: "papers.index"
    get "/papers/new", to: "papers.new"
    # See the comment above "/series/:id.rdf" - same reasoning.
    get "/papers/:id.rdf", to: "rdf.paper_show"
    get "/papers/:id", to: "papers.show"
    get "/papers/:id/edit", to: "papers.edit"
    post "/papers", to: "papers.create"
    patch "/papers/:id", to: "papers.update"
    delete "/papers/:id", to: "papers.destroy"

    get "/priarch.rdf", to: "rdf.archives"
    get "/priseri.rdf", to: "rdf.series"

    get "/auth/entra_id/callback", to: "omniauth_callbacks.entra_id"
    get "/auth/failure", to: "omniauth_callbacks.failure"
    get "/logout", to: "logout.logout"

    get "/health.json", to: "health.show"

    if Hanami.env?(:test)
      # GET, not POST: a plain `visit` (Capybara's common API across both
      # the rack_test and Selenium drivers) is a GET navigation - a raw POST
      # only works against rack_test (`page.driver.browser.post`), which a
      # real browser session (Selenium) has no equivalent of.
      get "/__test__/sign_in", to: "test_sign_in.create"
    end
  end
end
