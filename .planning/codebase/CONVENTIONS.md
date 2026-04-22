# Coding Conventions

**Analysis Date:** 2026-04-21

## Naming Patterns

**Files:**
- Python uses `snake_case.py` (example `erpnext/accounts/doctype/account/account.py`)
- Tests use `test_*.py` (example `erpnext/controllers/tests/test_taxes_and_totals.py`)
- Doctype client scripts typically mirror doctype name (example `erpnext/accounts/doctype/account/account.js`)

**Functions:**
- Python functions/methods are snake_case (examples in `erpnext/__init__.py`)
- JS handlers often use object method keys in snake_case/camelCase mix under `frappe.ui.form.on(...)` (example `account_type`, `add_toolbar_buttons` in `erpnext/accounts/doctype/account/account.js`)

**Variables:**
- Python local variables and attributes are snake_case
- JavaScript uses camelCase and snake_case intermixed depending on framework/API context (`frm.doc`, `account_number`)

**Types:**
- DocType classes are PascalCase (`class SalesInvoice`, `class Account`)
- Typed DocField blocks use `DF.*` annotations in generated sections (example in `erpnext/accounts/doctype/sales_invoice/sales_invoice.py`)

## Code Style

**Formatting:**
- Primary formatter: Ruff formatter (`pyproject.toml`)
- Indentation is tabs for Python/JS/Vue/CSS/HTML (`.editorconfig`, Ruff indent-style in `pyproject.toml`)
- Max line length target is 110 (`.editorconfig`, Ruff config)

**Linting:**
- Python linting via Ruff rules in `pyproject.toml`
- JavaScript linting via `.eslintrc` and pre-commit ESLint hook
- Prettier runs for JS/Vue/SCSS through `.pre-commit-config.yaml`

## Import Organization

**Order:**
1. Standard library imports
2. `frappe` framework imports
3. `erpnext` app imports

**Path Aliases:**
- Not detected; imports use direct module paths (for example `from erpnext...`, `import frappe`)

## Error Handling

**Patterns:**
- Validation errors use `frappe.throw(...)` and custom exceptions inheriting `frappe.ValidationError`
- Guard clauses are used before mutating or writing state in DocType lifecycle methods

## Logging

**Framework:** Frappe/bench runtime and CI logs

**Patterns:**
- Runtime error handling relies mostly on exceptions; direct logging calls are sparse in sampled core files

## Comments

**When to Comment:**
- Short explanatory comments are used around non-obvious branches and framework constraints
- Auto-generated blocks are explicitly marked as non-editable

**JSDoc/TSDoc:**
- Minimal JSDoc/TSDoc usage; Python docstrings are used in utility methods (example `erpnext/__init__.py`)

## Function Design

**Size:** Functions are often medium-to-large in core transaction doctypes; breakouts are done via helper imports for shared logic

**Parameters:** Use explicit scalar/data-object parameters and Frappe document context (`self` DocType methods, explicit args in utility functions)

**Return Values:** Return domain values or raise exceptions; side-effect heavy lifecycle hooks usually mutate document state

## Module Design

**Exports:** Python modules expose classes/functions by module path; JS modules rely on Frappe global registration (`frappe.ui.form.on`)

**Barrel Files:** Not detected as a common pattern

---

*Convention analysis: 2026-04-21*
