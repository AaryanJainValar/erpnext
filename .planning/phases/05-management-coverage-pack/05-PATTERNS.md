# Phase 05: management-coverage-pack - Pattern Map

**Mapped:** 2026-04-21
**Files analyzed:** 4
**Analogs found:** 4 / 4

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|---|---|---|---|---|
| `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md` | config | transform | `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md` | exact |
| `docs/Sonal_Motors_Live_Flow_Runbook.md` | utility | request-response | `docs/Sonal_Motors_Live_Flow_Runbook.md` | exact |
| `.planning/phases/05-management-coverage-pack/verification-notes/05-management-coverage-checklist.md` | test | batch | `.planning/phases/03-manufacturing-and-stock-readiness/verification-notes/03-data-readiness-checklist.md` | role-match |
| `.planning/phases/05-management-coverage-pack/verification-notes/05-management-scenario-evidence.log` | test | transform | `.planning/phases/04-buying-and-accounts-readiness/verification-notes/04-procurement-evidence.log` | exact |

## Pattern Assignments

### `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md` (config, transform)

**Analog:** `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md`

**Section + anchor hierarchy pattern** (lines 22-36):
```markdown
## Demo scope from owner brief

### Tier A (must show in owner demo)

1. Stock
2. Manufacturing
3. Buying
4. Selling
5. Accounts

### Tier B (strong differentiators)

6. CRM
7. Quality
```

**Deterministic backup naming family pattern** (lines 89-105):
```markdown
## Required backup documents for deterministic continuity (FLOW-01 to FLOW-03)

- `QT-BKP-SM-LL-YYYYMMDD-01` - submitted Quotation for flagship item/customer
- `SO-BKP-SM-LL-YYYYMMDD-01` - submitted Sales Order linked to matching context
- `WO-BKP-SM-LL-YYYYMMDD-01` - submitted Work Order with valid BOM and warehouse setup
...
Use the same naming family `SM-LL-YYYYMMDD-01` in live and backup records for traceability.
```

**Module storyboard depth pattern** (lines 76-87):
```markdown
## Buying readiness (Tier A — procurement) — BUY-01

- **Demo path:** **Material Request** → **Purchase Order** ...
- **Pre-seed before session:** Supplier **`Sonal Demo Supplier`**; submitted backup documents ...
- **Evidence / operator log:** `.planning/phases/04-buying-and-accounts-readiness/verification-notes/04-procurement-evidence.log`
...
## Accounts and GST readiness (Tier A) — ACC-01, ACC-02
- **Cash chain:** Show **Sales Invoice** → **Payment Entry** ...
```

---

### `docs/Sonal_Motors_Live_Flow_Runbook.md` (utility, request-response)

**Analog:** `docs/Sonal_Motors_Live_Flow_Runbook.md`

**Owner-language callout + fallback trigger structure** (lines 18-30):
```markdown
## Step 1 - FLOW-01: Create Quotation
...
- **Owner-language callout:** "This is where we lock customer intent clearly..."
- **Fallback trigger:** Validation blocks submit ... after one correction retry
- **Backup handoff:** Open pre-created backup quotation `QT-BKP-SM-LL-YYYYMMDD-01` ...
```

**One-retry continuity guardrail pattern** (lines 150-154):
```markdown
## Continuity guardrail

- Maximum retries per step: **1**
- Second failure at same step: **switch to backup immediately**
- Never restart the full chain live; continue from the backup artifact to protect demo flow continuity.
```

**Cross-module addendum style for side scenarios** (lines 76-85):
```markdown
## Buying addendum (BUY-01) — show before dispatch if time allows
...
- **Story:** A **Material Request** records internal material need; a **Purchase Order** commits supplier supply.
- **Backup handoff:** If live MR or PO submit fails after **one retry** ... fallback to submitted backups ...
- **Owner-language callout:** "This is where incoming material becomes visible and accountable ..."
```

---

