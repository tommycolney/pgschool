<script setup>
// Wire to: supabase.from('fee_installments') with RLS
</script>

<template>
  <div class="overflow-hidden rounded-xl border border-slate-200 bg-white shadow-sm">
    <table class="w-full min-w-0 text-left text-sm">
      <thead>
        <tr class="border-b border-slate-200 bg-slate-50 text-slate-600">
          <th class="px-3 py-2 font-medium">Item</th>
          <th class="px-3 py-2 font-medium">Amount</th>
          <th class="px-3 py-2 font-medium">Status</th>
        </tr>
      </thead>
      <tbody class="text-slate-800">
        <tr class="border-b border-slate-100">
          <td class="px-3 py-2.5" colspan="3">
            Connect Supabase to show fee rows (sample layout only).
          </td>
        </tr>
      </tbody>
    </table>
  </div>
</template>
