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

Use Sonal-focused item groups:

- Sewing Machine Motors
- Cloth Cutting Motors
- Standard Electric Motors
- Customized Motors
- Fans
- Accessories and Parts
- Raw Materials

Prepare one flagship BOM-driven motor scenario:

- One finished motor item mapped to an active BOM
- Raw material items available for manufacturing movement
- WIP and FG warehouses ready and visible
- Demo customer and price list ready for sales steps
- Item defaults aligned so Work Order creation does not stall

## Required backup documents for deterministic continuity (FLOW-01 to FLOW-03)

Create and verify these backup artifacts before the owner session:

- `QT-BKP-SM-LL-YYYYMMDD-01` - submitted Quotation for flagship item/customer
- `SO-BKP-SM-LL-YYYYMMDD-01` - submitted Sales Order linked to matching context
- `WO-BKP-SM-LL-YYYYMMDD-01` - submitted Work Order with valid BOM and warehouse setup

Use the same naming family `SM-LL-YYYYMMDD-01` in live and backup records for traceability.

## Live execution boundary (what must be done live)

- Create Quotation live
- Convert to Sales Order live
- Create and execute Work Order live with stock-impact proof
- If a step fails after one correction retry, immediately hand off to the matching backup doc and continue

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

