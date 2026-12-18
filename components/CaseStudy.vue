<script setup lang="ts">
withDefaults(
  defineProps<{
    title: string
    image: string
    alt: string
    paragraphs: string[]
    flip?: boolean
  }>(),
  { flip: false }
)
</script>

<template>
  <div
    class="flex flex-col lg:flex-row gap-10 lg:gap-16 items-center"
    :class="flip ? 'lg:flex-row-reverse' : ''"
  >
    <img
      :src="image"
      :alt="alt"
      width="800"
      height="600"
      loading="lazy"
      class="w-full lg:w-1/2 rounded-2xl border border-zinc-200 bg-white shadow-sm"
    />
    <div class="w-full lg:w-1/2">
      <h3 class="font-display text-3xl font-bold tracking-tight text-zinc-900">{{ title }}</h3>
      <p v-for="(paragraph, i) in paragraphs" :key="i" class="mt-4 text-zinc-600">{{ paragraph }}</p>
    </div>
  </div>
</template>
