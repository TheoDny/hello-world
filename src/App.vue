<script setup lang="ts">
const testMessage = import.meta.env.VITE_TEST_MESSAGE
</script>

<template>
  <div class="hello-world">
    <h1>Hello World</h1>
    <p class="subtitle">Welcome to your application.</p>
    <p class="env-value">
      <span class="env-label">VITE_TEST_MESSAGE</span>
      {{ testMessage }}
    </p>
  </div>
</template>

<style scoped>
.hello-world {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  min-height: 60vh;
  text-align: center;
  gap: 0.75rem;
}

h1 {
  font-size: 3rem;
  font-weight: 600;
  color: var(--color-heading);
  margin: 0;
}

.subtitle {
  font-size: 1.125rem;
  color: var(--color-text);
  margin: 0;
}

.env-value {
  margin: 1rem 0 0;
  padding: 0.75rem 1rem;
  font-family: ui-monospace, monospace;
  font-size: 0.9rem;
  color: var(--color-text);
  background: var(--color-background-mute);
  border-radius: 8px;
}

.env-label {
  display: block;
  font-size: 0.75rem;
  text-transform: uppercase;
  letter-spacing: 0.04em;
  opacity: 0.7;
  margin-bottom: 0.25rem;
}
</style>