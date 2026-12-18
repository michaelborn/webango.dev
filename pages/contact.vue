<script setup lang="ts">
useSeoMeta({
  title: 'Contact — Webango',
  description:
    'Tell Webango about your business — websites, accessibility, and custom tools for local businesses. We reply within one business day.'
})

const fieldClass =
  'mt-2 w-full border border-zinc-300 rounded-xl px-4 py-3 bg-white text-zinc-800 focus:border-brand'

const nextSteps = [
  'We read every message ourselves — no ticket queue.',
  'A real reply within one business day.',
  'If we\u2019re not the right fit, we\u2019ll say so and point you somewhere better.'
]
</script>

<template>
  <div>
    <PageBanner
      title="Contact"
      subtitle="Tell us about your business — what's working, what isn't, and where you want it to go."
    />

    <section class="max-w-6xl mx-auto px-6 py-20 sm:py-24 grid gap-16 lg:grid-cols-3">
      <form
        name="contact"
        method="POST"
        data-netlify="true"
        netlify-honeypot="bot-field"
        class="lg:col-span-2 grid gap-6 sm:grid-cols-2"
      >
        <input type="hidden" name="form-name" value="contact" />
        <p class="hidden">
          <label>Leave this field empty: <input name="bot-field" /></label>
        </p>

        <div>
          <label for="name" class="block font-display font-semibold text-zinc-900">Your name</label>
          <input id="name" name="name" type="text" required autocomplete="name" :class="fieldClass" />
        </div>

        <div>
          <label for="email" class="block font-display font-semibold text-zinc-900">Email</label>
          <input id="email" name="email" type="email" required autocomplete="email" :class="fieldClass" />
        </div>

        <div class="sm:col-span-2">
          <label for="business" class="block font-display font-semibold text-zinc-900">
            Business name <span class="font-normal text-zinc-400">(optional)</span>
          </label>
          <input id="business" name="business" type="text" autocomplete="organization" :class="fieldClass" />
        </div>

        <div class="sm:col-span-2">
          <label for="message" class="block font-display font-semibold text-zinc-900">How can we help?</label>
          <textarea id="message" name="message" rows="6" required :class="fieldClass"></textarea>
        </div>

        <div class="sm:col-span-2">
          <button
            type="submit"
            class="bg-brand text-white font-display font-bold text-xl px-8 py-4 rounded-xl hover:bg-brand-dark transition-colors"
          >
            Send message
          </button>
        </div>
      </form>

      <aside>
        <h2 class="font-display text-2xl font-bold tracking-tight text-zinc-900">
          What happens next
        </h2>
        <ul class="mt-6 flex flex-col gap-4">
          <li v-for="step in nextSteps" :key="step" class="flex gap-3 items-start">
            <svg class="h-5 w-5 mt-0.5 shrink-0" viewBox="0 0 20 20" fill="none" aria-hidden="true">
              <circle cx="10" cy="10" r="9" fill="#EBFBEE" />
              <path d="M6 10.5 L9 13 L14 7.5" stroke="#2F9E44" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round" />
            </svg>
            <span class="text-zinc-600">{{ step }}</span>
          </li>
        </ul>

        <div class="mt-10 border-t border-zinc-200 pt-8">
          <h3 class="font-display text-2xl font-bold tracking-tight text-zinc-900">
            Prefer to connect first?
          </h3>
          <p class="mt-3 text-zinc-600">
            Find me on
            <a
              href="https://www.linkedin.com/in/michaeltheborn/"
              class="text-brand-dark font-semibold hover:underline"
            >LinkedIn</a>.
          </p>
        </div>
      </aside>
    </section>
  </div>
</template>
