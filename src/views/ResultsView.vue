<script setup>
// RLS: only rows where student_id matches the logged-in profile
</script>

<template>
  <div class="space-y-2">
    <p class="text-sm text-slate-600">
      Exam marks are private per student. Query <code class="rounded bg-slate-200 px-1">exam_results</code> with RLS in Supabase.
    </p>
    <div class="rounded-xl border border-slate-200 bg-white p-4 text-sm text-slate-500">
      No results to show until the backend is connected.
    </div>
  </div>
</template>
