# Sonal Motors Live Flow Runbook (FLOW-01 to FLOW-03)

## Demo intent

Run one uninterrupted owner-facing chain:
1. Quotation (FLOW-01)
2. Sales Order (FLOW-02)
3. Work Order (FLOW-03)

If any live step fails, allow one corrective retry only. If it still fails, immediately switch to the pre-created backup document for that step and continue.

## Naming convention for traceability

- Prefix format: `SM-LL-YYYYMMDD-01`
- Example for 21 Apr 2026: `SM-LL-20260421-01`
- Apply this same prefix in the title/reference field of Quotation, Sales Order, and Work Order so linked records are easy to trace live.

## Step 1 - FLOW-01: Create Quotation

- **ERP action path:** `Selling > Quotation > New`
- **Live action:**
  - Customer: Sonal Demo Customer
  - Add flagship motor item and quantity
  - Add reference using prefix `SM-LL-YYYYMMDD-01`
  - Save and Submit
- **Expected output/status:** Quotation reaches `Submitted` and is ready for `Create > Sales Order`
- **Owner-language callout:** "This is where we lock customer intent clearly, so production and dispatch do not start from guesswork."
- **Fallback trigger:** Validation blocks submit (pricing/tax/item issue) even after one correction retry
- **Backup handoff:** Open pre-created backup quotation `QT-BKP-SM-LL-YYYYMMDD-01`, verify `Submitted`, continue from backup for next step

## Step 2 - FLOW-02: Convert Quotation to Sales Order

- **ERP action path:** Open submitted quotation -> `Create > Sales Order`
- **Live action:**
  - Confirm schedule date and warehouse
  - Keep same reference family `SM-LL-YYYYMMDD-01`
  - Save and Submit Sales Order
- **Expected output/status:** Sales Order reaches `To Deliver and Bill` (or equivalent open order status)
- **Owner-language callout:** "Now commitment is official - this is the operational promise your team executes against."
- **Fallback trigger:** Conversion fails or submit blocked after one correction retry
- **Backup handoff:** Open pre-created backup sales order `SO-BKP-SM-LL-YYYYMMDD-01`, verify it is submitted and linked to matching customer/item context, continue to Work Order step

## Step 3 - FLOW-03: Create Work Order from Sales Order

- **ERP action path:** Open submitted sales order -> `Create > Work Order`
- **Live action:**
  - Confirm BOM, quantity, WIP warehouse, FG warehouse
  - Keep reference family `SM-LL-YYYYMMDD-01`
  - Save and Submit Work Order
- **Expected output/status:** Work Order reaches `Submitted` and remains linked to Sales Order for manufacturing execution
- **Owner-language callout:** "This is where sales commitment becomes shop-floor action, so planning and production stay connected."
- **Fallback trigger:** Work Order creation blocked by BOM or warehouse validation after one correction retry
- **Backup handoff:** Open pre-created backup work order `WO-BKP-SM-LL-YYYYMMDD-01`, confirm linkage to the same sales context, proceed with manufacturing proof sequence

## Manufacturing pre-flight checks (must pass before Step 3 live submit)

- Item has active default BOM
- Work Order has WIP warehouse selected (required before submit)
- Work Order has FG warehouse selected (required before submit)
- Source item defaults are valid for planned quantity
- Backup Work Order `WO-BKP-SM-LL-YYYYMMDD-01` is already submitted and tied to same item/customer demand context

## FLOW-03 real execution proof (not status-only)

After Work Order submit, show these checkpoints in this exact order:

1. **Execution checkpoint:** Open Work Order and confirm submitted state with planned quantity visible
2. **Material movement checkpoint:** Open related stock movement entries from Work Order (material transfer/manufacture entries) and show quantity posted
3. **Output checkpoint:** Confirm produced quantity is updated on Work Order
4. **Stock-impact checkpoint:** Open `Stock > Stock Ledger` (or `Stock Balance`) for the finished item and show quantity movement tied to the Work Order reference

- **Owner-language callout:** "This proves production is not just a screen status; stock has actually moved and output is recorded."
- **Fallback trigger:** Submit succeeds but execution checkpoints fail due to missing transfer/manufacture entries after one correction retry
- **Backup handoff:** Switch to pre-created backup Work Order `WO-BKP-SM-LL-YYYYMMDD-01`, open its linked stock movement and stock report impact, then continue the demo chain

## Continuity guardrail

- Maximum retries per step: **1**
- Second failure at same step: **switch to backup immediately**
- Never restart the full chain live; continue from the backup artifact to protect demo flow continuity.
