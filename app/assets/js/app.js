// hanami-assets associates CSS with the JS entry point that imports it --
// this import is what makes app/assets/css/app.css compile and become
// addressable via `stylesheet_tag "app"` in the layout.
import "../css/app.css";

// Ported from the Rails app's own app/assets/javascripts/application.js.
// Vue/Lux now load through this bundle (real npm packages), not the CDN
// `<script>` tags the layout used to have -- see config/assets.js's vue
// alias and layer-mapping.md §18 for why the CDN approach silently fails
// to mount (two different ways) even though it loads with no error.
import { createApp } from "vue";
import Lux from "lux-design-system";
import "lux-design-system/dist/style.css";

// `tablesorter`'s dist build is a UMD module that does `require('jquery')`
// when bundled as CommonJS, which esbuild satisfies from this same `$`
// import (both resolve to the one `jquery` package instance in this
// bundle) -- no `window.jQuery` global assignment needed, unlike the
// Rails asset pipeline's own `//= require jquery` manifest line.
import $ from "jquery";
import "tablesorter";
import "./ujs.js";

window.addEventListener("load", () => {
  createApp({}).use(Lux).mount("#app");

  $(function () {
    $("table.tablesorter").tablesorter({
      widthFixed: true,
      widgets: ["stickyHeaders", "filter", "zebra"],
    });
    const search = document.querySelector(".tablesorter-filter-row.tablesorter-ignoreRow");
    search?.removeAttribute("role");
  });
});
