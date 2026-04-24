<script setup>
import { computed } from 'vue'
import { RouterLink, RouterView, useRoute } from 'vue-router'
import { useAuthStore } from '@/store/auth'

const auth = useAuthStore()
const route = useRoute()

const nav = [
  { to: { name: 'dashboard' }, label: 'Home', short: 'Home' },
  { to: { name: 'assignments' }, label: 'Assignments', short: 'Work' },
  { to: { name: 'fees' }, label: 'Fees', short: 'Fees' },
  { to: { name: 'notices' }, label: 'Notices', short: 'News' },
  { to: { name: 'results' }, label: 'Results', short: 'Marks' },
]

const currentTitle = computed(() => route.meta.title ?? 'Portal')
</script>

<template>
  <div class="min-h-dvh flex flex-col bg-slate-50">
    <header
      class="sticky top-0 z-20 border-b border-slate-200/80 bg-white/95 backdrop-blur supports-[backdrop-filter]:bg-white/80"
    >
      <div class="mx-auto flex max-w-lg items-center justify-between gap-3 px-4 py-3 sm:max-w-3xl">
        <div class="min-w-0">
          <p class="truncate text-sm font-semibold text-slate-900">
            {{ currentTitle }}
          </p>
          <p v-if="auth.user?.email" class="truncate text-xs text-slate-500">
            {{ auth.user.email }}
          </p>
        </div>
        <button
          type="button"
          class="shrink-0 rounded-lg border border-slate-200 bg-white px-3 py-1.5 text-sm font-medium text-slate-700 active:bg-slate-50"
          @click="auth.signOut()"
        >
          Sign out
        </button>
      </div>
    </header>

    <main class="mx-auto w-full max-w-lg flex-1 px-4 py-4 sm:max-w-3xl sm:py-6">
      <RouterView />
    </main>

    <nav
      class="safe-pb sticky bottom-0 z-20 border-t border-slate-200 bg-white/95 pb-[max(0.5rem,env(safe-area-inset-bottom))] pt-1 backdrop-blur supports-[backdrop-filter]:bg-white/80"
      aria-label="Primary"
    >
      <ul class="mx-auto flex max-w-lg justify-between gap-1 px-2 sm:max-w-3xl">
        <li v-for="item in nav" :key="item.label" class="min-w-0 flex-1">
          <RouterLink
            v-slot="{ isActive, navigate, href }"
            :to="item.to"
            custom
          >
            <a
              :href="href"
              class="flex flex-col items-center gap-0.5 rounded-lg px-1 py-2 text-center text-xs font-medium transition-colors"
              :class="isActive ? 'text-blue-600' : 'text-slate-500 active:text-slate-800'"
              @click="navigate"
            >
              <span class="truncate" :title="item.label">{{ item.short }}</span>
            </a>
          </RouterLink>
        </li>
      </ul>
    </nav>
  </div>
</template>

<style scoped>
.safe-pb {
  padding-bottom: max(0.5rem, env(safe-area-inset-bottom));
}
</style>
