<script setup lang="ts">
// Define page meta - this is the root page (index.vue automatically maps to "/")
definePageMeta({
  layout: "docs",
});

// Ensure navigation is static to prevent hydration mismatch

const navigation = [
  {
    title: "Get Started",
    items: [
      { title: "Overview", to: "/get-started/overview" },
      { title: "Quick Start", to: "/get-started/quick-start" },
      { title: "New Administrator Guide", to: "/get-started/new-admin-guide" },
    ],
  },
  {
    title: "Installation",
    items: [
      { title: "System Requirements", to: "/installation/system-requirements" },
      { title: "Installation Guide", to: "/installation/installation-guide" },
      { title: "Docker Deployment", to: "/installation/docker-deployment" },
    ],
  },
  {
    title: "License Portal",
    items: [
      { title: "Overview", to: "/license-portal/overview" },
      { title: "User Management", to: "/license-portal/user-management" },
      { title: "License Management", to: "/license-portal/license-management" },
      { title: "Marketplace", to: "/license-portal/marketplace" },
    ],
  },
  {
    title: "Braix",
    items: [
      { title: "Overview", to: "/braix/overview" },
      { title: "Dashboard Guide", to: "/braix/dashboard-guide" },
      { title: "Connectors", to: "/braix/connectors" },
      { title: "Plugins", to: "/braix/plugins" },
    ],
  },
  {
    title: "theThinx",
    items: [
      { title: "Overview", to: "/thethinx/overview" },
      { title: "AI Providers", to: "/thethinx/ai-providers" },
      { title: "Query Routing", to: "/thethinx/query-routing" },
    ],
  },
  {
    title: "Security",
    items: [
      { title: "Security Overview", to: "/security/security-overview" },
      { title: "Hardening Guide", to: "/security/hardening-guide" },
    ],
  },
  {
    title: "Operations",
    items: [
      { title: "Monitoring", to: "/operations/monitoring" },
      { title: "Backup & Restore", to: "/operations/backup-restore" },
    ],
  },
];
</script>

<template>
  <UPage>
    <UPageHeader
      title="Basix Foundations Documentation"
      description="Complete documentation for License Portal, Braix, and theThinx. Installation, configuration, and usage guides."
    />
    <UPageBody>
      <div class="container mx-auto px-4 py-8">
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
          <div
            v-for="section in navigation"
            :key="section.title"
            class="bg-white dark:bg-gray-800 rounded-lg shadow-md p-6 hover:shadow-lg transition-shadow"
          >
            <h3
              class="text-lg font-semibold text-gray-900 dark:text-white mb-4"
            >
              {{ section.title }}
            </h3>
            <div class="space-y-2">
              <NuxtLink
                v-for="item in section.items"
                :key="item.to"
                :to="item.to"
                class="block text-sm text-gray-600 hover:text-blue-600 dark:text-gray-400 dark:hover:text-blue-400"
              >
                {{ item.title }}
              </NuxtLink>
            </div>
          </div>
        </div>

        <div class="mt-12">
          <h2 class="text-2xl font-bold mb-4 text-gray-900 dark:text-white">
            Quick Links
          </h2>
          <div class="flex flex-wrap gap-4">
            <NuxtLink
              to="/get-started/quick-start"
              class="px-4 py-2 bg-blue-600 text-white rounded-md hover:bg-blue-700 transition-colors"
            >
              Quick Start
            </NuxtLink>
            <NuxtLink
              to="/installation/installation-guide"
              class="px-4 py-2 border border-gray-300 dark:border-gray-600 text-gray-700 dark:text-gray-300 rounded-md hover:bg-gray-100 dark:hover:bg-gray-800 transition-colors"
            >
              Installation Guide
            </NuxtLink>
            <NuxtLink
              to="/changelog"
              class="px-4 py-2 border border-gray-300 dark:border-gray-600 text-gray-700 dark:text-gray-300 rounded-md hover:bg-gray-100 dark:hover:bg-gray-800 transition-colors"
            >
              Changelog
            </NuxtLink>
            <NuxtLink
              to="/faq/general"
              class="px-4 py-2 border border-gray-300 dark:border-gray-600 text-gray-700 dark:text-gray-300 rounded-md hover:bg-gray-100 dark:hover:bg-gray-800 transition-colors"
            >
              FAQ
            </NuxtLink>
          </div>
        </div>
      </div>
    </UPageBody>
  </UPage>
</template>
