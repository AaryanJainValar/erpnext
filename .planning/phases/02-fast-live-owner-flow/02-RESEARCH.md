# Phase 2: Fast Live Owner Flow - Research

**Researched:** 2026-04-21  
**Domain:** ERPNext transactional demo orchestration (Selling + Manufacturing + Stock + Accounts)  
**Confidence:** HIGH

## User Constraints (from CONTEXT.md)

### Locked Decisions
- **D-01:** Keep the primary live walkthrough on the strict core chain: Quotation -> Sales Order -> Work Order -> Delivery Note -> Sales Invoice -> Payment Entry.
- **D-02:** Use pre-created backup documents as fallback if any live step fails, so the sequence still completes.
- **D-03:** Target a 20+ minute walkthrough window to allow fuller explanation depth.
- **D-04:** Show compact but real manufacturing execution (not status-only), including visible stock impact.
- **D-05:** Use one flagship BOM/work-order scenario in the live run.
- **D-06:** Use a hybrid data strategy: pre-seed key master data and backups, but execute core transaction chain actions live.
- **D-07:** Apply a strict demo prefix/naming convention across chain documents for clear traceability during walkthrough.
- **D-08:** Use document-chain-first storytelling with short business-value callouts at each stage.
- **D-09:** Narrate in owner business language only; avoid technical internal detail in the live script.

### Claude's Discretion
- Final fallback trigger criteria per step can be tuned during planning, as long as continuity remains guaranteed.
- Exact naming prefix format may be finalized during planning while preserving strict traceability intent.

### Deferred Ideas (OUT OF SCOPE)
None - discussion stayed within phase scope.

<phase_requirements>
## Phase Requirements

| ID | Description | Research Support |
|----|-------------|------------------|
| FLOW-01 | User can create Quotation for motor product line | Standard quoting setup + required master-data pre-seeding and fallback document strategy |
| FLOW-02 | User can convert Quotation to Sales Order | Verified Quotation->Sales Order mapping path + prerequisite validations |
| FLOW-03 | User can create and execute Work Order from BOM-linked item | Verified SO->WO creation path and BOM/work-order warehouse prerequisites |
| FLOW-04 | User can complete dispatch via Delivery Note | Verified SO->DN flow and stock-ledger impact points |
| FLOW-05 | User can create Sales Invoice from delivery/order | Verified DN/SO->SI mapping paths and owner-facing billing status checkpoints |
| FLOW-06 | User can record Payment Entry against invoice | Verified SI->Payment Entry flow and allocation behavior |
</phase_requirements>

## Summary

Phase 2 should be planned as a **demo execution phase**, not a deep customization phase. The repository already contains the standard ERPNext flow methods for each handoff (Quotation->Sales Order, Sales Order->Work Order, Sales Order->Delivery Note, Delivery Note/Sales Order->Sales Invoice, and invoice/order->Payment Entry). [VERIFIED: codebase rg/read]  

The highest planning risk is not missing code; it is **live-demo fragility**: missing prerequisite master data (BOM, warehouses, customer/item defaults), document validation failures mid-walkthrough, and losing continuity if a single step blocks. The plan must therefore include (1) pre-flight data readiness checks, (2) deterministic naming/prefixing for traceability, and (3) per-step fallback triggers with pre-created backup documents. [VERIFIED: phase context + docs/Sonal_Motors_Developer_Demo_Guide.md]

Business storytelling is an explicit requirement. Plan tasks should include owner-language narrative prompts per transaction step and a strict cap on technical depth during the live run. [VERIFIED: 02-CONTEXT.md]

**Primary recommendation:** Use standard ERPNext document creation paths with a scripted pre-flight + fallback matrix; do not add custom business logic in this phase. [VERIFIED: codebase + context]

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Quotation creation (FLOW-01) | API / Backend | Browser / Client | Doc validation and persistence are server-owned; UI is input surface. |
| Quotation -> Sales Order conversion (FLOW-02) | API / Backend | Browser / Client | Mapping logic lives in whitelisted server methods. |
| Sales Order -> Work Order with BOM (FLOW-03) | API / Backend | Database / Storage | WO/BOM validation and stock/manufacturing status updates are backend + DB transactions. |
| Dispatch via Delivery Note (FLOW-04) | API / Backend | Database / Storage | Delivery submit posts stock ledger and updates linked document status. |
| Invoice creation from order/delivery (FLOW-05) | API / Backend | Database / Storage | Invoice posting and receivable updates are accounting backend operations. |
| Payment recording (FLOW-06) | API / Backend | Database / Storage | Payment Entry allocation and ledger movements are server-side accounting logic. |
| Live owner narrative and pacing | Browser / Client | — | Presenter-facing flow control and language discipline are operational/UI behavior, not backend logic. |

