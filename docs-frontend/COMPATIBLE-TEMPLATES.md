# Template‌های سازگار با نسخه فعلی

**نسخه‌های فعلی:**

- Nuxt: 3.13.0
- @nuxt/ui: 2.18.3
- @nuxt/content: 2.13.4

## 🎯 Template‌های پیشنهادی (سازگار و سریع)

### 1. ⭐ Nuxt Content Official Examples (بهترین گزینه)

**Repository**: [nuxt/content](https://github.com/nuxt/content/tree/main/examples)

**سازگاری**: ✅ 100% (رسمی Nuxt)
**زمان Setup**: 15-30 دقیقه
**ریسک**: ⭐ (خیلی کم)

**ویژگی‌ها:**

- ✅ مثال‌های رسمی از تیم Nuxt
- ✅ سازگار با @nuxt/content 2.13.4
- ✅ Simple و clean
- ✅ بدون dependency اضافی

**نحوه استفاده:**

```bash
# Clone example
git clone https://github.com/nuxt/content.git
cd content/examples/basic
npm install
npm run dev
```

**مزایا:**

- ✅ بدون breaking changes
- ✅ Documentation کامل
- ✅ به‌روزرسانی‌های منظم

---

### 2. ⭐ Nuxt Content Docs Template (ساده و سریع)

**Repository**: [nuxt/content/tree/main/docs](https://github.com/nuxt/content/tree/main/docs)

**سازگاری**: ✅ 100%
**زمان Setup**: 30-45 دقیقه
**ریسک**: ⭐ (خیلی کم)

**ویژگی‌ها:**

- ✅ Template documentation خود Nuxt Content
- ✅ Sidebar navigation
- ✅ Search functionality
- ✅ Dark mode
- ✅ Responsive

**نحوه استفاده:**

```bash
# Clone docs
git clone https://github.com/nuxt/content.git
cd content/docs
npm install
npm run dev
```

---

### 3. ⭐ Nuxt UI Pro Docs Template

**Repository**: [nuxt-ui-pro/docs-template](https://github.com/nuxt/ui-pro/tree/main/packages/docs-template)

**سازگاری**: ✅ 95% (نیاز به بررسی نسخه)
**زمان Setup**: 45-60 دقیقه
**ریسک**: ⭐⭐ (کم)

**ویژگی‌ها:**

- ✅ استفاده از @nuxt/ui (مثل ما)
- ✅ Design حرفه‌ای
- ✅ کامپوننت‌های آماده
- ✅ Changelog page

**نکته**: ممکن است نیاز به Nuxt UI Pro داشته باشد (پولی)

---

### 4. ⭐ Simple Nuxt Content Starter

**Repository**: [nuxt/content-starter](https://github.com/nuxt/content/tree/main/starter)

**سازگاری**: ✅ 100%
**زمان Setup**: 10-15 دقیقه
**ریسک**: ⭐ (خیلی کم)

**ویژگی‌ها:**

- ✅ Minimal setup
- ✅ فقط Nuxt Content
- ✅ بدون UI framework اضافی
- ✅ سریع و سبک

**نحوه استفاده:**

```bash
npx nuxi@latest init -t content my-docs
cd my-docs
npm install
npm run dev
```

---

### 5. ⭐ Docus (Nuxt-based)

**Repository**: [nuxt-themes/docus](https://github.com/nuxt-themes/docus)

**سازگاری**: ✅ 90% (نیاز به بررسی)
**زمان Setup**: 60-90 دقیقه
**ریسک**: ⭐⭐ (کم)

**ویژگی‌ها:**

- ✅ Theme کامل برای documentation
- ✅ Search, navigation, TOC
- ✅ Dark mode
- ✅ Responsive

**نکته**: ممکن است نیاز به Nuxt Themes داشته باشد

---

## 🚀 پیشنهاد من: استفاده از Nuxt Content Examples

### چرا؟

1. **سازگاری کامل**: 100% با نسخه‌های فعلی
2. **زمان کم**: 15-30 دقیقه
3. **ریسک پایین**: مثال‌های رسمی
4. **ساده**: بدون dependency اضافی
5. **قابل سفارشی‌سازی**: می‌توانیم با Nuxt UI ترکیب کنیم

### مراحل پیشنهادی:

#### گزینه A: استفاده از Basic Example

```bash
# 1. Clone example
git clone https://github.com/nuxt/content.git temp-content-example
cd temp-content-example/examples/basic

# 2. بررسی ساختار
# - pages/
# - content/
# - nuxt.config.ts

# 3. کپی کردن ایده‌ها به پروژه فعلی
# - Layout structure
# - Navigation logic
# - Content rendering
```

#### گزینه B: بهبود پروژه فعلی

**ایده‌هایی که می‌توانیم اضافه کنیم:**

1. **Sidebar Navigation** (از examples)

   - Tree structure
   - Active link highlighting
   - Collapsible sections

2. **Search Component** (از Nuxt Content)

   - استفاده از `useContentSearch()`
   - Search dialog
   - Results highlighting

3. **Table of Contents** (TOC)

   - Auto-generated از headings
   - Sticky sidebar
   - Scroll spy

4. **Breadcrumb Navigation**

   - از route path
   - Clickable links
   - Home link

5. **Prev/Next Navigation**
   - بین صفحات مرتبط
   - در footer هر page

---

## 📋 مقایسه Template‌ها

| Template              | سازگاری | زمان     | ریسک | ویژگی‌ها      |
| --------------------- | ------- | -------- | ---- | ------------- |
| Nuxt Content Examples | ✅ 100% | 15-30min | ⭐   | ساده، رسمی    |
| Nuxt Content Docs     | ✅ 100% | 30-45min | ⭐   | کامل، حرفه‌ای |
| Nuxt UI Pro Docs      | ✅ 95%  | 45-60min | ⭐⭐ | UI components |
| Content Starter       | ✅ 100% | 10-15min | ⭐   | Minimal       |
| Docus                 | ✅ 90%  | 60-90min | ⭐⭐ | Theme کامل    |

---

## 🎯 توصیه نهایی

### برای حالا: استفاده از Examples + بهبود پروژه فعلی

**مراحل:**

1. **بررسی Nuxt Content Examples** (15 دقیقه)

   - Clone examples
   - بررسی ساختار
   - انتخاب ایده‌های مفید

2. **اضافه کردن Features به پروژه فعلی** (1-2 ساعت)

   - Sidebar navigation
   - Search functionality
   - TOC component
   - Breadcrumb
   - Prev/Next navigation

3. **سفارشی‌سازی** (30 دقیقه)
   - رنگ‌ها و استایل‌ها
   - Layout improvements
   - Responsive fixes

**مزایا:**

- ✅ بدون breaking changes
- ✅ کنترل کامل
- ✅ استفاده از Nuxt UI که داریم
- ✅ زمان کم (2-3 ساعت)

---

## 🔗 لینک‌های مفید

- [Nuxt Content Examples](https://github.com/nuxt/content/tree/main/examples)
- [Nuxt Content Documentation](https://content.nuxt.com/)
- [Nuxt UI Documentation](https://ui.nuxt.com/)
- [Nuxt Content Starter](https://github.com/nuxt/content/tree/main/starter)

---

## 💡 ایده: ساخت Template سفارشی

می‌توانیم از ایده‌های examples استفاده کنیم و یک template سفارشی برای خودمان بسازیم که:

- ✅ با نسخه‌های فعلی کار می‌کند
- ✅ از Nuxt UI استفاده می‌کند
- ✅ Features مورد نیاز ما را دارد
- ✅ قابل استفاده مجدد است

**زمان**: 2-3 ساعت
**نتیجه**: Template کامل و سازگار
