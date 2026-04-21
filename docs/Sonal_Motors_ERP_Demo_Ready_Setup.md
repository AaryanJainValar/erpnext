# Sonal Motors ERP - Demo Ready Setup

This setup keeps the demo owner-friendly and continuity-safe. It combines pre-seeded preparation with live execution so the walkthrough feels real while staying stable under pressure.

## Already configured in this project

- App branding updated to **Sonal Motors ERP** in `erpnext/hooks.py`.
- Global app logo, splash image, and favicon switched to:
  - `/assets/erpnext/images/sonal-motors-logo.png`
- App launcher icon label/logo updated in:
  - `erpnext/desktop_icon/erpnext.json`
- Email footer branding switched to Sonal Motors website link.
- Company logo file placed at:
  - `erpnext/public/images/sonal-motors-logo.png`

## Hybrid strategy (pre-seeded + live)

- **Pre-seeded before session:** master data, BOM readiness, backup docs
- **Executed live in session:** Quotation -> Sales Order -> Work Order (front half), then continue chain
- **Reason:** the owner sees real work happen live without risking a broken sequence if one validation fails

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

### Tier C (later phase)

<!-- Keep for roadmap; not required for first owner demo -->
- Assets
- HR / Payroll
- Support

## Required pre-seeded master data

All manufacturing masters below are **pre-seeded required before demo** and are **not created live**.

### Item Group naming matrix (executed)

- `Finished Motors`
  - `Agriculture Motors`
  - `Industrial Motors`
  - `Domestic/Utility Motors`
- `Accessories`
- `Spare Parts`

### Item naming matrix (executed)

- Finished motor: `FM-IND-001`
- Spare parts: `SPR-ROTOR-001`, `SPR-STATOR-001`, `SPR-SHAFT-001`, `SPR-BEARING-6204`
- Accessories: `ACC-HOUSING-001`, `ACC-TERMINAL-001`

Prepare one flagship BOM-driven motor scenario:

- `FM-IND-001` mapped to submitted default BOM `BOM-FM-IND-001-001`
- Six understandable child components in BOM (all pre-seeded)
- Required manufacturing defaults pre-seeded before demo:
  - `Raw Material - _TC`
  - `WIP Warehouse - _TC`
  - `Finished Goods - _TC`
- Demo customer and price list ready for sales steps
- Item defaults aligned so Work Order creation does not stall

No live setup is performed in the owner walkthrough for Item Groups, Items, or flagship BOM.

## Buying readiness (Tier A — procurement) — BUY-01

- **Demo path:** **Material Request** → **Purchase Order** (standard ERPNext Buying). **RFQ** and **Supplier Quotation** are **out of scope** for the v1 live owner script; mention only if the audience asks.
- **Pre-seed before session:** Supplier **`Sonal Demo Supplier`**; submitted backup documents **`MR-BKP-SM-LL-YYYYMMDD-01`** (Material Request) and **`PO-BKP-SM-LL-YYYYMMDD-01`** (Purchase Order) with at least one line for **`SPR-BEARING-6204`** so procurement visibly supports the **BOM** story for `FM-IND-001`.
- **Evidence / operator log:** `.planning/phases/04-buying-and-accounts-readiness/verification-notes/04-procurement-evidence.log`

## Accounts and GST readiness (Tier A) — ACC-01, ACC-02

- **Cash chain:** Show **Sales Invoice** → **Payment Entry** with backup docs **`SI-BKP-SM-LL-YYYYMMDD-01`** and **`PE-BKP-SM-LL-YYYYMMDD-01`** when live steps fail (see runbook FLOW-05/FLOW-06).
- **Supporting view:** Open **Accounts Receivable** or **Party Ledger** for **`Sonal Demo Customer`** to prove billed vs collected in owner language.
- **GST on invoice:** Point to tax rows (CGST/SGST or IGST) and **Company GSTIN** on the invoice — **no live GSTR-1 / GSTR-3B filing demo** in v1; compliance one-liner: GST-ready postings in ERP are the base; statutory returns are generated from this data when your team runs the filing cycle.
- **Evidence:** `.planning/phases/04-buying-and-accounts-readiness/verification-notes/04-accounts-payment-proof.md`

