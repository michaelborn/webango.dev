<script setup lang="ts">
// TODO(client): real title + description for the client's homepage.
useSeoMeta({
  title: 'CLIENT NAME',
  description: 'Placeholder homepage — replace with the client\'s content.'
})
</script>

<template>
  <section id="content" class="centerWidth">
    <h1>It works.</h1>
    <p>This placeholder homepage is prerendered by Nuxt and served by Netlify.</p>
    <p>Route demo: <NuxtLink to="/404">visit the prerendered 404 page</NuxtLink>.</p>
  </section>
</template>
