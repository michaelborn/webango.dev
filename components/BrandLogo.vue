<script setup lang="ts">
withDefaults(defineProps<{ wordmark?: boolean }>(), { wordmark: true })
</script>

<template>
  <span class="inline-flex items-center gap-3">
    <svg viewBox="0 0 64 64" class="h-9 w-9" aria-hidden="true">
      <rect width="64" height="64" rx="14" fill="var(--color-brand)"/>
      <path d="M14 18 L21 46 L32 26 L43 46 L50 18" stroke="#fff" stroke-width="6.5" fill="none" stroke-linecap="round" stroke-linejoin="round"/>
    </svg>
    <span v-if="wordmark" class="font-display text-2xl font-bold tracking-tight text-zinc-900">Webango</span>
  </span>
</template>
