# Stage 1: Build
FROM node:20-slim AS builder
WORKDIR /app

# Install build dependencies for native modules
RUN apt-get update && apt-get install -y \
    python3 \
    make \
    g++ \
    sqlite3 \
    libsqlite3-dev \
    && rm -rf /var/lib/apt/lists/*

# Install dependencies
COPY docs-frontend/package*.json ./
RUN npm ci

# Remove better-sqlite3 completely and reinstall to ensure it's compiled for Linux
RUN rm -rf node_modules/better-sqlite3 node_modules/.bin/better-sqlite3 && \
    npm install better-sqlite3 --build-from-source || \
    (echo "Warning: better-sqlite3 install failed, continuing without it" && rm -rf node_modules/better-sqlite3)

# Copy frontend source
COPY docs-frontend/ ./

# Copy documentation content from parent directory
COPY docs/ ./content/

# Rebuild better-sqlite3 after copying files to ensure it's compiled for Linux
RUN npm rebuild better-sqlite3 --build-from-source || echo "Warning: better-sqlite3 rebuild failed"

# Run nuxt prepare to generate .nuxt files (must be after copying source)
RUN npm run postinstall

# Set production environment
ENV NODE_ENV=production
# Disable @nuxt/content database to avoid better-sqlite3 issues
ENV CONTENT_DATABASE=false

# Build the application
RUN npm run build

# Verify .output exists
RUN ls -la /app/.output || (echo "Build failed: .output not found" && exit 1)

# Stage 2: Run
FROM node:20-slim
WORKDIR /app

# Copy built application
COPY --from=builder /app/.output ./

# Copy content directory (needed for @nuxt/content at runtime)
COPY --from=builder /app/content ./content

# Expose port
EXPOSE 3000

# Start the server
CMD ["node", "server/index.mjs"]

