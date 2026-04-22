# Architecture

**Analysis Date:** 2026-04-21

## Pattern Overview

**Overall:** Modular monolith on Frappe app framework

**Key Characteristics:**
- Domain modules are partitioned by business area under `erpnext/` (accounts, stock, buying, selling, manufacturing, etc.)
- Frappe hook registry in `erpnext/hooks.py` wires lifecycle events, scheduler jobs, route rules, and whitelisted overrides
- Doctype-centric composition combines schema/config JSON, Python server logic, and JS form scripts in per-doctype folders

## Layers

**App Configuration Layer:**
- Purpose: Registers app metadata, hooks, assets, scheduler tasks, and route rules
- Location: `erpnext/hooks.py`
- Contains: app include bundles, `doc_events`, cron/hourly/daily jobs, website mappings
- Depends on: Frappe hook contract
- Used by: Frappe app bootstrap/runtime

**Domain Service Layer:**
- Purpose: Implements transactional ERP business behavior
- Location: `erpnext/accounts/`, `erpnext/stock/`, `erpnext/selling/`, `erpnext/buying/`, `erpnext/manufacturing/`
- Contains: DocType classes, controllers, report builders, validators
- Depends on: `frappe`, shared controllers in `erpnext/controllers/`, cross-module utility functions
- Used by: desk forms, whitelisted APIs, scheduler jobs, report execution

**UI/Form Interaction Layer:**
- Purpose: Client-side doctype form behavior and desk interactions
- Location: `erpnext/**/doctype/**/*.js`, `erpnext/public/js/`
- Contains: `frappe.ui.form.on(...)` scripts, dialogs, route transitions, client API calls
- Depends on: Desk globals and whitelisted Python methods
- Used by: Desk users in browser UI

**Testing Layer:**
- Purpose: Verify module behavior and regressions
- Location: `erpnext/**/test_*.py`, shared fixtures/helpers in `erpnext/tests/utils.py`
- Contains: unittest-style test classes, domain fixture setup, regression cases
- Depends on: ERPNext test suite base and Frappe test utilities
- Used by: CI (`.github/workflows/server-tests-mariadb.yml`) and local bench test runs

## Data Flow

**Desk Form Transaction Flow:**

1. Client script event runs in doctype JS (example `erpnext/accounts/doctype/account/account.js`)
2. Request hits Python doc/controller logic (example `erpnext/accounts/doctype/account/account.py`)
3. Business rules call shared controllers/utilities and persist via `frappe.db`
4. Hooked validations/events in `erpnext/hooks.py` trigger cross-cutting rules

**State Management:**
- Server-side state and persistence are DB-backed through Frappe ORM/cache APIs (`frappe.db`, `frappe.get_cached_value`)
- Request/session and boot flags are carried through `frappe.local`/`frappe.flags` patterns (examples in `erpnext/__init__.py`, controller modules)

## Key Abstractions

**DocType Model Classes:**
- Purpose: Encapsulate validation, lifecycle, and business behavior per business entity
- Examples: `erpnext/accounts/doctype/sales_invoice/sales_invoice.py`, `erpnext/stock/doctype/delivery_trip/delivery_trip.py`
- Pattern: Class extends framework base and overrides hooks (`validate`, `on_submit`, etc.)

**Framework Hook Registrations:**
- Purpose: Decouple trigger points from business function implementations
- Examples: `doc_events`, `scheduler_events`, `override_whitelisted_methods` in `erpnext/hooks.py`
- Pattern: String-path dispatch through Frappe hook system

## Entry Points

**App Boot Entry:**
- Location: `erpnext/hooks.py`
- Triggers: App installation/loading in Frappe bench site
- Responsibilities: Register assets, events, routes, schedules, feature toggles

**Whitelisted API Entry:**
- Location: distributed across module files detected via `@frappe.whitelist` (for example `erpnext/erpnext_integrations/doctype/plaid_settings/plaid_settings.py`)
- Triggers: Desk/API method calls to `/api/method/...`
- Responsibilities: Execute server operations for client and integration use-cases

**Patch/Migration Entry:**
- Location: `erpnext/patches/` and `erpnext/patches.txt`
- Triggers: migration/update runs
- Responsibilities: evolve data and schema-compatible behavior between versions

## Error Handling

**Strategy:** Domain exceptions and framework throws with transactional rollback semantics

**Patterns:**
- Raise framework validation exceptions (`frappe.ValidationError`) in domain classes
- Use explicit validation guards and `frappe.throw(...)` before DB writes

## Cross-Cutting Concerns

**Logging:** Primarily framework/bench and CI pipeline logs (no dedicated external logging SDK detected)
**Validation:** Centralized in DocType `validate`/event methods and hook-level validators (`erpnext/hooks.py`)
**Authentication:** Frappe session and role model; app permission checks in `erpnext/__init__.py` and hooks-based permissions in `erpnext/hooks.py`

---

*Architecture analysis: 2026-04-21*
