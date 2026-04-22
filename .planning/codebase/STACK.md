# Technology Stack

**Analysis Date:** 2026-04-21

## Languages

**Primary:**
- Python 3.14 target - Core application and server logic in `erpnext/**/*.py` (for example `erpnext/accounts/doctype/sales_invoice/sales_invoice.py`)

**Secondary:**
- JavaScript (ES2022) - Client scripts and desk UI behavior in `erpnext/**/*.js` (for example `erpnext/accounts/doctype/account/account.js`)
- YAML/TOML/JSON - CI, tooling, and framework metadata in `.github/workflows/*.yml`, `pyproject.toml`, and doctype schema files

## Runtime

**Environment:**
- Python 3.14 (CI and project requirement from `pyproject.toml` and `.github/workflows/server-tests-mariadb.yml`)
- Node.js 24 in CI for frontend/tooling (`.github/workflows/server-tests-mariadb.yml`)

**Package Manager:**
- pip/PEP 621 project metadata via `pyproject.toml`
- npm/yarn present for JS assets (`package-lock.json`, `yarn.lock`)
- Lockfile: present

## Frameworks

**Core:**
- Frappe Framework (app dependency range `>=17.0.0-dev,<18.0.0`) - Full-stack app/runtime integration via `erpnext/hooks.py`
- ERPNext app modules - Domain logic split across `erpnext/accounts`, `erpnext/stock`, `erpnext/selling`, `erpnext/buying`, and other module directories

**Testing:**
- Python unittest-based suite (for example `erpnext/tests/test_init.py`, base suite in `erpnext/tests/utils.py`)
- Bench parallel test runner in CI (`bench --site test_site run-parallel-tests ...` in `.github/workflows/server-tests-mariadb.yml`)

**Build/Dev:**
- pre-commit hooks (`.pre-commit-config.yaml`) with Ruff, ESLint, and Prettier
- Ruff lint+format configuration in `pyproject.toml`
- ESLint legacy config in `.eslintrc`

## Key Dependencies

**Critical:**
- `frappe` (declared as bench dependency) - Required app platform for hooks, ORM, API, scheduler (`pyproject.toml`, `erpnext/hooks.py`)
- `rapidfuzz`, `holidays`, `Unidecode` - Core business/data utility dependencies (`pyproject.toml`)

**Infrastructure:**
- `googlemaps` - Route/trip mapping (`erpnext/stock/doctype/delivery_trip/delivery_trip.py`)
- `plaid-python` / `plaid` client - Banking integrations (`erpnext/erpnext_integrations/doctype/plaid_settings/plaid_connector.py`)
- `python-youtube` / `pyyoutube` - Video stats integration (`erpnext/utilities/doctype/video/video.py`)
- `onscan.js` - Barcode/scan interaction dependency (`package.json`)

## Configuration

**Environment:**
- Bench + Frappe site environment expected (README setup and CI install scripts)
- Integration settings are stored in DocTypes and site config (for example Plaid and video settings in `erpnext/erpnext_integrations/doctype/plaid_settings/` and `erpnext/utilities/doctype/video_settings/`)

**Build:**
- `pyproject.toml` for Python project, linting, formatting
- `.pre-commit-config.yaml` for local quality gates
- `.github/workflows/*.yml` for CI test and lint workflows

## Platform Requirements

**Development:**
- Bench-managed Frappe environment (`README.md`)
- Python 3.14 and Node runtime for full toolchain parity

**Production:**
- Frappe/ERPNext deployment (self-hosted or Frappe Cloud, documented in `README.md`)
- MariaDB/Postgres test targets are both present in workflow set (`.github/workflows/server-tests-mariadb.yml`, `.github/workflows/server-tests-postgres.yml`)

---

*Stack analysis: 2026-04-21*
