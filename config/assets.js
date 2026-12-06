import * as assets from "hanami-assets";

// Assets are managed by esbuild (https://esbuild.github.io), and can be
// customized below.
//
// Learn more at https://hanakai.org/learn/hanami/assets/customization/.

await assets.run({
  esbuildOptionsFn: (args, esbuildOptions) => {
    // The npm `vue` package's "module" field points at the runtime-only
    // build (no template compiler). Lux is mounted via Vue 3's in-DOM
    // template feature (`createApp({}).mount('#app')`, compiling `#app`'s
    // existing server-rendered innerHTML as its template), which needs
    // the compiler -- without this alias, the mount silently no-ops
    // instead of erroring (rails-to-hanami skill, layer-mapping.md §18).
    esbuildOptions.alias ??= {};
    esbuildOptions.alias.vue = "vue/dist/vue.esm-bundler.js";

    return esbuildOptions;
  },
});
