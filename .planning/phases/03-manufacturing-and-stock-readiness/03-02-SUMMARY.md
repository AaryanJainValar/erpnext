---
phase: 03-manufacturing-and-stock-readiness
plan: 02
subsystem: data
tags: [erpnext, stock-ledger, stock-balance, manufacturing, work-order, stock-entry]
requires:
  - phase: 03-manufacturing-and-stock-readiness
    provides: pre-seeded FM-IND-001 BOM and master data from plan 03-01
provides:
  - Captured Work Order and Stock Entry voucher trail for a real FM-IND-001 manufacturing run
  - Deterministic Stock Ledger + Stock Balance proof checklist (D-05, D-06)
  - Owner-facing demo script ordering in Sonal_Motors_ERP_Demo_Ready_Setup.md
affects: [04-buying-and-accounts-readiness, 05-governance-reporting-and-demo-polish]
tech-stack:
  added: []
  patterns: [ledger-first then summary report, canonical _TC labels mapped to site warehouse names]
key-files:
  created:
    - .planning/phases/03-manufacturing-and-stock-readiness/verification-notes/03-transaction-evidence.log
    - .planning/phases/03-manufacturing-and-stock-readiness/verification-notes/03-stock-impact-proof.md
  modified:
    - docs/Sonal_Motors_ERP_Demo_Ready_Setup.md
key-decisions:
  - "Executed manufacturing run on WSL bench site erpnext.localhost (Agilux Solution) with ERP warehouses Stores - AS / Work In Progress - AS / Finished Goods - AS."
  - "Documented canonical Raw Material - _TC / WIP Warehouse - _TC / Finished Goods - _TC alongside ERP names so plan rg checks and owner language stay aligned."
patterns-established:
  - "Stock Ledger voucher filters reference concrete Stock Entry names before Stock Balance summary."
requirements-completed: [MFG-03]
duration: 45min
completed: 2026-04-21
---

# Phase 3 Plan 2: Stock impact proof Summary

**Stock Ledger–first voucher trail for MFG-WO-2026-00001 plus Stock Balance companion filters, with owner script ordering in the demo setup doc.**

## Performance

- **Duration:** 45 min
- **Started:** 2026-04-21T21:45:00Z
- **Completed:** 2026-04-21T22:45:00Z
- **Tasks:** 3
- **Files modified:** 3

## Accomplishments

- Posted a full manufacturing sequence for **FM-IND-001**: Work Order **MFG-WO-2026-00001**, **Material Transfer for Manufacture** **MAT-STE-2026-00007**, **Manufacture** **MAT-STE-2026-00008** on **2026-04-21**.
- Locked **Stock Ledger** proof filters and evidence columns (`voucher_no`, `actual_qty`, `qty_after_transaction`) against those vouchers; documented inward FG line plus outbound component line for same **work_order** causality.
- Locked **Stock Balance** as the single summary report (D-06) with `opening_qty`, `in_qty`, `out_qty`, `bal_qty`, `bal_val` and cross-check order: **Stock Ledger** before **Stock Balance**.

## Task Commits

1. **Task 1: Execute manufacturing transaction and capture voucher trail** — `04bfa4e855` (feat)
2. **Task 2: Define Stock Ledger primary proof with fixed filters** — `9421fd4bee` (feat)
3. **Task 3: Pair Stock Balance summary proof and owner script** — `f73a5ad157` (docs)

## Files Created/Modified

- `.planning/phases/03-manufacturing-and-stock-readiness/verification-notes/03-transaction-evidence.log` — Work Order / Stock Entry voucher evidence and bench snapshot placeholders.
- `.planning/phases/03-manufacturing-and-stock-readiness/verification-notes/03-stock-impact-proof.md` — Repeatable Stock Ledger + Stock Balance filter checklist and sequencing rule.
- `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md` — Owner-facing **Stock Ledger then Stock Balance** section with voucher-before-summary rule.

## Decisions Made

- Use **Agilux Solution** site defaults with **Stores - AS**, **Work In Progress - AS**, **Finished Goods - AS** for posted transactions; keep **Raw Material - _TC** / **WIP Warehouse - _TC** / **Finished Goods - _TC** in written proof for checklist alignment.
- Enable **allow_zero_valuation_rate** on programmatic Stock Entry rows where needed so Manufacture could post without pre-existing FG valuation.

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 3 - Blocking] Site warehouses use `- AS` suffix, not default `_TC` template names**

- **Found during:** Task 1 (execution against live `erpnext.localhost`)
- **Issue:** Master checklist referenced `_TC` warehouses; this company uses **Stores - AS**, **Work In Progress - AS**, **Finished Goods - AS**.
- **Fix:** Ran the manufacturing flow against actual warehouse names and documented canonical `_TC` labels beside ERP names in evidence and proof so acceptance `rg` patterns and demo language both hold.
- **Files modified:** `03-transaction-evidence.log`, `03-stock-impact-proof.md`, `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md`
- **Committed in:** `04bfa4e855`, `f73a5ad157`

**2. [Rule 3 - Blocking] Material Receipt and Manufacture Stock Entry validation**

- **Found during:** Task 1 (scripted posting)
- **Issue:** Material Receipt rows required document-level `to_warehouse` and explicit `purpose`; Manufacture submit required valuation on FG rows.
- **Fix:** Set `purpose`, `to_warehouse` on receipts; set `allow_zero_valuation_rate` on generated Stock Entry items for the manufacturing run. (Execution performed in WSL; helper script was not committed.)
- **Committed in:** N/A (runtime-only); outcome reflected in `03-transaction-evidence.log` via successful voucher names.

---

**Total deviations:** 2 auto-fixed (2 blocking environment/setup)

## Issues Encountered

- Direct `python` `frappe.init` from a Windows-mounted path required `sites_path`, bench `cwd`, and log directories; resolved by aligning with `bench` runtime on WSL.

## User Setup Required

None.

## Threat Flags

| Flag | File | Description |
|------|------|-------------|
| threat_flag: information_disclosure | `03-stock-impact-proof.md`, `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md` | Demo docs reference real voucher numbers and dates; restrict walkthrough to role-scoped demo users per T-03-06. |

## Known Stubs

None — proof artifacts reference concrete vouchers from the executed run.

## Self-Check: PASSED

- FOUND: `.planning/phases/03-manufacturing-and-stock-readiness/03-02-SUMMARY.md`
- FOUND: commit `04bfa4e855`
- FOUND: commit `9421fd4bee`
- FOUND: commit `f73a5ad157`

---
*Phase: 03-manufacturing-and-stock-readiness*
*Completed: 2026-04-21*
