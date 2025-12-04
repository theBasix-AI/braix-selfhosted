// Nuxt 3 configuration for docs-frontend
export default defineNuxtConfig({
  devtools: { enabled: true },

  // Stable modules for Nuxt 3
  modules: ["@nuxt/content", "@nuxt/ui"],

  // Global styles (Tailwind + custom docs styles)
  css: ["~/assets/css/main.css"],

  ssr: true,

  // @nuxt/ui configuration to prevent hydration mismatches
  ui: {
    global: true,
    safelistColors: ['primary', 'gray', 'green', 'blue', 'orange'],
  },

  // @nuxt/content configuration
  content: {
    // Content will be copied from ../docs to ./content during Docker build
    sources: {
      content: {
        driver: "fs",
        base: "./content",
      },
    },
    // Disable database cache to avoid better-sqlite3 dependency issues in Docker
    // @ts-ignore - database option exists but types may not be up to date
    database: false,
    // Enable markdown anchor links for TOC
    markdown: {
      anchorLinks: {
        depth: 4,
        exclude: [1],
      },
    },
  },

  // Vue configuration to reduce hydration warnings
  vue: {
    compilerOptions: {
      isCustomElement: (tag) => tag.startsWith('nuxt-'),
    },
  },

  // Experimental features to improve SSR stability
  experimental: {
    payloadExtraction: false, // Disable to prevent hydration issues
  },

  app: {
    head: {
      title: "Basix Foundations Documentation",
      meta: [
        { charset: "utf-8" },
        { name: "viewport", content: "width=device-width, initial-scale=1" },
        {
          name: "description",
          content:
            "Complete documentation for Basix Foundations products: License Portal, Braix, and theThinx",
        },
      ],
    },
  },
});
