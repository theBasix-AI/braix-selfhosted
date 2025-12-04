<template>
  <div style="padding: 20px">
    <h1 style="color: red">Simple Test Page</h1>
    <p>If you can see this, Vue is working!</p>
    <p>Navigation items: {{ navigation.length }}</p>
  </div>
</template>

<script setup>
const navigation = ["item1", "item2", "item3"];
</script>
