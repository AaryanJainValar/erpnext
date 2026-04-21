# Phase 4 — Pattern Map (PATTERN MAPPING COMPLETE)

**Purpose:** Align Phase 4 file roles with existing Sonal demo patterns (Phase 2–3).

## Analog: documentation + verification trail

| New / updated artifact | Closest existing analog | Notes |
|------------------------|-------------------------|--------|
| `verification-notes/04-procurement-evidence.log` | `03-manufacturing-and-stock-readiness/verification-notes/03-master-data-execution.log` | Same “paste bench output + doc names” evidence style |
| `verification-notes/04-accounts-evidence.log` | `03-manufacturing-and-stock-readiness/verification-notes/03-transaction-evidence.log` | Transaction names and links for demo proof |
| `verification-notes/04-accounts-payment-proof.md` | `03-manufacturing-and-stock-readiness/verification-notes/03-stock-impact-proof.md` | Fixed filter / navigation checklist for owner demo |
| Updates to `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md` | Phase 3 edits to same file | Tier A Buying + Accounts bullets; pre-seed checklist rows |
| Updates to `docs/Sonal_Motors_Live_Flow_Runbook.md` | Existing FLOW-04..06 steps | Insert **Buying sidebar** (MR→PO) and reinforce **GST callouts** on invoice |

## Analog: ERP modules (read-only reference)

| Area | Code path (reference) | Role |
|------|------------------------|------|
| Buying | `erpnext/buying/` | MR/PO doctypes — no fork required |
| Accounts | `erpnext/accounts/` | SI, PE, AR reports — standard navigation |

## Data flow (demo)

`Supplier` → `Material Request` → `Purchase Order` (procurement confidence)

`Delivery Note` → `Sales Invoice` → `Payment Entry` + AR/Party Ledger (cash confidence)

GST: **Company + Item/Invoice taxes** → narrative only for returns.

---

*Phase 04 — buying-and-accounts-readiness*
