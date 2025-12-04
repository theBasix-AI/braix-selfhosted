<script setup lang="ts">
// Use lazy: true to prevent hydration mismatch
const { data: entries } = await useAsyncData(
  "changelog",
  () => queryContent("/changelog").sort({ date: -1 }).find(),
  {
    default: () => [],
    lazy: true,
  }
);

// Format date for display
const formatDate = (dateString: string) => {
  if (!dateString) return "";
  const date = new Date(dateString);
  return date.toLocaleDateString("en-US", {
    year: "numeric",
    month: "long",
    day: "numeric",
  });
};

// Get badge color based on type
const getBadgeColor = (type: string) => {
  switch (type) {
    case "release":
      return "green";
    case "feature":
      return "blue";
    case "fix":
      return "orange";
    default:
      return "gray";
  }
};
</script>

<template>
  <div class="min-h-screen">
    <!-- Left Sidebar - Fixed Header with Gradient -->
    <div
      class="relative border-b border-gray-200 dark:border-gray-800 xl:border-b-0 xl:border-r xl:fixed xl:left-0 xl:top-0 xl:bottom-0 xl:h-screen xl:w-1/2 xl:overflow-hidden bg-gradient-to-br from-primary-50 to-primary-100 dark:from-gray-900 dark:to-gray-800 z-10"
    >
      <div class="absolute inset-0 overflow-hidden">
        <!-- Animated background elements -->
        <div
          class="absolute -right-1/2 top-1/2 -translate-y-1/2 rounded-full bg-primary-200 dark:bg-primary-900 blur-[300px] size-60 sm:size-100 opacity-50"
        />
      </div>

      <!-- Sidebar Content - Full Height -->
      <div
        class="relative h-full w-full flex flex-col items-center justify-center px-4 sm:px-6 lg:px-8"
      >
        <div class="max-w-2xl w-full text-center xl:text-left">
          <h1
            class="text-4xl sm:text-5xl lg:text-6xl font-bold text-gray-900 dark:text-white mb-4"
          >
            Changelog
          </h1>
          <p class="text-lg sm:text-xl text-gray-600 dark:text-gray-300">
            Release notes and version history for Basix Foundations products.
          </p>
        </div>
      </div>
    </div>

    <!-- Right Side - Scrollable Changelog Content -->
    <section
      class="xl:ml-[50%] px-4 sm:px-6 lg:px-8 xl:px-12 py-16 xl:py-24 min-h-screen"
    >
      <div v-if="!entries || entries.length === 0" class="text-center py-12">
        <p class="text-gray-500 dark:text-gray-400">
          No changelog entries found.
        </p>
      </div>

      <div v-else class="max-w-3xl mx-auto space-y-16">
        <!-- Version Entry -->
        <article
          v-for="(entry, index) in entries"
          :key="entry._id || index"
          class="relative"
        >
          <!-- Version Indicator Line -->
          <div
            v-if="index < entries.length - 1"
            class="absolute left-0 top-16 bottom-0 w-0.5 bg-gray-200 dark:bg-gray-800 -translate-x-1/2"
            :style="{ left: '1.5rem' }"
          />

          <!-- Version Card -->
          <div class="relative flex items-start gap-6">
            <!-- Version Badge/Indicator -->
            <div class="relative flex-shrink-0">
              <div
                class="w-12 h-12 rounded-full bg-white dark:bg-gray-800 border-2 border-primary-500 dark:border-primary-400 flex items-center justify-center shadow-lg"
              >
                <div
                  class="w-3 h-3 rounded-full bg-primary-500 dark:bg-primary-400"
                />
              </div>
            </div>

            <!-- Content -->
            <div class="flex-1 min-w-0 pt-2">
              <!-- Header -->
              <div class="flex items-center gap-4 mb-4 flex-wrap">
                <h2 class="text-3xl font-bold text-gray-900 dark:text-white">
                  {{ entry.title || `Version ${entry.version}` }}
                </h2>
                <UBadge
                  v-if="entry.type"
                  :color="getBadgeColor(entry.type)"
                  variant="subtle"
                  size="lg"
                >
                  {{ entry.type }}
                </UBadge>
                <span
                  v-if="entry.date"
                  class="text-sm text-gray-500 dark:text-gray-400 font-mono"
                >
                  {{ formatDate(entry.date) }}
                </span>
              </div>

              <!-- Version Number (if different from title) -->
              <div
                v-if="
                  entry.version &&
                  entry.title &&
                  entry.title !== `Version ${entry.version}`
                "
                class="mb-4"
              >
                <span
                  class="text-sm text-gray-500 dark:text-gray-400 font-mono"
                >
                  v{{ entry.version }}
                </span>
              </div>

              <!-- Content Body -->
              <div class="prose prose-slate dark:prose-invert max-w-none">
                <ContentRenderer :value="entry" />
              </div>
            </div>
          </div>
        </article>
      </div>
    </section>
  </div>
</template>
