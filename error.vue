<script setup lang="ts">
import type { NuxtError } from '#app'

const props = defineProps<{ error: NuxtError }>()

useSeoMeta({ title: 'Page not found' })
</script>

<template>
  <SiteChrome>
    <section id="content" class="centerWidth">
      <h1>{{ props.error.statusCode }}</h1>
      <h2>Page not found.</h2>
      <p>Why don't you try the <a href="/">homepage</a> instead?</p>
    </section>
  </SiteChrome>
</template>
