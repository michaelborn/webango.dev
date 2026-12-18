<script setup lang="ts">
const route = useRoute()
const year = new Date().getFullYear()

const links = [
  { to: '/', label: 'Home' },
  { to: '/services', label: 'Services' },
  { to: '/contact', label: 'Contact' }
]

const schema = {
  '@context': 'https://schema.org',
  '@type': 'ProfessionalService',
  name: 'Webango',
  url: 'https://webango.dev'
}

useHead({
  script: [
    { type: 'application/ld+json', innerHTML: JSON.stringify(schema), tagPosition: 'bodyClose' }
  ]
})
</script>

<template>
  <div class="min-h-screen flex flex-col">
    <header class="bg-white border-b border-zinc-200">
      <div class="max-w-6xl mx-auto px-6 py-4 flex flex-wrap items-center justify-between gap-4">
        <NuxtLink to="/" class="shrink-0" aria-label="Webango — home">
          <BrandLogo />
        </NuxtLink>
        <nav aria-label="Main navigation">
          <ul class="flex gap-6 sm:gap-8 font-display font-semibold text-sm uppercase tracking-widest">
            <li v-for="link in links" :key="link.to">
              <NuxtLink
                :to="link.to"
                :aria-current="route.path === link.to ? 'page' : undefined"
                :class="route.path === link.to ? 'text-brand-dark' : 'text-zinc-600 hover:text-brand-dark'"
              >
                {{ link.label }}
              </NuxtLink>
            </li>
          </ul>
        </nav>
      </div>
    </header>

    <main class="flex-1">
      <slot />
    </main>

    <footer class="bg-brand-tint border-t border-zinc-200">
      <div class="max-w-6xl mx-auto px-6 py-24 grid gap-14 lg:grid-cols-3">
        <div>
          <BrandLogo />
          <p class="mt-5 text-zinc-600 max-w-xs">
            Websites, accessibility, and custom tools for local businesses —
            built to bring customers through your door.
          </p>
        </div>
        <nav aria-label="Footer navigation">
          <h3 class="font-display font-bold uppercase tracking-widest text-sm text-zinc-900">Menu</h3>
          <ul class="mt-5 flex flex-col gap-3">
            <li v-for="link in links" :key="link.to">
              <NuxtLink :to="link.to" class="text-zinc-600 hover:text-brand-dark">
                {{ link.label }}
              </NuxtLink>
            </li>
          </ul>
        </nav>
        <div>
          <h3 class="font-display font-bold uppercase tracking-widest text-sm text-zinc-900">Get in touch</h3>
          <p class="mt-5">
            <NuxtLink
              to="/contact"
              class="inline-block bg-brand text-white font-display font-bold text-xl px-6 py-3 rounded-xl hover:bg-brand-dark transition-colors"
            >
              Contact form
            </NuxtLink>
          </p>
          <p class="mt-4 text-zinc-600">
            Or find me on
            <a href="https://www.linkedin.com/in/michaeltheborn/" class="text-brand-dark font-semibold hover:underline">LinkedIn</a>.
          </p>
        </div>
      </div>
      <div class="border-t border-zinc-200 py-6 text-center text-sm text-zinc-500">
        &copy; {{ year }} Webango. All rights reserved.
      </div>
    </footer>
  </div>
</template>
