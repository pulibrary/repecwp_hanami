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

window.jQuery = jQuery;
window.$ = jQuery;

// Ported from Sprockets' `//= require jquery_ujs`. The "Login" link
// (app/templates/pul_assets/_menu.html.erb) is rendered by lux-menu-bar as
// a plain `<a href="/auth/entra_id" data-method="post">` - OmniAuth's
// request phase only accepts POST (CVE-2015-9284), so a bare click would
// otherwise just GET the link and get rejected. This is the one bit of
// jquery_ujs' behavior the app actually needs (no other `data-method` links
// exist), so it's a small handler rather than a full ujs library. A
// document-level listener, not one bound to the link at mount time, since
// lux-menu-bar (Vue) renders/re-renders the menu after this script runs.
document.addEventListener("click", (event) => {
  const link = event.target.closest("a[data-method]");
  if (!link) return;

  event.preventDefault();

  const form = document.createElement("form");
  form.method = link.dataset.method;
  form.action = link.href;
  form.hidden = true;

  // Satisfies OmniAuth::AuthenticityTokenProtection - see
  // RepecwpHanami::Views::Helpers#omniauth_authenticity_token, which
  // renders the matching <meta name="csrf-token"> this reads.
  const csrfToken = document.querySelector('meta[name="csrf-token"]')?.content;
  if (csrfToken) {
    const tokenInput = document.createElement("input");
    tokenInput.type = "hidden";
    tokenInput.name = "authenticity_token";
    tokenInput.value = csrfToken;
    form.appendChild(tokenInput);
  }

  document.body.appendChild(form);
  form.submit();
});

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
