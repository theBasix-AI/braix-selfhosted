<script setup lang="ts">
const props = defineProps<{
  headings?: Array<{ id: string; text: string; level: number }>;
}>();

const activeHeading = ref<string>("");

// Extract headings from page content
const extractHeadings = (content: any): Array<{ id: string; text: string; level: number }> => {
  if (!content || !content.body) return [];
  
  const headings: Array<{ id: string; text: string; level: number }> = [];
  const processNode = (node: any) => {
    if (node.tag === "h2" || node.tag === "h3" || node.tag === "h4") {
      const level = parseInt(node.tag.replace("h", ""));
      const text = extractText(node);
      const id = text.toLowerCase().replace(/\s+/g, "-").replace(/[^a-z0-9-]/g, "");
      headings.push({ id, text, level });
    }
    if (node.children) {
      node.children.forEach(processNode);
    }
  };
  
  if (Array.isArray(content.body.children)) {
    content.body.children.forEach(processNode);
  }
  
  return headings;
};

const extractText = (node: any): string => {
  if (typeof node === "string") return node;
  if (node.children) {
    return node.children.map(extractText).join("");
  }
  return "";
};

const headings = computed(() => {
  return props.headings || [];
});

// Scroll spy for active heading
onMounted(() => {
  if (typeof window === "undefined") return;

  const observer = new IntersectionObserver(
    (entries) => {
      entries.forEach((entry) => {
        if (entry.isIntersecting) {
          activeHeading.value = entry.target.id;
        }
      });
    },
    {
      rootMargin: "-100px 0px -66%",
    }
  );

  headings.value.forEach((heading) => {
    const element = document.getElementById(heading.id);
    if (element) observer.observe(element);
  });

  onUnmounted(() => {
    headings.value.forEach((heading) => {
      const element = document.getElementById(heading.id);
      if (element) observer.unobserve(element);
    });
  });
});
</script>

<template>
  <aside
    v-if="headings.length > 0"
    class="hidden xl:block w-64 flex-shrink-0"
  >
    <div class="sticky top-24">
      <div class="border-l border-gray-200 dark:border-gray-800 pl-6">
        <h3 class="text-sm font-semibold text-gray-900 dark:text-white mb-4">
          On this page
        </h3>
        <nav class="space-y-1">
          <a
            v-for="heading in headings"
            :key="heading.id"
            :href="`#${heading.id}`"
            :class="[
              'block text-sm transition-colors',
              heading.level === 2
                ? 'font-medium text-gray-900 dark:text-white'
                : heading.level === 3
                ? 'text-gray-700 dark:text-gray-300 ml-4'
                : 'text-gray-600 dark:text-gray-400 ml-8',
              activeHeading === heading.id
                ? 'text-primary-600 dark:text-primary-400'
                : 'hover:text-gray-900 dark:hover:text-white',
            ]"
          >
            {{ heading.text }}
          </a>
        </nav>
      </div>
    </div>
  </aside>
</template>

