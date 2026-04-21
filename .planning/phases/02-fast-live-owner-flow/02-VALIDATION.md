---
phase: 2
slug: fast-live-owner-flow
status: draft
nyquist_compliant: true
wave_0_complete: true
created: 2026-04-21
---

# Phase 2 — Validation Strategy

> Per-phase validation contract for feedback sampling during execution.

---

## Test Infrastructure

| Property | Value |
|----------|-------|
| **Framework** | Frappe/ERPNext built-in test runner |
| **Config file** | `pyproject.toml` |
| **Quick run command** | `bench --site <site> run-tests --module erpnext.selling.doctype.sales_order.test_sales_order --lightmode` |
| **Full suite command** | `bench --site <site> run-tests` |
| **Estimated runtime** | ~120-300 seconds |

---

## Sampling Rate

- **After every task commit:** Run impacted module quick test
- **After every plan wave:** Run full suite command
- **Before `/gsd-verify-work`:** Full suite must be green
- **Max feedback latency:** 300 seconds

---

## Per-Task Verification Map

| Task ID | Plan | Wave | Requirement | Threat Ref | Secure Behavior | Test Type | Automated Command | File Exists | Status |
|---------|------|------|-------------|------------|-----------------|-----------|-------------------|-------------|--------|
| 02-01-01 | 01 | 1 | FLOW-01, FLOW-02 | T-2-01 | Use standard mapped-doc flow for quotation to sales order | integration | `bench --site <site> run-tests --module erpnext.selling.doctype.quotation.test_quotation --lightmode` | ✅ | ⬜ pending |
| 02-01-02 | 01 | 1 | FLOW-03 | T-2-02 | Work Order/BOM execution with stock impact and controlled fallback | integration | `bench --site <site> run-tests --module erpnext.manufacturing.doctype.work_order.test_work_order --lightmode` | ✅ | ⬜ pending |
| 02-02-01 | 02 | 2 | FLOW-04 | T-2-03 | Dispatch continuity via Delivery Note with traceable links | integration | `bench --site <site> run-tests --module erpnext.stock.doctype.delivery_note.test_delivery_note --lightmode` | ✅ | ⬜ pending |
| 02-02-02 | 02 | 2 | FLOW-05 | T-2-04 | Sales Invoice generation from order/delivery without link breakage | integration | `bench --site <site> run-tests --module erpnext.accounts.doctype.sales_invoice.test_sales_invoice --lightmode` | ✅ | ⬜ pending |
| 02-02-03 | 02 | 2 | FLOW-06 | T-2-05 | Payment Entry correctly allocates against invoice | integration | `bench --site <site> run-tests --module erpnext.accounts.doctype.payment_entry.test_payment_entry --lightmode` | ✅ | ⬜ pending |

*Status: ⬜ pending · ✅ green · ❌ red · ⚠ flaky*

---

## Wave 0 Requirements

- [x] Existing infrastructure covers all phase requirements.

---

## Manual-Only Verifications

| Behavior | Requirement | Why Manual | Test Instructions |
|----------|-------------|------------|-------------------|
| Owner-language walkthrough and value callouts at each step | FLOW-01..06 narrative constraint | Communication quality is presentation behavior, not unit-testable | Run a full rehearsal; validate each step includes one business-value statement and no deep technical narration. |
| Fallback switch decision timing in live demo | FLOW continuity under failure | Runtime decision threshold is operational | For each step, simulate a validation failure and confirm one retry then backup-doc switch. |

---

## Validation Sign-Off

- [x] All tasks have `<automated>` verify or Wave 0 dependencies
- [x] Sampling continuity: no 3 consecutive tasks without automated verify
- [x] Wave 0 covers all MISSING references
- [x] No watch-mode flags
- [x] Feedback latency < 300s
- [x] `nyquist_compliant: true` set in frontmatter

**Approval:** pending
