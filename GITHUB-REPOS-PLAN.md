# GitHub Repositories Plan - Basix Foundations

**Last Updated**: 2025-12-01  
**Status**: Planning Phase

---

## 🎯 Overview

This document outlines the repository structure for Basix Foundations on GitHub, designed for:

- **Security**: Core code stays private, only installer/docs go public
- **Ease of Use**: Users can install Braix on VPS/VM with minimal steps
- **Scalability**: Structure supports future growth (plugins, SDK, etc.)

---

## 📦 Repository Structure

### 1. **Private Monorepo: `basix-core` (PRIVATE)**

**Purpose**: All core business logic, license system, and sensitive code.

**Contents**:

```
basix-core/
├── license-portal/          # License Portal backend + frontend
├── Braix/                   # Braix backend + frontend
├── thethinx/                # theThinx AI routing service
├── mock-services/           # Mock services for testing
├── devops/                  # Internal deployment scripts
├── docker-compose.unified.yml  # Full development stack
└── README.md                # Internal documentation
```

**Access**:

- Private repository
- Only team members have access
- Used for building Docker images

**Why Private?**:

- Contains license validation logic
- Contains hardware fingerprinting
- Contains plugin sandbox security
- Contains payment gateway integration
- Contains all business-critical code

---

### 2. **Public Installer Repo: `braix-selfhosted` (PUBLIC)**

**Purpose**: Public-facing installer and documentation for end users.

**Contents**:

```
braix-selfhosted/
├── docs/                    # Documentation (en/, fa/, ar/)
│   ├── en/
│   ├── fa/
│   └── ar/
├── docs-frontend/           # Documentation website (Nuxt 3)
├── docker-compose.vps.yml   # Simple compose for VPS/VM installation
├── env/                     # .env.example files
│   ├── .env.example
│   ├── braix.env.example
│   └── thethinx.env.example
├── scripts/                 # Installation scripts
│   ├── install-on-vps.sh
│   └── install-on-vps.ps1
├── README.md                # Main installation guide
├── LICENSE                  # License file (to be determined)
└── CHANGELOG.md             # Public changelog
```

**Access**:

- Public repository
- Anyone can clone and use
- Users pull Docker images from registry (not source code)

**Why Public?**:

- Users need installation instructions
- Users need documentation
- Users need docker-compose file
- No sensitive code exposed

---

### 3. **Future: Plugin SDK Repo: `braix-plugin-sdk` (PUBLIC)**

**Purpose**: SDK and templates for plugin developers.

**Contents** (Future):

```
braix-plugin-sdk/
├── templates/                # Plugin templates
├── sdk/                     # TypeScript/Python SDK
├── examples/                # Example plugins
└── docs/                    # Plugin development docs
```

**Access**: Public (when ready)

---

## 🔐 Security Model

### What Stays Private:

- ✅ All source code (License Portal, Braix, theThinx)
- ✅ License validation algorithms
- ✅ Hardware fingerprinting logic
- ✅ Plugin sandbox implementation
- ✅ Payment gateway integration
- ✅ Internal deployment scripts
- ✅ Test credentials (even fake ones)

### What Goes Public:

- ✅ Installation instructions
- ✅ Documentation (user-facing)
- ✅ Docker Compose configuration
- ✅ Environment variable templates (.env.example)
- ✅ Installation scripts (bash/PowerShell)
- ✅ Changelog (public releases only)

### Docker Image Strategy:

- Docker images are built from **private repo**
- Images are pushed to **GitHub Container Registry** (ghcr.io)
- Users pull images via `docker-compose.vps.yml`
- **No source code exposure** to end users

---

## 📋 Migration Checklist

### Phase 1: Preparation (Current)

- [x] Plan repository structure
- [ ] Create `.env.example` files for all services
- [ ] Create `docker-compose.vps.yml` (simplified)
- [ ] Create public `README.md` with installation steps
- [ ] Clean up secrets from code
- [ ] Organize Changelog
- [ ] Set up versioning strategy

### Phase 2: Private Repo Setup

- [ ] Create `basix-core` private repository
- [ ] Push all core code to private repo
- [ ] Set up GitHub Actions for building Docker images
- [ ] Push images to GitHub Container Registry
- [ ] Configure access control (team members only)

### Phase 3: Public Repo Setup

- [ ] Create `braix-selfhosted` public repository
- [ ] Copy docs/ and docs-frontend/ to public repo
- [ ] Add `docker-compose.vps.yml`
- [ ] Add `.env.example` files
- [ ] Add installation scripts
- [ ] Add public README.md
- [ ] Add LICENSE file
- [ ] Push to GitHub

### Phase 4: Documentation

- [ ] Translate README to Farsi and Arabic
- [ ] Complete installation guide (3 languages)
- [ ] Add troubleshooting section
- [ ] Add FAQ section

---

## 🏷️ Versioning Strategy

### Platform Version (Semantic Versioning)

- Format: `MAJOR.MINOR.PATCH` (e.g., `1.0.0`)
- Applies to: Braix Platform (includes License Portal + Braix + theThinx)
- Location:
  - Docker image tags: `braix-backend:1.0.0`
  - `docs/changelog/platform/1.0.0.md`
  - UI About page

### Plugin Version (Independent)

- Format: `MAJOR.MINOR.PATCH` (e.g., `1.0.0`)
- Applies to: Individual plugins
- Location:
  - Plugin manifest
  - `docs/changelog/plugins/{plugin-name}/1.0.0.md`

### Changelog Structure:

```
docs/
└── changelog/
    ├── platform/
    │   ├── 1.0.0.md
    │   ├── 1.1.0.md
    │   └── 1.2.0.md
    └── plugins/
        ├── clarity-connector/
        │   ├── 1.0.0.md
        │   └── 1.1.0.md
        └── ga4-connector/
            └── 1.0.0.md
```

---

## 📝 License Strategy

### Private Repo (`basix-core`):

- **No public license** (proprietary)
- Internal use only
- Commercial license for customers

### Public Repo (`braix-selfhosted`):

- **Docs/UI Code**: MIT or Apache-2.0 (to be decided)
- **Documentation Content**: CC BY-NC-SA or "All rights reserved" (to be decided)
- **Installation Scripts**: MIT

### Docker Images:

- Subject to **EULA / License Agreement** (separate document)
- Users must have valid license key to use

---

## 🚀 GitHub Organization

**Suggested Organization Name**: `basix-foundations` or `braix-analytics`

**Repositories**:

1. `basix-foundations/basix-core` (Private)
2. `basix-foundations/braix-selfhosted` (Public)
3. `basix-foundations/braix-plugin-sdk` (Public, Future)

---

## 📞 Next Steps

1. ✅ Complete this planning document
2. ⏳ Create `docker-compose.vps.yml`
3. ⏳ Create `.env.example` files
4. ⏳ Create public `README.md`
5. ⏳ Clean up secrets
6. ⏳ Organize Changelog
7. ⏳ Create GitHub repositories
8. ⏳ Push code

---

**Note**: This is a living document. Update as decisions are made.
