import * as assets from "hanami-assets";

// Assets are managed by esbuild (https://esbuild.github.io), and can be
// customized below.
//
// Learn more at https://hanakai.org/learn/hanami/assets/customization/.

await assets.run({
  esbuildOptionsFn: (args, esbuildOptions) => {
    // `vue`'s default npm entry point is the runtime-only build (no
    // template compiler), meant for apps that precompile `.vue` SFCs at
    // build time. This app has no SFCs - the Rails original mounted Vue
    // directly onto `#app`'s existing server-rendered HTML
    // (`createApp().mount('#app')`), which needs the *compiler* to turn
    // that HTML into a render function at runtime. The CDN port of this
    // (`vue.global.prod.js`) was the full build for exactly that reason.
    // Aliasing the bare `vue` specifier to the full ESM build gives both
    // our own `import "vue"` (app/assets/js/app.js) and
    // lux-design-system's internal `import "vue"` the same single
    // compiler-including copy - critical, since two separately-bundled
    // Vue module instances can't share runtime state with each other.
    esbuildOptions.alias = {
      ...esbuildOptions.alias,
      vue: "vue/dist/vue.esm-browser.prod.js",
    };

    return esbuildOptions;
  },
});
