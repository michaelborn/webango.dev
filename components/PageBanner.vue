<script setup lang="ts">
defineProps<{ title: string; subtitle?: string }>()
</script>

<template>
  <section class="bg-brand text-white">
    <div class="max-w-6xl mx-auto px-6 py-16 sm:py-20">
      <h1 class="font-display text-4xl md:text-5xl font-bold tracking-tight">{{ title }}</h1>
      <h2 v-if="subtitle" class="mt-3 text-lg font-normal text-white/90 max-w-2xl">{{ subtitle }}</h2>
    </div>
  </section>
</template>
