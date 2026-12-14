<script setup lang="ts">
// TODO(client): GA4 — paste the client's gtag snippet here once the
// measurement ID exists. Do not carry old Universal Analytics forward.
const gaScript = ``

// TODO(client): fill in the client's business details for JSON-LD
// (LocalBusiness / HomeAndConstructionBusiness / Organization as appropriate).
const schema = {
  '@type': 'HomeAndConstructionBusiness',
  name: 'CLIENT NAME',
  url: 'https://www.CLIENT-DOMAIN.com'
}

useHead({
  script: [
    { innerHTML: gaScript, tagPosition: 'bodyClose' },
    { type: 'application/ld+json', innerHTML: JSON.stringify(schema), tagPosition: 'bodyClose' }
  ]
})
</script>

<template>
  <div id="container">
    <header class="site-header">
      <!-- TODO(client): logo slot — swap the wordmark for the client's logo. -->
      <NuxtLink to="/" class="site-logo">CLIENT NAME</NuxtLink>
      <nav class="site-nav">
        <ul>
          <!-- exact-active-class on "/" so Home only highlights on an exact match -->
          <li><NuxtLink to="/" exact-active-class="active">Home</NuxtLink></li>
          <!-- TODO(client): one li per page as you create them, e.g.
          <li><NuxtLink to="/about" active-class="active">About</NuxtLink></li> -->
        </ul>
      </nav>
    </header>
    <main>
      <slot />
    </main>
    <footer class="site-footer">
      <div class="centerWidth">&copy; CLIENT NAME</div>
    </footer>
  </div>
</template>