## Project Constraints (from .cursor/rules/)

- No `.cursor/rules/` directory was found in this workspace at research time. [VERIFIED: Glob search]

## Standard Stack

### Core
| Library / System | Version | Purpose | Why Standard |
|---------|---------|---------|--------------|
| ERPNext app | `17.0.0-dev` | End-to-end business transaction chain | Flow methods and doctypes already exist in-repo; aligns with "standard ERPNext-first" phase intent. [VERIFIED: `erpnext/__init__.py`] |
| Frappe Framework (bundled) | repo-coupled with ERPNext branch | DocType, workflow, permissions, mapping APIs | All conversion actions use native `frappe.whitelist` + `get_mapped_doc` patterns. [VERIFIED: doctype source files] |

### Supporting
| Library / System | Version | Purpose | When to Use |
|---------|---------|---------|-------------|
| Standard ERPNext docs | current docs site | Operator-facing demo runbook decisions | Use to confirm canonical process semantics for sales/manufacturing/accounting flow. [CITED: https://docs.frappe.io/erpnext/] |
| Existing project docs (`docs/Sonal_*`) | project-local | Sonal-specific narrative and checklist | Use for pre-flight setup, script sequencing, and owner promise alignment. [VERIFIED: project docs] |

### Alternatives Considered
| Instead of | Could Use | Tradeoff |
|------------|-----------|----------|
| Standard document chain | Custom server script/workflow shortcuts | Faster clicks but higher failure risk and violates clarity-first/standard-first strategy. |
| Live-only run with no backups | Entirely pre-recorded/pre-created chain | Lower runtime risk but fails "execute core actions live" requirement intent. |

**Installation:**  
No new package installation required for this phase. [VERIFIED: phase scope + repo state]

## Architecture Patterns

### System Architecture Diagram

```text
Presenter (owner-language script + naming convention)
  -> Quotation (live create)
     -> Sales Order (convert)
        -> Work Order (from SO/BOM)
           -> Stock Entry / WO execution (manufacturing proof)
              -> Delivery Note (dispatch)
                 -> Sales Invoice (billing)
                    -> Payment Entry (receipt)
                       -> Ledger/Status/Traceability review

Fallback control at each arrow:
if live step fails -> load pre-created backup doc for same step -> continue chain
```

### Recommended Project Structure
```text
.planning/phases/02-fast-live-owner-flow/
├── 02-CONTEXT.md      # locked decisions and narrative constraints
├── 02-PLAN.md         # execution plan (to be produced by planner)
└── 02-RESEARCH.md     # this file
```

### Pattern 1: Native document mapping for chain continuity
**What:** Use ERPNext's built-in mapped-doc creation actions between sales/manufacturing/accounting documents. [VERIFIED: codebase]  
**When to use:** Every FLOW-01..FLOW-06 handoff in the live chain.  
**Example:**
```python
# Source: erpnext/selling/doctype/quotation/quotation.py
@frappe.whitelist()
def make_sales_order(source_name, target_doc=None, args=None):
    return _make_sales_order(source_name, target_doc, args=args)
```

### Pattern 2: Manufacturing proof via submitted Work Order + stock movement
**What:** Demonstrate real manufacturing by submitting/processing Work Order and showing produced/material-transferred quantities and stock implications. [VERIFIED: codebase + docs]  
**When to use:** FLOW-03 and success criteria #2.  
**Example:**
```python
# Source: erpnext/manufacturing/doctype/work_order/work_order.py
def on_submit(self):
    self.update_ordered_qty()
    self.update_reserved_qty_for_production()
```

### Anti-Patterns to Avoid
- **Custom shortcut script for chain jumps:** skips natural traceability and increases demo/debug complexity.
- **Unsafeguarded live-only run:** no fallback docs means one validation error can collapse entire demo.
- **Over-technical narration:** violates locked decision D-09 and harms owner-value communication.

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Quotation->Sales Order conversion | Custom SQL/data-copy scripts | Built-in mapped action (`make_sales_order`) | Handles field mapping and validations consistently. |
| SO->Delivery/Invoice linking | Manual linking logic | Built-in `make_delivery_note` / `make_sales_invoice` actions | Preserves reference integrity and billing/delivery status math. |
| Invoice payment allocation | Manual GL entry choreography | `get_payment_entry` generated `Payment Entry` | Correctly handles outstanding, account selection, and references. |
| Work-order material reservation math | Custom stock logic | Native Work Order + Stock Entry flow | Prevents stock/overproduction edge-case bugs. |

**Key insight:** This phase wins by operational reliability, not code novelty; custom logic increases failure surface in a live owner demo.

## Common Pitfalls

### Pitfall 1: Work Order cannot proceed in live demo
**What goes wrong:** Work Order creation/submission fails due to BOM/warehouse/defaults gaps.  
**Why it happens:** Prerequisites are not validated before the session.  
**How to avoid:** Add a pre-flight checklist task for BOM, source/WIP/FG warehouses, and item defaults.  
**Warning signs:** "BOM not found", "Warehouse required", or invalid SO linkage errors.

### Pitfall 2: Dispatch/invoice steps break sequence
**What goes wrong:** Delivery Note/Sales Invoice creation cannot proceed due to partial state mismatch.  
**Why it happens:** Prior step submitted with incomplete references or stock conditions.  
**How to avoid:** Add checkpoint verification after each submit: status + next action availability.  
**Warning signs:** Missing "Create" options or "already invoiced/delivered" inconsistencies.

### Pitfall 3: Payment step loses business narrative
**What goes wrong:** Team explains accounting internals instead of owner value.  
**Why it happens:** No scripted callout language per step.  
**How to avoid:** Include one business-value sentence per document transition in plan artifacts.  
**Warning signs:** Presenter starts discussing ledger internals during core flow.

## Code Examples

### Quotation -> Sales Order
```python
# Source: erpnext/selling/doctype/quotation/quotation.py
@frappe.whitelist()
def make_sales_order(source_name, target_doc=None, args=None):
    return _make_sales_order(source_name, target_doc, args=args)
```

### Sales Order -> Delivery Note
```python
# Source: erpnext/selling/doctype/sales_order/sales_order.py
@frappe.whitelist()
def make_delivery_note(source_name, target_doc=None, kwargs=None):
    # mapped conversion logic
    ...
```

### Invoice/Order -> Payment Entry
```python
# Source: erpnext/accounts/doctype/payment_entry/payment_entry.py
@frappe.whitelist()
def get_payment_entry(dt, dn, party_amount=None, bank_account=None, ...):
    pe = frappe.new_doc("Payment Entry")
    ...
```

## State of the Art

| Old Approach | Current Approach | When Changed | Impact |
|--------------|------------------|--------------|--------|
| Ad-hoc manual sales/manufacturing doc creation | Native mapped-doc workflows across chain | Current ERPNext standard docs | Faster, safer document linkage and auditability in demos. [CITED: docs.frappe.io/erpnext/*] |
| Optional stock ledger mutability assumptions | Immutable ledger behavior in v13+ noted in docs | v13+ | Requires cleaner reversal/cancellation handling during rehearsals. [CITED: https://docs.frappe.io/erpnext/delivery-note] |

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | A short live owner session target should stay near ~20-30 minutes to preserve clarity and confidence. [ASSUMED] | Summary / planning guidance | Low-medium; affects pacing but not technical feasibility. |

## Open Questions (RESOLVED)

1. **Fallback trigger thresholds**  
   - **RESOLVED:** At each live step, allow one corrective retry for recoverable validation errors. If unresolved after that retry, switch immediately to the pre-created backup document for that step and continue the chain.  
   - **Execution rule:** Do not spend more than one fallback attempt per step during live demo.

2. **Naming convention final format**  
   - **RESOLVED:** Use deterministic prefix `SM-DEMO-02-{STEP}-{NN}` across chain docs where `{STEP}` is one of `QT`, `SO`, `WO`, `DN`, `SI`, `PE` and `{NN}` is two-digit sequence.  
   - **Execution rule:** Apply the same prefix family across all linked documents for owner-visible traceability.

## Environment Availability

Step 2.6: SKIPPED (phase is primarily configuration/data/script execution within existing ERPNext stack; no new external dependency identified).

## Validation Architecture

### Test Framework
| Property | Value |
|----------|-------|
| Framework | Frappe/ERPNext Python test suite (pytest-style test modules in repo) [VERIFIED: `erpnext/**/test_*.py`] |
| Config file | `pyproject.toml` not discoverable in workspace root; no `pytest.ini` found in repo root [VERIFIED: Glob] |
| Quick run command | `bench --site <site> run-tests --module erpnext.selling.doctype.sales_order.test_sales_order --lightmode` [VERIFIED: `.github/workflows/run-individual-tests.yml`] |
| Full suite command | `bench --site <site> run-tests` [ASSUMED] |

### Phase Requirements -> Test Map
| Req ID | Behavior | Test Type | Automated Command | File Exists? |
|--------|----------|-----------|-------------------|-------------|
| FLOW-01 | Create Quotation | integration | `bench --site <site> run-tests --module erpnext.selling.doctype.quotation.test_quotation --lightmode` | ✅ |
| FLOW-02 | Convert to Sales Order | integration | `bench --site <site> run-tests --module erpnext.selling.doctype.sales_order.test_sales_order --lightmode` | ✅ |
| FLOW-03 | Create/execute Work Order from BOM item | integration | `bench --site <site> run-tests --module erpnext.manufacturing.doctype.work_order.test_work_order --lightmode` | ✅ |
| FLOW-04 | Create Delivery Note dispatch | integration | `bench --site <site> run-tests --module erpnext.stock.doctype.delivery_note.test_delivery_note --lightmode` | ✅ |
| FLOW-05 | Create Sales Invoice from order/delivery | integration | `bench --site <site> run-tests --module erpnext.accounts.doctype.sales_invoice.test_sales_invoice --lightmode` | ✅ |
| FLOW-06 | Record Payment Entry | integration | `bench --site <site> run-tests --module erpnext.accounts.doctype.payment_entry.test_payment_entry --lightmode` | ✅ |

### Sampling Rate
- **Per task commit:** run one impacted module test from table above.
- **Per wave merge:** run 2-3 critical chain modules (`sales_order`, `work_order`, `payment_entry`).
- **Phase gate:** full chain module set green before `/gsd-verify-work`.

### Wave 0 Gaps
- [ ] Add a dedicated scripted live-flow smoke test/checklist artifact for Quotation->Payment path (manual-executable runbook).
- [ ] Confirm exact site name and test invocation wrapper for this local environment.

## Security Domain

### Applicable ASVS Categories

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V2 Authentication | yes | Use existing Frappe auth/session and demo user accounts (no custom auth changes) |
| V3 Session Management | yes | Reuse platform session handling; avoid ad-hoc session shortcuts |
| V4 Access Control | yes | Role-based access via standard ERPNext roles; least privilege for demo users |
| V5 Input Validation | yes | Server-side DocType validation in standard submit/whitelist flows |
| V6 Cryptography | no (phase scope) | No new crypto introduced; use platform defaults |

### Known Threat Patterns for ERP transaction demos

| Pattern | STRIDE | Standard Mitigation |
|---------|--------|---------------------|
| Unauthorized transaction posting via over-privileged demo user | Elevation of Privilege | Create role-scoped demo users; avoid Administrator for live chain except setup |
| Data integrity drift from manual DB edits | Tampering | Use DocType workflows and mapped-doc APIs only |
| Incomplete audit narrative on payment state | Repudiation | Show linked document references and ledger-backed status fields |

## Sources

### Primary (HIGH confidence)
- Repo source files:
  - `erpnext/selling/doctype/quotation/quotation.py`
  - `erpnext/selling/doctype/sales_order/sales_order.py`
  - `erpnext/stock/doctype/delivery_note/delivery_note.py`
  - `erpnext/manufacturing/doctype/work_order/work_order.py`
  - `erpnext/accounts/doctype/payment_entry/payment_entry.py`
  - `erpnext/__init__.py`
- Project docs:
  - `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md`
  - `docs/Sonal_Motors_Developer_Demo_Guide.md`
  - `docs/Sonal_Motors_ERP_Pitch_Slides.md`

### Secondary (MEDIUM confidence)
- [https://docs.frappe.io/erpnext/quotation](https://docs.frappe.io/erpnext/quotation)
- [https://docs.frappe.io/erpnext/sales-order](https://docs.frappe.io/erpnext/sales-order)
- [https://docs.frappe.io/erpnext/work-order](https://docs.frappe.io/erpnext/work-order)
- [https://docs.frappe.io/erpnext/delivery-note](https://docs.frappe.io/erpnext/delivery-note)
- [https://docs.frappe.io/erpnext/sales-invoice](https://docs.frappe.io/erpnext/sales-invoice)
- [https://docs.frappe.io/erpnext/payment-entry](https://docs.frappe.io/erpnext/payment-entry)

### Tertiary (LOW confidence)
- None (LOW-confidence web-only claims were not used as decision anchors).

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH - directly verified in repository and official docs.
- Architecture: HIGH - flow methods and doctype transitions are explicit in source.
- Pitfalls: MEDIUM - partly from project guides and operational inference.

**Research date:** 2026-04-21  
**Valid until:** 2026-05-21
