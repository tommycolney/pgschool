<script setup>
import { onMounted, onUnmounted, ref } from 'vue'
import { supabase } from '@/services/supabase'

const notices = ref([])
const status = ref('loading')

let channel

async function fetchNotices() {
  const { data, error } = await supabase
    .from('notices')
    .select('id, title, body, created_at')
    .order('created_at', { ascending: false })
    .limit(20)

  if (error) {
    status.value = 'error'
    return
  }
  notices.value = data ?? []
  status.value = 'ok'
}

onMounted(() => {
  fetchNotices()
  channel = supabase
    .channel('notices_realtime')
    .on(
      'postgres_changes',
      { event: '*', schema: 'public', table: 'notices' },
      () => fetchNotices()
    )
    .subscribe()
})

onUnmounted(() => {
  if (channel) supabase.removeChannel(channel)
})
</script>

<template>
  <div class="space-y-3">
    <p v-if="status === 'error'" class="text-sm text-amber-800">
      Notices need the <code class="rounded bg-amber-100 px-1">notices</code> table in Supabase (or env not set).
    </p>
    <ul v-else-if="notices.length" class="space-y-2">
      <li
        v-for="n in notices"
        :key="n.id"
        class="rounded-xl border border-slate-200 bg-white p-3 shadow-sm"
      >
        <p class="font-medium text-slate-900">
          {{ n.title }}
        </p>
        <p class="mt-1 whitespace-pre-wrap text-sm text-slate-600">
          {{ n.body }}
        </p>
      </li>
    </ul>
    <p v-else class="text-sm text-slate-500">
      {{ status === 'loading' ? 'Loading…' : 'No notices yet.' }}
    </p>
  </div>
</template>
