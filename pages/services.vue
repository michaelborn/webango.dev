<script setup lang="ts">
useSeoMeta({
  title: 'Services — Webango',
  description:
    'Web development, accessibility, and custom applications for local businesses. Plain-language work, fair pricing, and a free 15-minute chat to start.'
})

const webPoints = [
  'Fast, mobile-first builds that load in under a second',
  'Local SEO basics baked in — Google Business Profile, hours, directions',
  'Menus, booking links, and service pages that stay current',
  'Training so your team can make small updates without calling anyone'
]

const accessibilityPoints = [
  'Full audits against WCAG 2.2 AA, written in plain language',
  'Color contrast, keyboard navigation, and screen-reader fixes',
  'Captions and transcripts for your video content',
  'Documentation you can show auditors and clients with confidence'
]

const appPoints = [
  'Booking and scheduling tools that fill your calendar, not your inbox',
  'Quoting and estimating calculators for trade businesses',
  'Inventory and job-tracking dashboards for the back office',
  'Integrations with the software you already use'
]
</script>

<template>
  <div>
    <PageBanner
      title="Services"
      subtitle="Websites, accessibility, and custom tools for local businesses — plain-language work, fair pricing, no jargon."
    />

    <section class="max-w-6xl mx-auto px-6 py-16 sm:py-20">
      <p class="text-zinc-600 max-w-3xl">
        Three ways we help local businesses win online. Every engagement starts with a
        free 15-minute conversation — no pressure, no obligation, and no technical
        vocabulary unless you ask for it.
      </p>
    </section>

    <section id="web-development" class="bg-white border-t border-zinc-200">
      <div class="max-w-6xl mx-auto px-6 py-20 sm:py-24">
        <p class="font-display font-semibold text-sm uppercase tracking-widest text-accent-dark">
          01 — Web development
        </p>
        <h2 class="mt-3 font-display text-3xl sm:text-4xl font-bold tracking-tight text-zinc-900">
          Websites that load fast and read like a human wrote them
        </h2>
        <p class="mt-6 text-zinc-600 max-w-3xl">
          Your website is often the first handshake. Ours load instantly on the phones
          your customers actually carry, answer the questions they came with — hours,
          menu, price, directions — and make the next step one tap away.
        </p>
        <ul class="mt-8 grid gap-4 sm:grid-cols-2 max-w-3xl">
          <li v-for="point in webPoints" :key="point" class="flex gap-3 items-start">
            <svg class="h-5 w-5 mt-0.5 shrink-0" viewBox="0 0 20 20" fill="none" aria-hidden="true">
              <circle cx="10" cy="10" r="9" fill="#EBFBEE" />
              <path d="M6 10.5 L9 13 L14 7.5" stroke="#2F9E44" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round" />
            </svg>
            <span class="text-zinc-700">{{ point }}</span>
          </li>
        </ul>
        <CaseStudy
          class="mt-14"
          title="Case study: Rosa's Kitchen — a menu site that loads before the coffee pours"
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

    <section id="accessibility" class="bg-accent-tint border-t border-zinc-200">
      <div class="max-w-6xl mx-auto px-6 py-20 sm:py-24">
        <p class="font-display font-semibold text-sm uppercase tracking-widest text-accent-dark">
          02 — Accessibility
        </p>
        <h2 class="mt-3 font-display text-3xl sm:text-4xl font-bold tracking-tight text-zinc-900">
          A site every customer can use
        </h2>
        <p class="mt-6 text-zinc-600 max-w-3xl">
          Roughly one in four adults lives with a disability that affects how they use the
          web — low vision, shaky hands, screen readers, loud environments. Accessibility
          isn't a compliance checkbox; it's the fraction of your customer base you're
          currently turning away.
        </p>
        <ul class="mt-8 grid gap-4 sm:grid-cols-2 max-w-3xl">
          <li v-for="point in accessibilityPoints" :key="point" class="flex gap-3 items-start">
            <svg class="h-5 w-5 mt-0.5 shrink-0" viewBox="0 0 20 20" fill="none" aria-hidden="true">
              <circle cx="10" cy="10" r="9" fill="#FFFFFF" />
              <path d="M6 10.5 L9 13 L14 7.5" stroke="#2F9E44" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round" />
            </svg>
            <span class="text-zinc-700">{{ point }}</span>
          </li>
        </ul>
        <CaseStudy
          class="mt-14"
          flip
          title="Case study: Northside Auto — a site every customer can use"
          image="/images/case-accessibility.svg"
          alt="Illustration of an accessibility audit with a person icon and contrast checks"
          :paragraphs="[
            'Northside Auto\u2019s parts-ordering form had gray text on a gray background, and the booking calendar could not be used without a mouse. Plenty of long-time customers were quietly giving up.',
            'We ran a WCAG audit, rewrote the form\u2019s labels and focus states, fixed contrast across the site, and made the whole booking flow keyboard-friendly — without changing how it looked.',
            'The owner\u2019s daughter, who uses a screen reader, booked her own appointment for the first time. Two weeks later, Northside asked us to audit their supplier portal next.'
          ]"
        />
      </div>
    </section>

    <section id="custom-applications" class="bg-brand-tint border-t border-zinc-200">
      <div class="max-w-6xl mx-auto px-6 py-20 sm:py-24">
        <p class="font-display font-semibold text-sm uppercase tracking-widest text-accent-dark">
          03 — Custom applications
        </p>
        <h2 class="mt-3 font-display text-3xl sm:text-4xl font-bold tracking-tight text-zinc-900">
          Small tools that save real hours
        </h2>
        <p class="mt-6 text-zinc-600 max-w-3xl">
          Off-the-shelf software almost fits — and "almost" is where your evenings go.
          When the spreadsheet is straining, we build lightweight tools shaped exactly
          around how your business already works.
        </p>
        <ul class="mt-8 grid gap-4 sm:grid-cols-2 max-w-3xl">
          <li v-for="point in appPoints" :key="point" class="flex gap-3 items-start">
            <svg class="h-5 w-5 mt-0.5 shrink-0" viewBox="0 0 20 20" fill="none" aria-hidden="true">
              <circle cx="10" cy="10" r="9" fill="#FFFFFF" />
              <path d="M6 10.5 L9 13 L14 7.5" stroke="#2F9E44" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round" />
            </svg>
            <span class="text-zinc-700">{{ point }}</span>
          </li>
        </ul>
        <CaseStudy
          class="mt-14"
          title="Case study: Ridgeline Plumbing — a booking tool that fills the calendar"
          image="/images/case-app.svg"
          alt="Illustration of a custom scheduling app on a phone"
          :paragraphs="[
            'Ridgeline Plumbing was running eleven jobs a day through text messages and a spiral notebook. Bookings slipped through the cracks at least twice a week.',
            'We built a lightweight scheduling tool: customers book from the website, the crew sees the day\u2019s jobs on a phone, and every estimate is saved and searchable.',
            'Missed bookings dropped to zero, the office saves about six hours a week, and the spiral notebook finally retired.'
          ]"
        />
      </div>
    </section>

    <section class="bg-white border-t border-zinc-200">
      <div class="max-w-6xl mx-auto px-6 py-20 text-center">
        <h2 class="font-display text-3xl font-bold tracking-tight text-zinc-900">
          Not sure which of these you need?
        </h2>
        <p class="mt-4 text-zinc-600 max-w-xl mx-auto">
          That's what the free 15-minute chat is for. Describe the problem; we'll point
          you at the right service — or tell you honestly if you don't need us yet.
        </p>
        <NuxtLink
          to="/contact"
          class="mt-8 inline-block bg-brand text-white font-display font-bold text-xl px-8 py-4 rounded-xl hover:bg-brand-dark transition-colors"
        >
          Start the conversation
        </NuxtLink>
      </div>
    </section>
  </div>
</template>
