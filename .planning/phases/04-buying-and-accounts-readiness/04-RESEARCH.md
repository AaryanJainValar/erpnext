# Phase 4: Buying and Accounts Readiness — RESEARCH

## RESEARCH COMPLETE

**Question:** What do we need to know to plan procurement + accounts demo readiness well?

**Answer:** Use standard ERPNext **Buying** and **Accounts** surfaces only; align backup naming with the existing live-flow runbook; tie procurement items to Phase 3 BOM components; keep GST explanation at invoice + company master level.

---

## ERPNext procurement path (BUY-01)

| Topic | Resolution |
|-------|------------|
| Primary chain | **Material Request → Purchase Order** per D-01. RFQ and Supplier Quotation exist in ERPNext but stay **out of the v1 demo script** to protect time. |
| Creating PO from MR | Use **Create > Purchase Order** from submitted MR, or link MR lines on PO — both are standard; planner/executor picks the path supported on the target site version. |
| Supplier master | Create **Supplier** (e.g. `Sonal Demo Supplier`) with India fields as required by company configuration; mirror the “demo customer” pattern from selling. |
| Item to buy | Purchase a **BOM-line component** already in master data (e.g. `SPR-BEARING-6204`) so procurement visibly **feeds manufacturing context** per CONTEXT code_context. |
| Warehouses | Use the same stock receiving warehouse family as other demo stock (e.g. `Stores - _TC` or site-local equivalent documented in Phase 3 notes). |
| Backup naming | Parallel to `QT-BKP-SM-LL-YYYYMMDD-01`: **`MR-BKP-SM-LL-YYYYMMDD-01`**, **`PO-BKP-SM-LL-YYYYMMDD-01`** — submitted backups for handoff if live creation fails. |

---

## Accounts and payment path (ACC-01)

| Topic | Resolution |
|-------|------------|
| Invoice → payment | Runbook already defines **FLOW-05 / FLOW-06** with `SI-BKP-SM-LL-YYYYMMDD-01` and **`PE-BKP-SM-LL-YYYYMMDD-01`**. Phase 4 **validates or creates** these backups and captures allocation evidence. |
| Supporting view | **Accounts Receivable** or **Party Ledger** for `Sonal Demo Customer` — pick one report that shows outstanding/cleared against invoice (D-05). |
| Outstanding check | After invoice submit, Sales Invoice **Outstanding Amount** must be non-zero before payment; after PE, must match expected cleared state. |

---

## GST / compliance (ACC-02)

| Topic | Resolution |
|-------|------------|
| On-invoice proof | Show **Item Wise Tax** / tax table on submitted Sales Invoice with CGST/SGST or IGST as configured. |
| Company context | **Company** GSTIN and address on invoice print or form — owner-language: “GST-ready invoice from registered company.” |
| Out of scope | **No** live GSTR-1/3B filing demo; one compliance sentence: returns generated from posted invoices (D-08). |

---

## Validation Architecture

Phase 4 validation is **evidence-first** (grep-able logs and markdown checklists), not greenfield unit tests.

| Dimension | Approach |
|-----------|----------|
| Document trail | `verification-notes/*.log` contains `bench --site <site> execute frappe.get_doc` / `get_all` outputs or pasted JSON for MR, PO, SI, PE names. |
| Doc sync | `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md` and `docs/Sonal_Motors_Live_Flow_Runbook.md` include the same backup **name stems** as logs. |
| Regression | Optional: `bench --site <site> run-tests --module erpnext.buying --module erpnext.accounts` after substantive core edits (not required for doc-only tasks). |

---

## Risks / constraints

- **Site naming:** Warehouse and company codes may differ (`_TC` vs `AS`); executor must resolve against live site and document in verification notes (same pattern as Phase 3).
- **GST templates:** Item/company must have valid tax templates for India; executor validates on site before demo.
- **No custom Python** for demo unless strictly necessary — prefer Desk setup and seeds.

---

*Phase 04 — buying-and-accounts-readiness*
