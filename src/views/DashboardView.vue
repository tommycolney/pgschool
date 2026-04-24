<script setup>
import StudentDashboard from '@/components/dashboard/StudentDashboard.vue'
</script>

<template>
  <StudentDashboard
    display-name="Student"
    :open-assignments="0"
    :pending-fees="0"
  />
</template>