## Required backup documents for deterministic continuity (FLOW-01 to FLOW-03)

Create and verify these backup artifacts before the owner session:

- `QT-BKP-SM-LL-YYYYMMDD-01` - submitted Quotation for flagship item/customer
- `SO-BKP-SM-LL-YYYYMMDD-01` - submitted Sales Order linked to matching context
- `WO-BKP-SM-LL-YYYYMMDD-01` - submitted Work Order with valid BOM and warehouse setup

**Buying and billing backups (extend the same family):**

- `MR-BKP-SM-LL-YYYYMMDD-01` - submitted Material Request (Buying)
- `PO-BKP-SM-LL-YYYYMMDD-01` - submitted Purchase Order to `Sonal Demo Supplier` including `SPR-BEARING-6204`
- `DN-BKP-SM-LL-YYYYMMDD-01` - submitted Delivery Note (runbook FLOW-04)
- `SI-BKP-SM-LL-YYYYMMDD-01` - submitted Sales Invoice (runbook FLOW-05)
- `PE-BKP-SM-LL-YYYYMMDD-01` - submitted Payment Entry allocated to invoice (runbook FLOW-06)

Use the same naming family `SM-LL-YYYYMMDD-01` in live and backup records for traceability.

## Live execution boundary (what must be done live)

- Create Quotation live
- Convert to Sales Order live
- Create and execute Work Order live with stock-impact proof
- If a step fails after one correction retry, immediately hand off to the matching backup doc and continue

## Stock proof (MFG-03): Stock Ledger then Stock Balance

After the manufacturing run for **FM-IND-001**, the owner demo must show **voucher**-level movement before summary position:

1. **Stock Ledger** first — use **Item Code = FM-IND-001**, **Voucher Type = Stock Entry**, **Voucher No** matching the posted **Stock Entry** names from the execution run, warehouses **WIP Warehouse - _TC** / **Finished Goods - _TC** (on site **erpnext.localhost** use **Work In Progress - AS** / **Finished Goods - AS**), and the transaction **Posting Date** window. Capture **voucher_no**, **actual_qty**, and **qty_after_transaction** for the inward FG receipt and (for outbound causality) a BOM component line on the **Material Transfer for Manufacture** voucher tied to the same **work_order**.
2. **Stock Balance** second — **Stock Balance** report with **Item Group = Finished Motors**, **Item Code = FM-IND-001**, **Warehouse = Finished Goods - _TC** (ERP: **Finished Goods - AS**), same date window. Read **opening_qty**, **in_qty**, **out_qty**, **bal_qty**, **bal_val**.

**Sequencing rule:** **Stock Ledger** voucher evidence must be shown **before** the **Stock Balance** summary line for the same item and date window so cause precedes closing stock position.

Reference checklist: `.planning/phases/03-manufacturing-and-stock-readiness/verification-notes/03-stock-impact-proof.md`

## 20+ minute pacing guide (owner-facing)

Target: **20 to 25 minutes total**

- **0-3 min:** Business opening and promise statement
- **3-8 min:** FLOW-01 Quotation (customer intent to commercial clarity)
- **8-13 min:** FLOW-02 Sales Order (commitment and planning confidence)
- **13-20 min:** FLOW-03 Work Order + stock impact proof (real production evidence)
- **20-25 min:** Short recap and transition to remaining chain

- Inquiry/Quotation -> Sales Order -> Material Request/PO -> Work Order -> Delivery Note -> Sales Invoice -> Payment Entry

## Owner demo promise statement

Use this line in your demo:

> "Everything from inquiry to dispatch, billing, GST trail, and payment tracking is managed in one Sonal Motors ERP system with document history and role-based control."

## Final readiness checklist before owner presentation

1. Branding appears correctly on login and desk
2. Pre-seeded master data is complete and validated
3. Backup documents for FLOW-01..FLOW-03 are submitted and accessible
4. Runbook owner callouts are ready (`docs/Sonal_Motors_Live_Flow_Runbook.md`)
5. Presenter follows one-retry maximum rule, then uses backup handoff

If you want production-like master data, follow:

- `docs/Sonal_Motors_Developer_Demo_Guide.md`

