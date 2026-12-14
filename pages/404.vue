<script setup lang="ts">
// TODO(client): brand the 404 title.
useSeoMeta({ title: 'Page not found' })
</script>

<template>
  <section id="content" class="centerWidth">
    <h1>404</h1>
    <h2>Page not found.</h2>
    <p>Why don't you try the <a href="/">homepage</a> instead?</p>
  </section>
</template>
