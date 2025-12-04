<script setup lang="ts">
const route = useRoute();

// Supported UI languages (URLs will use /en, /fa, /ar prefixes)
const languages = [
  { code: "en", name: "English", flag: "🇺🇸" },
  { code: "fa", name: "فارسی", flag: "🇮🇷" },
  { code: "ar", name: "العربية", flag: "🇸🇦" },
] as const;

// Helper to strip language prefix from a path (e.g. /fa/braix → /braix)
const stripLangPrefix = (path: string): string => {
  return path.replace(/^\/(en|fa|ar)(?=\/|$)/, "") || "/";
};

// Current selected language based on first path segment
const currentLanguage = computed(() => {
  const firstSegment = route.path.split("/").filter(Boolean)[0];
  const found = languages.find((lang) => lang.code === firstSegment);
  return found || languages[0]; // default: en
});

// Switch language while keeping current logical page
const switchLanguage = (langCode: string) => {
  const cleanPath = stripLangPrefix(route.path);

  // English is default without prefix
  if (langCode === "en") {
    navigateTo(cleanPath);
  } else {
    // Ensure single leading slash
    const targetPath = cleanPath.startsWith("/")
      ? `/${langCode}${cleanPath}`
      : `/${langCode}/${cleanPath}`;
    navigateTo(targetPath);
  }
};

// Get all content for navigation tree (content paths do NOT include language)
const { data: navigation } = await useAsyncData(
  "docs-navigation-tree",
  () =>
    queryContent()
      .where({
        _path: { $nin: ["/changelog", "/", "/README", "/url-list"] },
      })
      .only(["title", "_path", "description", "navOrder"])
      .sort({ navOrder: 1, _path: 1 })
      .find(),
  {
    default: () => [],
    lazy: false, // Don't use lazy - we need navigation on SSR
    server: true,
  }
);

// Build navigation tree structure
const navTree = computed(() => {
  if (!navigation.value) return [];

  const tree: any = {};

  navigation.value.forEach((item: any) => {
    const parts = item._path.split("/").filter(Boolean);
    const section = parts[0];

    if (!tree[section]) {
      // Find overview or first item for this section
      const sectionItems = navigation.value.filter((navItem: any) => {
        const navParts = navItem._path.split("/").filter(Boolean);
        return navParts[0] === section && navParts.length > 1;
      });

      // Prefer overview.md
      let defaultPath = `/${section}`;
      const overviewItem = sectionItems.find((navItem: any) =>
        navItem._path?.includes("/overview")
      );
      if (overviewItem?._path) {
        defaultPath = overviewItem._path;
      } else if (sectionItems.length > 0 && sectionItems[0]?._path) {
        defaultPath = sectionItems[0]._path;
      }

      tree[section] = {
        title:
          section.charAt(0).toUpperCase() + section.slice(1).replace(/-/g, " "),
        path: defaultPath, // Use overview or first item instead of section path
        items: [],
      };
    }

    if (parts.length > 1) {
      tree[section].items.push({
        title: item.title || parts[parts.length - 1],
        path: item._path,
        description: item.description,
      });
    }
  });

  return Object.values(tree);
});

// Check if a path is active (compare without language prefix)
const isActive = (path: string) => {
  const currentClean = stripLangPrefix(route.path);
  const targetClean = stripLangPrefix(path);
  return (
    currentClean === targetClean || currentClean.startsWith(targetClean + "/")
  );
};

// Get breadcrumb (built from logical path without language)
const breadcrumbs = computed(() => {
  const cleanPath = stripLangPrefix(route.path);
  const parts = cleanPath.split("/").filter(Boolean);
  const crumbs = [{ title: "Home", path: "/" }];

  let currentPath = "";
  parts.forEach((part) => {
    currentPath += `/${part}`;
    const navItem = navigation.value?.find(
      (item: any) => item._path === currentPath
    );
    crumbs.push({
      title:
        navItem?.title ||
        part.charAt(0).toUpperCase() + part.slice(1).replace(/-/g, " "),
      path: currentPath,
    });
  });

  return crumbs;
});
</script>

