// hanami-assets associates CSS with the JS entry point that imports it --
// this import is what makes app/assets/css/app.css compile and become
// addressable via `stylesheet_tag "app"` in the layout. It is not (yet) a
// port of the Rails app's own app/assets/javascripts/application.js
// (jQuery, jquery-tablesorter init, the Vue mount call) -- that's a
// separate, not-yet-requested task; see layer-mapping.md §18 for what
// porting that would additionally require (the Vue esm-bundler alias,
// script placement, and CSP unsafe-eval).
import "../css/app.css";
