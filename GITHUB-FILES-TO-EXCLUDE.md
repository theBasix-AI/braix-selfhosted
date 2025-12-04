# Files to Exclude from Public Repository

This document lists files and directories that should **NOT** be included in the public `braix-selfhosted` repository.

These files contain:
- Hardcoded secrets or credentials
- Development-only scripts
- Internal deployment configurations
- Test data or credentials

---

## 🔒 Files with Hardcoded Secrets

### License Portal Backend

- `license-portal/backend/scripts/run_create_plugins.py`
  - **Issue**: Hardcoded database URL with password
  - **Action**: Remove hardcoded values, use environment variables
  - **Status**: ⏳ To be fixed

- `license-portal/backend/RESTART-BACKEND-CLEAN.ps1`
  - **Issue**: Hardcoded test secrets
  - **Action**: Remove from public repo (development script)
  - **Status**: ✅ Should not be in public repo

- `license-portal/backend/verify-and-restart.ps1`
  - **Issue**: Hardcoded test secrets
  - **Action**: Remove from public repo (development script)
  - **Status**: ✅ Should not be in public repo

- `license-portal/backend/fix_env.py`
  - **Issue**: Hardcoded test secrets
  - **Action**: Remove from public repo (development script)
  - **Status**: ✅ Should not be in public repo

---

## 📁 Directories to Exclude

### Development Scripts
- `scripts/` (internal deployment scripts)
- `devops/` (if exists)
- `*.ps1` files in root (PowerShell scripts for internal use)
- `*.sh` files in root (bash scripts for internal use)

### Test Files
- `test-*.ps1`
- `TEST-*.ps1`
- `COMPLETE-*-TESTS.ps1`
- `*-TEST-*.md`
- `test-results/`
- `coverage/`

### Build Artifacts
- `artifacts/`
- `release/`
- `*.tar.gz`
- `*.zip`
- `build/`
- `dist/`

### Internal Documentation
- `ADMIN_*.md` (admin-only docs)
- `DEPLOYMENT_*.md` (internal deployment guides)
- `BACKEND_*.md` (internal backend docs)
- `PRODUCTION_*.md` (internal production guides)

### Configuration Files (with real values)
- `docker-compose.override.yml` (user-specific overrides)
- `.env` (actual environment file)
- `*.local` (local configuration files)

### Keys and Certificates
- `*.pem`
- `*.key`
- `*.p12`
- `*.pfx`
- `keys/`
- `secrets/`
- `certificates/`

---

## ✅ Files Safe for Public Repository

### Documentation
- `docs/` (all documentation)
- `docs-frontend/` (documentation website)
- `README.md`
- `CHANGELOG.md`
- `LICENSE`

### Installation Files
- `docker-compose.vps.yml`
- `env/.env.example`
- `GITHUB-REPOS-PLAN.md`
- `GITHUB-FILES-TO-EXCLUDE.md` (this file)

### Public Scripts (if any)
- `scripts/install-on-vps.sh` (if created)
- `scripts/install-on-vps.ps1` (if created)

---

## 🔧 Action Items

### Before Pushing to Public Repo

1. **Review all `.ps1` and `.sh` files** in root directory
   - Keep only installation scripts
   - Remove all test/debug scripts

2. **Check for hardcoded secrets**:
   ```bash
   grep -r "password\|secret\|key\|token" --include="*.py" --include="*.ps1" --include="*.sh" .
   ```

3. **Remove development-only files**:
   - All test scripts
   - All debug scripts
   - All internal deployment scripts

4. **Verify `.gitignore`**:
   - Ensure `.env` is ignored
   - Ensure `*.pem`, `*.key` are ignored
   - Ensure `logs/`, `*.log` are ignored

5. **Create installation scripts** (if needed):
   - `scripts/install-on-vps.sh` (simple installation script)
   - `scripts/install-on-vps.ps1` (PowerShell version)

---

## 📝 Notes

- **Private Repo** (`basix-core`): Can contain all files, including development scripts
- **Public Repo** (`braix-selfhosted`): Only installation files, docs, and docker-compose

---

**Last Updated**: 2025-12-01

