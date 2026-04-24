<script setup>
// Wire to: supabase.from('assignments').select() with RLS for auth.uid() → student_id
</script>

<template>
  <div class="space-y-2">
    <p class="text-sm text-slate-600">
      Class materials and due dates will load here from Supabase Storage + table rows.
    </p>
    <ul class="rounded-xl border border-dashed border-slate-200 bg-white p-4 text-sm text-slate-500">
      <li>No assignments loaded yet (connect your project and seed data).</li>
    </ul>
  </div>
</template>
