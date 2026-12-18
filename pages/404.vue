<script setup lang="ts">
useSeoMeta({ title: 'Page not found — Webango' })
</script>

<template>
  <div>
    <PageBanner
      title="Page not found"
      subtitle="The page you're after has moved or never existed."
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
  </div>
</template>
