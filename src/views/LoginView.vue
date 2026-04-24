<script setup>
import { ref } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { useAuthStore } from '@/store/auth'

const auth = useAuthStore()
const route = useRoute()
const router = useRouter()

const email = ref('')
const password = ref('')
const error = ref('')
const loading = ref(false)

async function onSubmit() {
  error.value = ''
  if (!email.value.trim() || !password.value) {
    error.value = 'Enter the email and password provided by the school.'
    return
  }
  loading.value = true
  try {
    await auth.signIn(email.value.trim(), password.value)
    const redirect = typeof route.query.redirect === 'string' ? route.query.redirect : null
    await router.replace(redirect && redirect.startsWith('/') ? redirect : { name: 'dashboard' })
  } catch (e) {
    error.value = e.message ?? 'Sign-in failed. Check your details.'
  } finally {
    loading.value = false
  }
}
</script>

<template>
  <div class="flex min-h-dvh flex-col justify-center bg-slate-100 px-4 py-8">
    <div class="mx-auto w-full max-w-sm">
      <div class="mb-8 text-center">
        <h1 class="text-xl font-semibold text-slate-900">
          PG HSS — Student Portal
        </h1>
        <p class="mt-1 text-sm text-slate-600">
          Sign in with your school email
        </p>
      </div>

      <form
        class="space-y-4 rounded-2xl border border-slate-200 bg-white p-5 shadow-sm"
        @submit.prevent="onSubmit"
      >
        <div>
          <label for="email" class="mb-1 block text-sm font-medium text-slate-700">Email</label>
          <input
            id="email"
            v-model="email"
            type="email"
            autocomplete="username"
            required
            class="w-full rounded-lg border border-slate-200 bg-white px-3 py-2.5 text-base text-slate-900 ring-blue-500/20 focus:border-blue-500 focus:outline-none focus:ring-2"
            placeholder="name@example.com"
          >
        </div>
        <div>
          <label for="password" class="mb-1 block text-sm font-medium text-slate-700">Password</label>
          <input
            id="password"
            v-model="password"
            type="password"
            autocomplete="current-password"
            required
            class="w-full rounded-lg border border-slate-200 bg-white px-3 py-2.5 text-base text-slate-900 focus:border-blue-500 focus:outline-none focus:ring-2 focus:ring-blue-500/20"
          >
        </div>

        <p v-if="error" class="text-sm text-red-600" role="alert">
          {{ error }}
        </p>

        <button
          type="submit"
          class="w-full rounded-lg bg-blue-600 py-2.5 text-sm font-semibold text-white active:bg-blue-700 disabled:opacity-50"
          :disabled="loading"
        >
          {{ loading ? 'Signing in…' : 'Sign in' }}
        </button>
      </form>

      <p class="mt-4 text-center text-xs text-slate-500">
        Student ID is linked to your account. Use the email issued by the school.
      </p>
    </div>
  </div>
</template>