<template>
  <div class="min-h-screen bg-gray-50 dark:bg-gray-900">
    <!-- Header -->
    <header
      class="sticky top-0 z-50 border-b border-gray-200 dark:border-gray-800 bg-white dark:bg-gray-900"
    >
      <div class="container mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex items-center justify-between h-16">
          <!-- Logo -->
          <NuxtLink to="/" class="flex items-center space-x-2">
            <span class="text-xl font-bold text-gray-900 dark:text-white">
              Basix Docs
            </span>
          </NuxtLink>

          <!-- Search (placeholder) -->
          <div
            class="hidden md:flex items-center space-x-4 flex-1 max-w-md mx-8"
          >
            <div class="relative w-full">
              <input
                type="text"
                placeholder="Search documentation..."
                class="w-full px-4 py-2 border border-gray-300 dark:border-gray-700 rounded-lg bg-white dark:bg-gray-800 text-gray-900 dark:text-white placeholder-gray-500 dark:placeholder-gray-400 focus:outline-none focus:ring-2 focus:ring-primary-500"
              />
              <span class="absolute right-3 top-2.5 text-gray-400 text-sm"
                >⌘K</span
              >
            </div>
          </div>

          <!-- Right side: Language selector + Dark mode toggle -->
          <div class="flex items-center space-x-3">
            <!-- Language select -->
            <USelectMenu
              :model-value="currentLanguage.code"
              :options="languages"
              option-attribute="name"
              value-attribute="code"
              @update:model-value="switchLanguage"
              class="min-w-[120px]"
            >
              <template #label>
                <span class="flex items-center space-x-2">
                  <span>{{ currentLanguage.flag }}</span>
                  <span class="hidden sm:inline">
                    {{ currentLanguage.name }}
                  </span>
                </span>
              </template>

              <template #option="{ option }">
                <span class="flex items-center space-x-2">
                  <span>{{ option.flag }}</span>
                  <span>{{ option.name }}</span>
                </span>
              </template>
            </USelectMenu>

            <!-- Dark mode toggle -->
            <UColorModeButton />
          </div>
        </div>
      </div>
    </header>

    <div class="flex">
      <!-- Left Sidebar - Navigation Tree -->
      <aside
        class="hidden lg:block w-64 border-r border-gray-200 dark:border-gray-800 bg-white dark:bg-gray-900"
      >
        <div class="sticky top-16 h-[calc(100vh-4rem)] overflow-y-auto p-4">
          <nav v-if="navTree && navTree.length > 0" class="space-y-1">
            <div
              v-for="section in (navTree as any[])"
              :key="(section as any).path"
              class="mb-6"
            >
              <!-- Section title - clickable link to overview -->
              <NuxtLink
                :to="(section as any).path"
                :class="[
                  'block px-3 py-2 rounded-md text-sm font-medium transition-colors',
                  isActive((section as any).path)
                    ? 'bg-primary-50 dark:bg-primary-900/20 text-primary-700 dark:text-primary-300'
                    : 'text-gray-700 dark:text-gray-300 hover:bg-gray-100 dark:hover:bg-gray-800',
                ]"
              >
                {{ (section as any).title }}
              </NuxtLink>

              <!-- Section items - clickable links -->
              <div
                v-if="(section as any).items && (section as any).items.length > 0"
                class="mt-1 ml-4 space-y-1"
              >
                <NuxtLink
                  v-for="item in (section as any).items"
                  :key="item.path"
                  :to="item.path"
                  :class="[
                    'block px-3 py-1.5 rounded-md text-sm transition-colors',
                    isActive(item.path)
                      ? 'bg-primary-50 dark:bg-primary-900/20 text-primary-700 dark:text-primary-300 font-medium'
                      : 'text-gray-600 dark:text-gray-400 hover:bg-gray-100 dark:hover:bg-gray-800 hover:text-gray-900 dark:hover:text-gray-100',
                  ]"
                >
                  {{ item.title }}
                </NuxtLink>
              </div>
            </div>
          </nav>
          <div v-else class="text-sm text-gray-500 dark:text-gray-400">
            Loading navigation...
          </div>
        </div>
      </aside>

      <!-- Main Content Area -->
      <main class="flex-1 min-w-0">
        <!-- Breadcrumb -->
        <div
          class="border-b border-gray-200 dark:border-gray-800 bg-white dark:bg-gray-900"
        >
          <div class="container mx-auto px-4 sm:px-6 lg:px-8 py-3">
            <nav class="flex items-center space-x-2 text-sm">
              <template v-for="(crumb, index) in breadcrumbs" :key="crumb.path">
                <NuxtLink
                  :to="crumb.path"
                  :class="[
                    'hover:text-primary-600 dark:hover:text-primary-400 transition-colors',
                    index === breadcrumbs.length - 1
                      ? 'text-gray-900 dark:text-white font-medium'
                      : 'text-gray-500 dark:text-gray-400',
                  ]"
                >
                  {{ crumb.title }}
                </NuxtLink>
                <span
                  v-if="index < breadcrumbs.length - 1"
                  class="text-gray-400 dark:text-gray-600"
                >
                  /
                </span>
              </template>
            </nav>
          </div>
        </div>

        <!-- Page Content -->
        <div class="container mx-auto px-4 sm:px-6 lg:px-8 py-8">
          <slot />
        </div>
      </main>
    </div>
  </div>
</template>
