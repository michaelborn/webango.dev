<script setup lang="ts">
import type { NuxtError } from '#app'

const props = defineProps<{ error: NuxtError }>()

useSeoMeta({ title: 'Page not found — Webango' })
</script>

<template>
  <SiteChrome>
    <PageBanner
      :title="String(props.error.statusCode)"
      :subtitle="props.error.statusCode === 404 ? 'Page not found.' : 'Something went wrong.'"
    />
    <section class="max-w-6xl mx-auto px-6 py-20 sm:py-24">
      <p class="text-zinc-600 max-w-xl">
        Why don't you head back to the homepage and take it from there?
      </p>
      <NuxtLink
        to="/"
        class="mt-8 inline-block bg-brand text-white font-display font-bold text-xl px-8 py-4 rounded-xl hover:bg-brand-dark transition-colors"
      >
        Back to the homepage
      </NuxtLink>
    </section>
  </SiteChrome>
</template>
