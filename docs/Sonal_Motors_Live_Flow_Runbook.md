# Sonal Motors Live Flow Runbook (FLOW-01 to FLOW-06)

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

## Buying addendum (BUY-01) — show before dispatch if time allows

**Placement:** After manufacturing proof (above) and **before** FLOW-04 (dispatch), or as a short sidebar if the session is time-constrained.

- **ERP navigation:** `Buying > Material Request` and `Buying > Purchase Order`
- **Story:** A **Material Request** records internal material need; a **Purchase Order** commits supplier supply. Use a **BOM-linked** component line such as **`SPR-BEARING-6204`** so procurement connects to the flagship BOM story.
- **RFQ / Supplier Quotation:** **Out of scope** for the v1 live script — mention only if asked.
- **Backup handoff:** If live MR or PO submit fails after **one retry** (one correction attempt), **fallback** to submitted backups **`MR-BKP-SM-LL-YYYYMMDD-01`** and **`PO-BKP-SM-LL-YYYYMMDD-01`** and continue (same continuity rule as selling backups).
- **Owner-language callout:** "This is where incoming material becomes visible and accountable — procurement is not separate from production planning."
- **Traceability:** Put the `SM-LL-YYYYMMDD-01` family in MR/PO title or reference fields, consistent with selling documents.

## Step 4 - FLOW-04: Create Delivery Note for dispatch

Sequence lock: complete this step before any invoice action.

- **ERP action path:** Open submitted sales order -> `Create > Delivery Note`
- **Live action:**
  - Confirm delivery quantity and source warehouse
  - Keep reference family `SM-LL-YYYYMMDD-01`
  - Save and Submit Delivery Note
- **Expected output/status:** Delivery Note reaches `Submitted`; Sales Order shows delivered progress and is ready for invoice creation
- **Status checkpoint to show owner:** `Delivery Note = Submitted` and `Sales Order Delivery Status = To Bill/Completed Delivery`
- **Owner-language callout:** "This confirms goods are dispatched with quantity accountability, so team commitments become visible movement."
- **Fallback trigger:** Delivery Note creation or submit is blocked after one correction retry
- **Backup handoff:** Open pre-created backup delivery note `DN-BKP-SM-LL-YYYYMMDD-01`, confirm it is submitted against the same sales context, then continue to billing
- **Traceability reference:** Sales Order to Delivery Note follows mapped transition in `sales_order.make_delivery_note`

## Step 5 - FLOW-05: Create Sales Invoice from dispatch

Sequence lock: create invoice only from completed dispatch context.

- **ERP action path:** Open submitted delivery note -> `Create > Sales Invoice` (or from submitted sales order -> `Create > Sales Invoice`)
- **Live action:**
  - Confirm invoice item quantities and taxes
  - Keep reference family `SM-LL-YYYYMMDD-01`
  - Save and Submit Sales Invoice
- **Expected output/status:** Sales Invoice reaches `Submitted`; receivable is created and outstanding amount is visible
- **Status checkpoint to show owner:** `Sales Invoice = Submitted` with non-zero `Outstanding Amount`
- **Owner-language callout:** "This turns dispatch into billable revenue, so you can see what is earned and what is still to be collected."
- **GST / tax checkpoint:** Expand the **Items** tax table (or taxes section) and show **CGST/SGST** or **IGST** lines as applicable; confirm **Company GSTIN** appears on the invoice (header/print) so the owner sees statutory identity on the bill.
- **Fallback trigger:** Invoice generation or submit is blocked after one correction retry
- **Backup handoff:** Open pre-created backup sales invoice `SI-BKP-SM-LL-YYYYMMDD-01`, confirm submitted status and linked delivery/order context, then continue to payment recording
- **Traceability reference:** Delivery Note to Sales Invoice follows mapped transition in `delivery_note.make_sales_invoice` with Sales Order invoice path fallback via `sales_order.make_sales_invoice`

## Step 6 - FLOW-06: Record Payment Entry against invoice

Sequence lock: record payment only against the submitted invoice from Step 5.

- **ERP action path:** Open submitted Sales Invoice -> `Create > Payment` (Payment Entry)
- **Live action:**
  - Confirm party, mode of payment, and paid amount against invoice outstanding
  - Keep reference family `SM-LL-YYYYMMDD-01`
  - Save and Submit Payment Entry
