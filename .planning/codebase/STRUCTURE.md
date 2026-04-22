# Codebase Structure

**Analysis Date:** 2026-04-21

## Directory Layout

```
erpnext/
├── erpnext/                # Main Frappe app package (domains, doctypes, hooks)
├── docs/                   # Project and proposal documentation
├── scripts/                # Helper scripts
├── .github/workflows/      # CI/CD pipelines
├── pyproject.toml          # Python project + lint/format config
└── package.json            # JS dependency metadata
```

## Directory Purposes

**`erpnext/`:**
- Purpose: Application code for ERP modules and runtime wiring
- Contains: Domain folders (`accounts`, `stock`, `selling`, `buying`, etc.), `hooks.py`, tests, public assets, patches
- Key files: `erpnext/hooks.py`, `erpnext/__init__.py`, `erpnext/patches.txt`

**`erpnext/<module>/doctype/`:**
- Purpose: Doctype-centric implementation units
- Contains: `*.json` schema/meta, `*.py` server logic, optional `*.js` client logic, optional `test_*.py`
- Key files: `erpnext/accounts/doctype/sales_invoice/sales_invoice.py`, `erpnext/accounts/doctype/sales_invoice/sales_invoice.js`

**`erpnext/public/`:**
- Purpose: Static assets and shared browser-side scripts
- Contains: JS utilities/controllers and bundled asset entry files
- Key files: `erpnext/public/js/controllers/transaction.js`, `erpnext/public/js/print.js`

**`erpnext/tests/`:**
- Purpose: Shared test suite helpers and top-level app tests
- Contains: test utility abstractions and baseline checks
- Key files: `erpnext/tests/utils.py`, `erpnext/tests/test_init.py`

**`.github/workflows/`:**
- Purpose: Automation for tests, linting, release, and security checks
- Contains: MariaDB/Postgres test jobs, linter jobs, release jobs
- Key files: `.github/workflows/server-tests-mariadb.yml`, `.github/workflows/linters.yml`

## Key File Locations

**Entry Points:**
- `erpnext/hooks.py`: App hook registry and runtime wiring
- `erpnext/__init__.py`: App-level shared helpers and overrides

**Configuration:**
- `pyproject.toml`: Python metadata + Ruff rules + framework dependency constraints
- `.eslintrc`: JavaScript lint rules
- `.pre-commit-config.yaml`: Local quality gate hooks

**Core Logic:**
- `erpnext/controllers/`: cross-module transaction/controllers
- `erpnext/accounts/`, `erpnext/stock/`, `erpnext/selling/`, `erpnext/buying/`: major ERP domain logic

**Testing:**
- `erpnext/**/test_*.py`: domain tests co-located with modules
- `erpnext/tests/`: shared fixtures, setup, and app-level tests

## Naming Conventions

**Files:**
- Python modules: `snake_case.py` (example `sales_invoice.py`)
- Tests: `test_*.py` (example `test_taxes_and_totals.py`)
- Client scripts: `<doctype>.js` and supporting `*_list.js` or feature scripts

**Directories:**
- Business module names in lowercase snake_case (example `quality_management`, `bulk_transaction`)
- Deep doctype nesting pattern: `<module>/doctype/<doctype_name>/`

## Where to Add New Code

**New Feature:**
- Primary code: add inside the closest domain module under `erpnext/<domain>/`
- Tests: add co-located `test_*.py` in the same domain/doctype path or shared cases in `erpnext/tests/`

**New Component/Module:**
- Implementation: follow existing module-first layout under `erpnext/<new_domain>/` and register behavior in `erpnext/hooks.py` if runtime wiring is needed

**Utilities:**
- Shared helpers: place in `erpnext/<domain>/utils.py` or `erpnext/controllers/` for cross-domain use

## Special Directories

**`erpnext/patches/`:**
- Purpose: Migration and upgrade patch scripts
- Generated: No
- Committed: Yes

**`erpnext/change_log/`:**
- Purpose: Versioned changelog entries
- Generated: No
- Committed: Yes

**`node_modules/`:**
- Purpose: Local JS dependency install artifacts
- Generated: Yes
- Committed: No

---

*Structure analysis: 2026-04-21*
