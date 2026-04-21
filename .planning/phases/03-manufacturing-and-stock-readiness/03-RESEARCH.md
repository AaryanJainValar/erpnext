# Phase 03: manufacturing-and-stock-readiness - Research

**Researched:** 2026-04-21  
**Domain:** ERPNext manufacturing master-data and stock traceability demo preparation  
**Confidence:** HIGH

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions
### Product family structure
- **D-01:** Use a three-tier item-group structure for demo clarity: Finished Motors, Accessories, and Spare Parts.
- **D-02:** Under Finished Motors, use business-facing motor subgroups by usage class to keep owner storytelling simple.

### Flagship BOM depth
- **D-03:** Use a balanced flagship BOM depth: one finished motor with 4-8 key child components.
- **D-04:** Keep BOM component list focused on parts the owner can easily understand in a live narrative.

### Stock impact storyline
- **D-05:** Use Stock Ledger as the primary stock-impact proof after manufacturing execution.
- **D-06:** Pair Stock Ledger with one summary stock report to provide quick audit confidence without overloading the demo.

### Demo data strategy
- **D-07:** Pre-seed core master data and opening stock before the demo session.
- **D-08:** Avoid mostly-live setup for phase 3 so the walkthrough remains reliable and time-efficient.

### Claude's Discretion
- Exact subgroup naming conventions and item-code prefixes can be finalized during planning as long as they stay aligned with Sonal product families.
- The specific summary report paired with Stock Ledger can be finalized during planning based on fastest owner comprehension.

### Deferred Ideas (OUT OF SCOPE)
None — discussion stayed within phase scope.
</user_constraints>

<phase_requirements>
## Phase Requirements

| ID | Description | Research Support |
|----|-------------|------------------|
| MFG-01 | Demo data includes Sonal-aligned motor and accessory item groups | Item Group tree and defaults pattern, naming/tax/default warehouse guidance, and nested-tree behavior for group hierarchy |
| MFG-02 | At least one flagship motor BOM is available for demonstration | BOM prerequisites, recommended 1 flagship BOM pattern, BOM immutability and default BOM usage in Work Order |
| MFG-03 | Stock movement impact is visible in standard stock reports | Stock Ledger as primary trace report and Stock Balance as compact summary proof after Work Order stock entries |
</phase_requirements>

## Summary

Phase 03 should be executed as a **data and configuration phase**, not a customization phase. The fastest and safest path is to use ERPNext's standard `Item Group -> Item -> BOM -> Work Order -> Stock Entry -> Stock reports` chain, which already provides end-to-end manufacturing and inventory traceability without custom code. [VERIFIED: local codebase `erpnext/setup/doctype/item_group/item_group.py`, `erpnext/manufacturing/doctype/bom/bom.py`, `erpnext/manufacturing/doctype/work_order/work_order.py`, `erpnext/stock/report/stock_ledger/stock_ledger.py`]

