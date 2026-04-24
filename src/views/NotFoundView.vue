<script setup>
import { useRouter } from 'vue-router'

const router = useRouter()
</script>

<template>
  <div class="mx-auto max-w-sm px-4 py-20 text-center">
    <h1 class="text-2xl font-semibold text-slate-900">
      Page not found
    </h1>
    <p class="mt-2 text-slate-600">
      That link is invalid or the page was moved.
    </p>
    <button
      type="button"
      class="mt-6 rounded-lg bg-blue-600 px-4 py-2 text-sm font-medium text-white"
      @click="router.push({ name: 'dashboard' })"
    >
      Go to dashboard
    </button>
  </div>
</template>