- **Expected output/status:** Payment Entry reaches `Submitted`; Sales Invoice outstanding reduces to expected value (full payment: zero)
- **Status checkpoint to show owner:** `Payment Entry = Submitted` and Sales Invoice `Outstanding Amount` updated with allocation visible in references
- **Owner-language callout:** "This is the cash-confidence step: revenue is no longer only billed, it is actually tracked as collected."
- **GST / compliance one-liner (no filing demo):** Say that **GST-ready invoices and postings** are stored in ERPNext; **GSTR** returns can be generated from this data when Accounts runs the filing cycle — **do not** run a live GSTR-1 / GSTR-3B filing walkthrough in v1.
- **Fallback trigger:** Payment Entry creation/submit fails after one correction retry, or allocation does not apply to the intended invoice
- **Backup handoff:** Open pre-created backup payment entry `PE-BKP-SM-LL-YYYYMMDD-01`, confirm submitted status and reference allocation to the matching invoice, then continue with completion proof
- **Traceability reference:** Payment linkage follows `payment_entry.get_payment_entry` invoice outstanding allocation flow

## Chain completion proof (show this before closing demo)

Show these six references in order and confirm they share the same `SM-LL-YYYYMMDD-01` prefix family:

1. Quotation: `QT-*` reference for FLOW-01
2. Sales Order: `SO-*` reference for FLOW-02 linked from Quotation
3. Work Order: `WO-*` reference for FLOW-03 linked from Sales Order
4. Delivery Note: `DN-*` reference for FLOW-04 linked from Sales Order
5. Sales Invoice: `SI-*` reference for FLOW-05 linked from Delivery Note/Sales Order
6. Payment Entry: `PE-*` reference for FLOW-06 allocated to Sales Invoice outstanding

Final owner close: "From inquiry commitment to cash collection, every document is linked, visible, and auditable in one chain."

## Management Q&A addendum — CRM & Quality (Tier B)

**When to use:** After the primary FLOW chain (or in a dedicated management segment). **Do not** insert long CRM/Quality detours mid-step—keep the live flow rhythm.

- **Setup doc:** Full presenter storyboards and anchors live in `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md` → **Management Coverage Pack** → [CRM](Sonal_Motors_ERP_Demo_Ready_Setup.md#mgmt-tier-b-crm) / [Quality](Sonal_Motors_ERP_Demo_Ready_Setup.md#mgmt-tier-b-quality).
- **CRM (MGMT-02):** One path only—**Lead → Opportunity**—with optional link to the existing **Quotation** / `Sonal Demo Customer` context. Keep **`SM-LL-YYYYMMDD-01`** in Lead/Opportunity titles for traceability with selling docs.
- **Quality (MGMT-03):** One **IQC** scenario on **`SPR-BEARING-6204`**. If live IQC is unavailable during prep, use the backup handoff described in the setup doc (record the real document name/ID in `05-management-scenario-evidence.log`).

## Governance walkthrough cue (USER-03) — activity proof without duplicating setup

**Canonical script:** The full **three-step owner governance walkthrough** (User list → role boundary proof → Activity/Versions on a submitted document) lives only in `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md` under **User management and permissions (Phase 06)**—keep this runbook as a **pointer**, not a second copy of those steps.

- **Which submitted record for activity proof:** Prefer the **submitted Sales Order** from **FLOW-02** (same `SM-LL-YYYYMMDD-01` family). If that document is unavailable at showtime, use submitted backup **`SO-BKP-SM-LL-YYYYMMDD-01`** or a **submitted Stock Entry** already used for FLOW-03 / stock-impact proof (or another pre-seeded backup on site)—see setup doc continuity rules.
- **User management:** Governance steps use **Owner/Admin** (`sonal.demo.owner@example.com`) for roster and document trail; functional persona login is only for the **denied privileged access** demo—details remain in the setup doc.

## Continuity guardrail

- Maximum retries per step: **1**
- Second failure at same step: **switch to backup immediately**
- Never restart the full chain live; continue from the backup artifact to protect demo flow continuity.