The critical planning point is narrative control: pre-seed one flagship motor family with a compact BOM (4-8 parts, per locked decision), then execute one clean manufacturing transaction sequence so Stock Ledger clearly shows movement and Stock Balance summarizes post-transaction position. This directly satisfies MFG-01/02/03 with low operational risk for a live demo. [CITED: https://docs.frappe.io/erpnext/item-group] [CITED: https://docs.frappe.io/erpnext/bill-of-materials] [CITED: https://docs.frappe.io/erpnext/work-order] [CITED: https://docs.frappe.io/erpnext/stock-ledger]

**Primary recommendation:** Plan Phase 03 around master-data seeding + one scripted manufacturing run, then proof via Stock Ledger + Stock Balance.

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Product family hierarchy | Database / Storage | API / Backend | Item Group is persisted nested-set master data; UI uses standard doctype CRUD |
| Flagship BOM setup | Database / Storage | API / Backend | BOM and BOM Items are manufacturing masters, validated and consumed server-side |
| Manufacturing execution proof | API / Backend | Database / Storage | Work Order and Stock Entry logic generate and validate stock movement |
| Stock-impact demonstration | API / Backend | Browser / Client | Reports compute from Stock Ledger Entry and render in standard report UI |

## Project Constraints (from .cursor/rules/)

- No `.cursor/rules/` directory found in this repository at research time. [VERIFIED: repo glob scan]

## Standard Stack

### Core
| Library | Version | Purpose | Why Standard |
|---------|---------|---------|--------------|
| ERPNext app | develop branch, pyproject-managed | Manufacturing, stock, reports, doctypes | Phase requirements map exactly to existing ERPNext modules |
| Frappe framework | `>=17.0.0-dev,<18.0.0` | DocTypes, report engine, permissions, workflows | ERPNext manufacturing and stock are built on standard Frappe patterns |

### Supporting
| Library | Version | Purpose | When to Use |
|---------|---------|---------|-------------|
| Built-in Manufacturing reports | bundled with ERPNext | BOM stock readiness and production visibility | During demo prep and dry runs before owner session |
| Built-in Stock reports | bundled with ERPNext | Ledger-level trace and summary stock position | Final proof for MFG-03 |

### Alternatives Considered
| Instead of | Could Use | Tradeoff |
|------------|-----------|----------|
| Stock Balance as summary | Total Stock Summary report | Total Stock Summary is concise but less familiar for audit-style walkthroughs |
| Direct Stock Entry without Work Order | Manufacturing via Work Order | Direct entry is faster but weaker story continuity from BOM to production |

**Installation:**  
No new package installation required for this phase; use existing ERPNext/Frappe stack. [VERIFIED: local phase scope + codebase]

**Version verification:**  
- `frappe` dependency range verified from `pyproject.toml`: `>=17.0.0-dev,<18.0.0`. [VERIFIED: local `pyproject.toml`]  
- External package registry checks are not required because this phase uses bundled ERPNext modules, not new third-party libraries. [VERIFIED: phase scope]

## Architecture Patterns

### System Architecture Diagram

`Demo Script Input` -> `Item Group + Item Master Seeding` -> `Flagship BOM Submission` -> `Work Order Creation` -> `Stock Entry (Transfer/Manufacture)` -> `Stock Ledger (primary evidence)` -> `Stock Balance (summary evidence)` -> `Owner-facing explanation`

Decision branches:
- If BOM not submitted -> Work Order creation is blocked. [CITED: https://docs.frappe.io/erpnext/work-order]
- If warehouses not set -> Work Order submit is blocked. [CITED: https://docs.frappe.io/erpnext/work-order]

External boundary:
- ERPNext/Frappe server computes and persists all transactions; browser only renders forms/reports. [VERIFIED: local report and doctype code]

### Recommended Project Structure
```text
.planning/phases/03-manufacturing-and-stock-readiness/
├── 03-CONTEXT.md        # Locked decisions already captured
├── 03-RESEARCH.md       # This file
├── 01-PLAN.md           # Planner output
└── verification-notes/  # Optional dry-run proof artifacts/screenshots
```

### Pattern 1: Item Group Tree First, Items Second
**What:** Build group hierarchy before item creation, then assign each item to final group.  
**When to use:** Always for demo datasets requiring business-family navigation.  
**Example:**
```python
# Source: local code `erpnext/setup/doctype/item_group/item_group.py`
class ItemGroup(NestedSet):
	def validate(self):
		if not self.parent_item_group and not frappe.in_test:
			if frappe.db.exists("Item Group", _("All Item Groups")):
				self.parent_item_group = _("All Item Groups")
```

### Pattern 2: BOM as immutable planning anchor
**What:** Submit one clean flagship BOM and treat it as baseline; revise via new BOM, not editing submitted BOM.  
**When to use:** Live demo flows where reproducibility matters.  
**Example:**
```python
# Source: local code `erpnext/manufacturing/doctype/bom/bom.py`
class BOM(WebsiteGenerator):
	def autoname(self):
		prefix = self.doctype
		suffix = "%.3i" % index
		bom_name = f"{prefix}-{self.item}-{suffix}"
```

### Pattern 3: Ledger-first stock proof
**What:** Show Stock Ledger rows tied to manufacturing vouchers, then summarize with Stock Balance.  
**When to use:** Audit-confidence storytelling for non-technical stakeholders.  
**Example:**
```python
# Source: local code `erpnext/stock/report/stock_ledger/stock_ledger.py`
def execute(filters=None):
	columns = get_columns(filters)
	sl_entries = get_stock_ledger_entries(filters, items)
```

### Anti-Patterns to Avoid
- **Custom report building for phase 03:** unnecessary risk; use built-in Stock Ledger/Stock Balance instead.
- **Deep multi-level BOM for demo:** reduces explainability and increases setup time.
- **Live data creation during owner meeting:** contradicts locked decision D-08 and increases failure surface.

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Product-family hierarchy | Custom table or custom tree logic | Item Group nested-set doctype | Existing hierarchy behavior, defaults, and validations are built-in |
| BOM explosion math | Custom child-component calculators | Standard BOM + BOM Explosion Item behavior | ERPNext already computes and validates BOM structures |
| Stock movement audit trail | Custom movement logs | Stock Ledger report + Stock Ledger Entry | Official, traceable, and transaction-linked evidence |
| Stock summary | Custom dashboard query | Stock Balance report | Already computes opening/in/out/balance/value correctly |

**Key insight:** Every requirement in this phase maps to native ERPNext masters and reports; custom implementation increases demo risk without adding value.

## Common Pitfalls

### Pitfall 1: Submitting BOM before validating demo narrative
**What goes wrong:** Team locks a BOM that is technically valid but hard to explain to owner.  
**Why it happens:** BOM is treated as data-entry task instead of storytelling asset.  
**How to avoid:** Dry-run explanation with business labels before submit.  
**Warning signs:** Need to explain too many low-level components during walkthrough.

### Pitfall 2: Missing warehouse defaults in manufacturing flow
**What goes wrong:** Work Order submit/stock transfers fail or become confusing.  
**Why it happens:** Source/WIP/Target warehouse mapping not preconfigured.  
**How to avoid:** Include warehouse readiness checklist in plan wave 0.  
**Warning signs:** Manual warehouse fixes during walkthrough.

### Pitfall 3: Using only one report for MFG-03
**What goes wrong:** Either too much detail (ledger only) or not enough causality (summary only).  
**Why it happens:** Report choice not aligned to audience.  
**How to avoid:** Keep D-05 + D-06 pairing: Stock Ledger + one summary report.  
**Warning signs:** Audience asks "where did this stock change come from?"

## Code Examples

Verified patterns from official/local sources:

### Stock ledger flow entry point
```python
# Source: local code `erpnext/stock/report/stock_ledger/stock_ledger.py`
def execute(filters=None):
	is_reposting_item_valuation_in_progress()
	columns = get_columns(filters)
	items = get_items(filters)
	sl_entries = get_stock_ledger_entries(filters, items)
```

### Stock balance invariant expectation
```python
# Source: local test `erpnext/stock/report/stock_balance/test_stock_balance.py`
self.assertAlmostEqual(row.bal_qty, row.opening_qty + row.in_qty - row.out_qty, msg)
self.assertAlmostEqual(row.bal_val, row.opening_val + row.in_val - row.out_val, msg)
```

## State of the Art

| Old Approach | Current Approach | When Changed | Impact |
|--------------|------------------|--------------|--------|
| Separate Scrap table in BOM | Secondary Items in ERPNext v16 docs | v16 documentation era | Plan should avoid obsolete scrap-only assumptions |
| Manual consumption-only patterns | Configurable backflush/consume-component strategies | modern ERPNext manufacturing docs | Demo can explain flexibility without custom workflow |

**Deprecated/outdated:**
- Treating BOM as frequently edited post-submit document is outdated; current practice is cancel/duplicate/re-submit for changes. [CITED: https://docs.frappe.io/erpnext/bill-of-materials]

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | `develop` branch behavior in this local repo mirrors Sonal demo environment behavior exactly | Standard Stack | Medium - minor differences in report fields/workflow |

## Open Questions (RESOLVED)

1. **Which summary report should pair with Stock Ledger for D-06?**
   - **Resolved decision:** Use **Stock Balance** as the default summary report paired with Stock Ledger.
   - **Reason:** It gives owner-friendly opening/in/out/balance visibility while Ledger provides voucher-level causality.
   - **Execution note:** Keep filters focused on the flagship item family and demo warehouses.

2. **Flagship motor family naming convention**
   - **Resolved decision:** Use concise English-first business labels with stable prefixes:
     - Item Groups: `Finished Motors`, `Accessories`, `Spare Parts`
     - Flagship family examples: `SM-FM-<family>-<spec>` for finished motors and `SM-COMP-<type>-<spec>` for key BOM components
   - **Reason:** Improves live narration clarity and keeps traceability consistent across masters, BOM, and reports.

## Environment Availability

| Dependency | Required By | Available | Version | Fallback |
|------------|------------|-----------|---------|----------|
| Node.js | GSD tooling/scripts during planning workflows | ✓ | v24.14.1 | — |
| npm | GSD tooling/scripts during planning workflows | ✓ | 11.11.0 | — |
| Python runtime | ERPNext/Frappe runtime and tests | ✗ (not in PATH) | — | Use existing running bench/site environment if already provisioned outside PATH |
| bench CLI | ERPNext test and admin commands | ✗ (not in PATH) | — | Use documented manual UI validation for this phase |

**Missing dependencies with no fallback:**
- None for Phase 03 planning itself (data/report workflow can still be planned and executed in UI).

**Missing dependencies with fallback:**
- `bench` and `python` in PATH for automated local test commands; fallback is manual ERP UI validation + dry-run checklist.

## Validation Architecture

### Test Framework
| Property | Value |
|----------|-------|
| Framework | Frappe/ERPNext Python test suite (`ERPNextTestSuite`) |
| Config file | no `pytest.ini` found; tests live under app modules |
| Quick run command | `bench --site <site> run-tests --app erpnext --module erpnext.stock.report.stock_balance.test_stock_balance` |
| Full suite command | `bench --site <site> run-tests --app erpnext` |

### Phase Requirements -> Test Map
| Req ID | Behavior | Test Type | Automated Command | File Exists? |
|--------|----------|-----------|-------------------|-------------|
| MFG-01 | Sonal-aligned item-group hierarchy exists | integration/manual | `bench --site <site> execute frappe.get_all --kwargs "{'doctype':'Item Group'}"` | ❌ Wave 0 |
| MFG-02 | Flagship BOM exists and is selectable in Work Order | integration/manual | `bench --site <site> execute frappe.get_all --kwargs "{'doctype':'BOM'}"` | ❌ Wave 0 |
| MFG-03 | Stock movement reflected in Stock Ledger + Stock Balance | integration/manual | `bench --site <site> run-tests --app erpnext --module erpnext.stock.report.stock_balance.test_stock_balance` | ✅ |

### Sampling Rate
- **Per task commit:** execute one focused report validation or module test.
- **Per wave merge:** dry-run one complete BOM -> Work Order -> stock report chain.
- **Phase gate:** both reports validated against same voucher sequence before `/gsd-verify-work`.

### Wave 0 Gaps
- [ ] Add manual validation checklist artifact in phase folder for MFG-01/MFG-02 UI checks.
- [ ] Confirm `bench` command availability in execution environment or document operator alternative.

## Security Domain

### Applicable ASVS Categories

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V2 Authentication | yes | Existing Frappe auth/session controls |
| V3 Session Management | yes | Frappe session middleware |
| V4 Access Control | yes | Role permissions on Item/BOM/Work Order/Stock reports |
| V5 Input Validation | yes | Doctype-level validation on masters and transactions |
| V6 Cryptography | no (phase scope) | No new crypto in this phase |

### Known Threat Patterns for ERP data-setup phases

| Pattern | STRIDE | Standard Mitigation |
|---------|--------|---------------------|
| Unauthorized master-data edits | Tampering | Restrict manufacturing/stock doctypes by role |
| Incorrect stock manipulation via manual entries | Tampering | Use approved transaction flow + audit via Stock Ledger |
| Overexposed financial/stock reports to demo users | Information Disclosure | Role-based report access and demo-only users |

## Sources

### Primary (HIGH confidence)
- Local ERPNext codebase modules for Item Group, BOM, Work Order, Stock Ledger, Stock Balance tests.  
- `https://docs.frappe.io/erpnext/item-group`  
- `https://docs.frappe.io/erpnext/bill-of-materials`  
- `https://docs.frappe.io/erpnext/work-order`  
- `https://docs.frappe.io/erpnext/stock-ledger`  

### Secondary (MEDIUM confidence)
- `https://docs.frappe.io/erpnext/manufacturing-reports`  
- `https://docs.frappe.io/books/stock-balance`

### Tertiary (LOW confidence)
- None.

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH - direct local code verification and official ERPNext docs alignment.
- Architecture: HIGH - requirements map directly to existing ERPNext manufacturing/stock flow.
- Pitfalls: MEDIUM - partially inferred from implementation constraints and demo context.

**Research date:** 2026-04-21  
**Valid until:** 2026-05-21