### `.planning/phases/05-management-coverage-pack/verification-notes/05-management-coverage-checklist.md` (test, batch)

**Analog:** `.planning/phases/03-manufacturing-and-stock-readiness/verification-notes/03-data-readiness-checklist.md`

**Checklist heading + grouped validation blocks pattern** (lines 1-9, 25-37):
```markdown
# Phase 03 Data Readiness Checklist

## Submitted Default BOM (pre-seed required before demo)
...
## Executable Validation Runbook

1. Confirm flagship item exists and default BOM is linked:
...
5. Confirm execution evidence:
   - Cross-check `03-master-data-execution.log` for `TASK2_BOM_VERIFY` and `TASK2_DEFAULT_BOM_LINK`.
```

**Deterministic entity list pattern** (lines 10-17):
```markdown
## BOM Component Matrix (exactly 6)

1. `SPR-ROTOR-001`
2. `SPR-STATOR-001`
3. `SPR-SHAFT-001`
4. `SPR-BEARING-6204`
```

---

### `.planning/phases/05-management-coverage-pack/verification-notes/05-management-scenario-evidence.log` (test, transform)

**Analog:** `.planning/phases/04-buying-and-accounts-readiness/verification-notes/04-procurement-evidence.log`

**Template-first evidence logging pattern** (lines 1-8):
```markdown
# Phase 04 — Procurement evidence (BUY-01)
...
**OPERATOR_NOTE:** ... replace the **TEMPLATE** blocks with real ... output.
**Resolved party:** Supplier display name **`Sonal Demo Supplier`**
```

**Expected-state block + machine-readable excerpt pattern** (lines 17-37):
```markdown
## Expected Material Request — MR-BKP-SM-LL-20260421-01
- **name:** MR-BKP-SM-LL-20260421-01
- **docstatus:** 1
...
```json
{"doctype":"Material Request","name":"MR-BKP-SM-LL-20260421-01","docstatus":1,...}
```
```

**Verification command footer pattern** (lines 43-50):
```markdown
## Bench commands (paste output above when run)

bench --site <site> execute frappe.get_all --kwargs "{'doctype':'Supplier',...}"
bench --site <site> execute frappe.get_all --kwargs "{'doctype':'Material Request',...}"
```

## Shared Patterns

### Anchor-first navigation
**Source:** `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md`  
**Apply to:** New Tier A/Tier B management coverage sections in setup doc
```markdown
## Demo scope from owner brief
### Tier A (must show in owner demo)
### Tier B (strong differentiators)
```

### Continuity-safe fallback language
**Source:** `docs/Sonal_Motors_Live_Flow_Runbook.md`  
**Apply to:** CRM and Quality scenario blocks in management pack
```markdown
- **Fallback trigger:** ... after one correction retry
- **Backup handoff:** Open pre-created backup ...
```

### Deterministic naming family
**Source:** `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md`, `docs/Sonal_Motors_Live_Flow_Runbook.md`  
**Apply to:** CRM/Quality seed examples and evidence references
```markdown
Use the same naming family `SM-LL-YYYYMMDD-01` in live and backup records for traceability.
```

### Verification-note structure
**Source:** `.planning/phases/03-manufacturing-and-stock-readiness/verification-notes/03-data-readiness-checklist.md`, `.planning/phases/04-buying-and-accounts-readiness/verification-notes/04-procurement-evidence.log`  
**Apply to:** Any new Phase 05 checklist/evidence artifacts
```markdown
## Executable Validation Runbook
1. Confirm ...
2. Confirm ...
```

## No Analog Found

None. All likely Phase 05 files have strong in-repo analogs.

## Metadata

**Analog search scope:** `docs/`, `.planning/phases/03-manufacturing-and-stock-readiness/verification-notes/`, `.planning/phases/04-buying-and-accounts-readiness/verification-notes/`  
**Files scanned:** 6  
**Pattern extraction date:** 2026-04-21
