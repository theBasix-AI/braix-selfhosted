# Basix Foundations Documentation Frontend

**Version**: 1.0.0  
**Tech Stack**: Nuxt 3 + Nuxt Content + Nuxt UI

This is the documentation website for Basix Foundations products. It reads Markdown files from the `../docs/` directory and renders them as a beautiful, searchable documentation site.

## Features

- 📚 Complete documentation structure
- 🔍 Search functionality (via Nuxt Content)
- 📱 Responsive design
- 🌙 Dark mode support (via Nuxt UI)
- 📝 Changelog page with version history
- 🎨 Modern UI with Nuxt UI components

## Development

### Prerequisites

- Node.js 18+ or 20+
- npm or pnpm

### Setup

```bash
# Install dependencies
npm install

# Copy docs content (for local development)
# In production, Docker will handle this
cp -r ../docs ./content

# Start development server
npm run dev
```

Access at: http://localhost:3000

### Build

```bash
npm run build
```

### Production

The production build is handled by Docker. See `Dockerfile` for details.

## Docker

### Build

```bash
docker compose -f ../license-portal/docker-compose.unified.yml build docs-frontend
```

### Run

```bash
docker compose -f ../license-portal/docker-compose.unified.yml up -d docs-frontend
```

Access at: http://localhost:4200

## Content Structure

Documentation content is stored in `../docs/` directory. The Dockerfile copies this content to `./content/` during build.

### Adding New Documentation

1. Add Markdown files to `../docs/` directory
2. Follow the existing structure (see `../docs/README.md`)
3. Rebuild Docker image: `docker compose build docs-frontend`
4. Restart service: `docker compose restart docs-frontend`

## Pages

- `/` - Home page with navigation
- `/changelog` - Version history and release notes
- `[...slug]` - Dynamic pages from content directory

## Configuration

See `nuxt.config.ts` for:
- Nuxt Content configuration
- Nuxt UI settings
- App metadata

## Support

For documentation issues, contact support@braix.ir
