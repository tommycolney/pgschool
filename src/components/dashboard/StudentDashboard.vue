<script setup>
import { computed } from 'vue'
import { useRouter } from 'vue-router'
import { useAuthStore } from '@/store/auth'

const props = defineProps({
  /** e.g. from profiles + academic metadata once wired to Supabase */
  displayName: { type: String, default: 'Student' },
  className: { type: String, default: '' },
  /** Placeholder for upcoming / overdue counts */
  openAssignments: { type: Number, default: 0 },
  pendingFees: { type: Number, default: 0 },
})

const auth = useAuthStore()
const router = useRouter()

const emailShort = computed(() => {
  const e = auth.user?.email
  if (!e) return ''
  return e.length > 28 ? `${e.slice(0, 26)}…` : e
})

const quickLinks = computed(() => [
  {
    label: 'Assignments & notes',
    sub: 'Download materials',
    to: { name: 'assignments' },
  },
  {
    label: 'Fee status',
    sub: props.pendingFees > 0 ? `${props.pendingFees} pending` : 'All clear',
    to: { name: 'fees' },
  },
  {
    label: 'Notice board',
    sub: 'School announcements',
    to: { name: 'notices' },
  },
  {
    label: 'Exam results',
    sub: 'View your marks',
    to: { name: 'results' },
  },
])
</script>

<template>
  <section class="space-y-6">
    <div class="rounded-2xl border border-slate-200 bg-white p-4 shadow-sm sm:p-5">
      <p class="text-xs font-medium uppercase tracking-wide text-slate-500">
        Welcome back
      </p>
      <h1 class="mt-1 text-2xl font-semibold text-slate-900">
        {{ displayName }}
      </h1>
      <p v-if="className" class="mt-0.5 text-sm text-slate-600">
        {{ className }}
      </p>
      <p v-if="emailShort" class="mt-2 text-sm text-slate-500">
        {{ emailShort }}
      </p>
    </div>

    <div class="grid grid-cols-2 gap-3 sm:grid-cols-2">
      <button
        type="button"
        class="flex flex-col rounded-xl border border-slate-200 bg-white p-3 text-left shadow-sm active:bg-slate-50 sm:p-4"
        @click="router.push({ name: 'assignments' })"
      >
        <span class="text-2xl font-semibold text-slate-900">{{ openAssignments }}</span>
        <span class="text-xs text-slate-500">Open items</span>
      </button>
      <button
        type="button"
        class="flex flex-col rounded-xl border border-slate-200 bg-white p-3 text-left shadow-sm active:bg-slate-50 sm:p-4"
        @click="router.push({ name: 'fees' })"
      >
        <span class="text-2xl font-semibold" :class="pendingFees > 0 ? 'text-amber-600' : 'text-emerald-600'">
          {{ pendingFees }}
        </span>
        <span class="text-xs text-slate-500">Pending fees</span>
      </button>
    </div>

    <div>
      <h2 class="mb-2 text-sm font-semibold text-slate-800">
        Modules
      </h2>
      <ul class="space-y-2">
        <li v-for="item in quickLinks" :key="item.label">
          <router-link
            :to="item.to"
            class="flex items-center justify-between gap-3 rounded-xl border border-slate-200 bg-white px-4 py-3 text-left shadow-sm active:bg-slate-50"
          >
            <div class="min-w-0">
              <p class="font-medium text-slate-900">{{ item.label }}</p>
              <p class="text-xs text-slate-500">{{ item.sub }}</p>
            </div>
            <span class="shrink-0 text-slate-400" aria-hidden="true">›</span>
          </router-link>
        </li>
      </ul>
    </div>
  </section>
</template>
