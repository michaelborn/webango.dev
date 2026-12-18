<script setup lang="ts">
useSeoMeta({
  title: 'Webango — Websites for local businesses that work as hard as you do',
  description:
    'Webango builds fast, accessible websites and custom tools for local businesses — restaurants, auto shops, contractors, and the shops that keep a town running.'
})

const services = [
  {
    title: 'Web Development',
    blurb:
      'Fast, mobile-first websites for real-world budgets — from a first homepage to a full rebuild.',
    to: '/services#web-development'
  },
  {
    title: 'Accessibility',
    blurb:
      'Audits and fixes that make your site usable by every customer, on every device they own.',
    to: '/services#accessibility'
  },
  {
    title: 'Custom Applications',
    blurb:
      'Small tools that save real hours — booking, quoting, scheduling, and the back-office busywork.',
    to: '/services#custom-applications'
  }
]
</script>

<template>
  <div>
    <section class="relative h-[30vh] min-h-[220px] overflow-hidden bg-brand flex items-center justify-center">
      <h1 class="font-display font-bold text-white tracking-tight leading-none text-[min(28vw,54vh)]">
        Webango
      </h1>
    </section>

    <section class="max-w-6xl mx-auto px-6 py-20 sm:py-24">
      <p class="font-display font-semibold text-sm uppercase tracking-widest text-accent-dark">
        Hi, we're Webango
      </p>
      <h2 class="mt-3 font-display text-3xl sm:text-4xl font-bold tracking-tight text-zinc-900 max-w-3xl">
        A small web studio for businesses with front doors, not just homepages
      </h2>
      <div class="mt-8 max-w-3xl space-y-6 text-zinc-600">
        <p>
          Webango works with restaurants, repair shops, salons, contractors, and the
          neighborhood businesses that keep a town running. If your customers find you by
          driving past — or by searching for "near me" — we're the studio for you.
        </p>
        <p>
          You don't need a forty-page proposal or a retainer you'll never use. You need a
          website that loads fast, reads clearly, and turns nearby searchers into regulars.
          That is the only thing we build.
        </p>
        <p>
          Every site we ship is fast on a five-year-old phone and usable by every customer,
          including the ones using screen readers or zoomed-in text — because a customer who
          can't read your menu is a customer who never walks in. Tell us where your business
          hurts; we'll handle the rest in plain English.
        </p>
      </div>
    </section>

    <section class="max-w-6xl mx-auto px-6 pb-20 sm:pb-24">
      <h2 class="font-display text-3xl sm:text-4xl font-bold tracking-tight text-zinc-900">
        What we do
      </h2>
      <div class="mt-10 grid gap-8 md:grid-cols-3">
        <NuxtLink
          v-for="service in services"
          :key="service.title"
          :to="service.to"
          class="group block bg-zinc-50 rounded-2xl p-8 hover:bg-brand-tint transition-colors"
        >
          <h3 class="font-display text-2xl font-bold tracking-tight text-zinc-900">
            {{ service.title }}
          </h3>
          <p class="mt-4 text-zinc-600">{{ service.blurb }}</p>
          <span class="mt-6 inline-block font-display font-semibold text-brand-dark group-hover:underline">
            See details &rarr;
          </span>
        </NuxtLink>
      </div>
    </section>

    <section class="bg-zinc-50">
      <div class="max-w-6xl mx-auto px-6 py-20 sm:py-24">
        <p class="font-display font-semibold text-sm uppercase tracking-widest text-accent-dark">
          Featured case study
        </p>
        <CaseStudy
          class="mt-8"
          title="Rosa's Kitchen — a menu site that loads before the coffee pours"
          image="/images/case-web.svg"
          alt="Illustration of a fast, modern restaurant website in a browser window"
          :paragraphs="[
            'Rosa\u2019s Kitchen was sending customers to a PDF menu that took eleven seconds to load on a phone at the counter. Half of them gave up before they ever saw the lunch special.',
            'We rebuilt the site as one fast page: the menu reads like a menu, hours and directions are impossible to miss, and the whole thing weighs less than the PDF it replaced.',
            'The new site loads in under a second, and Rosa says the lunch rush now includes regulars who \u201cfound the specials online.\u201d'
          ]"
        />
      </div>
    </section>
  </div>
</template>
