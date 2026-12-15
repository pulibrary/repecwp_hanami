// Ported from the Rails app's app/assets/javascripts/application.js. Sprockets'
// `//= require jquery` / `//= require jquery-tablesorter` directives became real
// npm packages bundled by esbuild (jquery, tablesorter - the `tablesorter` npm
// package is the actively-maintained fork of the old jquery-tablesorter gem, and
// its default export is the "combined" build that already includes the filter
// and stickyHeaders widgets this app uses). The CDN `<script>` tags for Vue and
// lux-design-system in the old layout became real npm packages too (see
// config/assets.js for why `vue` is aliased to its full ESM build).
import "../css/app.css";

import jQuery from "jquery";
import "tablesorter";
import { createApp } from "vue";
import Lux from "lux-design-system";
import "lux-design-system/dist/style.css";

// All CSRF/authenticity-token handling (the OmniAuth "Login" link's
// data-method POST, and injecting Hanami::Action::CSRFProtection's own
// field into every plain HTML form) lives in its own module - see its
// header comment for why there are two separate tokens in play.
import "./csrf.js";

window.jQuery = jQuery;
window.$ = jQuery;

window.addEventListener("load", () => {
  createApp().use(Lux).mount("#app");

  jQuery(() => {
    // Now that lux has loaded, we can add the jquery tablesorter, which
    // allows users to filter the table
    jQuery("table").tablesorter({
      widthFixed: true,
      widgets: ["stickyHeaders", "filter", "zebra"],
    });
    const search = document.querySelector(".tablesorter-filter-row.tablesorter-ignoreRow");
    search?.removeAttribute("role");
  });
});
