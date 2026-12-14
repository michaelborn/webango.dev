export default defineNuxtConfig({
  compatibilityDate: '2026-11-28',
  devtools: { enabled: false },
  css: ['~/assets/css/main.css'],
  nitro: {
    preset: 'netlify-static',
    prerender: {
      crawlLinks: true,
      // '/404' must be listed explicitly — nothing links to it, so the
      // crawler never finds it, and netlify.toml's build command copies
      // dist/404/index.html to dist/404.html.
      routes: ['/', '/404']
    }
  },
  app: {
    head: {
      htmlAttrs: { lang: 'en-us' },
      meta: [
        { charset: 'utf-8' },
        { name: 'viewport', content: 'width=device-width' }
      ]
    }
  }
})
