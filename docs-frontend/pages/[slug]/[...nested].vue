<script setup lang="ts">
const route = useRoute();
const nuxtApp = useNuxtApp();

// Helper to strip language prefix from a path (e.g. /fa/braix → /braix)
const stripLangPrefix = (path: string): string => {
  return path.replace(/^\/(en|fa|ar)(?=\/|$)/, "") || "/";
};

// Use docs layout
definePageMeta({
  layout: "docs",
});

// Normalize path - remove leading/trailing slashes and handle nested paths
const contentPath = computed(() => {
  let path = route.path;
  // Remove leading slash
  if (path.startsWith("/")) {
    path = path.slice(1);
  }
  // Remove trailing slash (except root)
  if (path.endsWith("/") && path.length > 1) {
    path = path.slice(0, -1);
  }
  // Add leading slash for queryContent
  return path ? `/${path}` : "/";
});

// Function to find page content - improved with better error handling
const findPageContent = async () => {
  // Work with logical path without language prefix
  const currentPath = stripLangPrefix(route.path);
  
  if (import.meta.dev) {
    console.log("[findPageContent] Looking for:", currentPath);
  }

  // Normalize path
  const normalizedPath = currentPath.replace(/^\//, "").replace(/\/$/, "");
  
  // Try direct query first (most common and fastest case)
  try {
    const result = await queryContent(normalizedPath).findOne();
    if (result && result._path) {
      if (import.meta.dev) {
        console.log("[findPageContent] Found via direct query:", result._path);
      }
      return result;
    }
  } catch (e) {
    if (import.meta.dev) {
      console.log("[findPageContent] Direct query failed, trying fallback");
    }
  }

  // Try with leading slash
  try {
    const result = await queryContent(`/${normalizedPath}`).findOne();
    if (result && result._path) {
      if (import.meta.dev) {
        console.log("[findPageContent] Found via query with slash:", result._path);
      }
      return result;
    }
  } catch (e) {
    // Continue
  }

  // Fallback: get all content and search
  try {
    const allContent = await queryContent().find();
    
    if (import.meta.dev) {
      console.log("[findPageContent] Total content items:", allContent.length);
      console.log("[findPageContent] Sample paths:", allContent.slice(0, 5).map((item: any) => item._path));
    }

    // Try exact match first
    let matched = allContent.find((item: any) => {
      const itemPath = item._path || "";
      return itemPath === currentPath || itemPath === `/${normalizedPath}` || itemPath === normalizedPath;
    });
    if (matched) {
      if (import.meta.dev) {
        console.log("[findPageContent] Found via exact match:", matched._path);
      }
      return matched;
    }

    // Try path matching (for nested routes like /braix/connectors/clarity-connector)
    const pathParts = normalizedPath.split("/").filter(Boolean);
    if (pathParts.length > 0) {
      matched = allContent.find((item: any) => {
        const itemPath = item._path || "";
        const itemParts = itemPath.replace(/^\//, "").split("/").filter(Boolean);
        // Match if all parts match exactly
        if (pathParts.length !== itemParts.length) return false;
        return pathParts.every((part, index) => itemParts[index] === part);
      });
      if (matched) {
        if (import.meta.dev) {
          console.log("[findPageContent] Found via path matching:", matched._path);
        }
        return matched;
      }
    }

    if (import.meta.dev) {
      console.warn("[findPageContent] Content not found for:", currentPath);
      console.log("[findPageContent] Available paths:", allContent.map((item: any) => item._path).slice(0, 30));
    }
  } catch (e) {
    if (import.meta.dev) {
      console.error("[findPageContent] Error fetching content:", e);
    }
  }

  return null;
};

// Use useAsyncData - ensure it works on both server and client
const {
  data: page,
  error,
  pending,
  refresh,
} = await useAsyncData(`content-${route.path}`, findPageContent, {
  default: () => null,
  lazy: false, // Don't use lazy - we need content on SSR
  server: true,
  client: true, // Also allow client-side fetching
});

// Watch route changes and refetch
watch(
  () => route.path,
  async () => {
    await refresh();
  }
);

// Extract headings for TOC
const headings = computed(() => {
  if (!page.value || !page.value.body) return [];

  const headingsList: Array<{ id: string; text: string; level: number }> = [];

  const processNode = (node: any) => {
    if (node.tag === "h2" || node.tag === "h3" || node.tag === "h4") {
      const level = parseInt(node.tag.replace("h", ""));
      const text = extractText(node);
      const id = text
        .toLowerCase()
        .replace(/\s+/g, "-")
        .replace(/[^a-z0-9-]/g, "");
      headingsList.push({ id, text, level });
    }
    if (node.children) {
      node.children.forEach(processNode);
    }
  };

  if (Array.isArray(page.value.body.children)) {
    page.value.body.children.forEach(processNode);
  }

  return headingsList;
});

const extractText = (node: any): string => {
  if (typeof node === "string") return node;
  if (node.children) {
    return node.children.map(extractText).join("");
  }
  return "";
};
</script>

<template>
  <div v-if="page && !error && !pending" class="max-w-4xl mx-auto">
    <!-- Page Header -->
    <div class="mb-8">
      <h1 class="text-4xl font-bold text-gray-900 dark:text-white mb-4">
        {{ page.title }}
      </h1>
      <p
        v-if="page.description"
        class="text-lg text-gray-600 dark:text-gray-400"
      >
        {{ page.description }}
      </p>
    </div>

    <!-- Main Content with TOC -->
    <div class="flex gap-8">
      <!-- Main Content -->
      <article class="flex-1 prose prose-slate dark:prose-invert max-w-none">
        <ContentRenderer :value="page" />
      </article>

      <!-- Table of Contents -->
      <DocsTOC :headings="headings" />
    </div>
  </div>
  <div v-else-if="error" class="max-w-4xl mx-auto">
    <div class="text-center py-12">
      <h1 class="text-2xl font-bold text-gray-900 dark:text-white mb-4">
        Page not found
      </h1>
      <p class="text-gray-600 dark:text-gray-400 mb-4">
        The page you're looking for doesn't exist.
      </p>
      <NuxtLink
        to="/"
        class="text-primary-600 dark:text-primary-400 hover:underline"
      >
        Go back to home
      </NuxtLink>
    </div>
  </div>
  <div v-else-if="pending" class="max-w-4xl mx-auto">
    <div class="text-center py-12">
      <p class="text-gray-600 dark:text-gray-400">Loading...</p>
    </div>
  </div>
  <div v-else class="max-w-4xl mx-auto">
    <div class="text-center py-12">
      <p class="text-gray-600 dark:text-gray-400">Loading...</p>
    </div>
  </div>
</template>
