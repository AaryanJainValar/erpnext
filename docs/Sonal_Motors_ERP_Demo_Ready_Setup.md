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

## Management Coverage Pack (MGMT-01, MGMT-02, MGMT-03)

Use this block for **management Q&A after the live owner flow**. It is **not** a second end-to-end runbook—step-by-step FLOW-01..06 stays in `docs/Sonal_Motors_Live_Flow_Runbook.md`.

### Tier A — presenter index (jump links)

| Module | Jump |
|--------|------|
| Stock | [Stock](#mgmt-tier-a-stock) |
| Manufacturing | [Manufacturing](#mgmt-tier-a-manufacturing) |
| Buying | [Buying](#mgmt-tier-a-buying) |
| Selling | [Selling](#mgmt-tier-a-selling) |
| Accounts | [Accounts](#mgmt-tier-a-accounts) |

### <a id="mgmt-tier-a-stock"></a> Tier A — Stock

- **Desk entry:** `Stock` home or `Stock > Stock Ledger`
- **Concrete screen/report:** **Stock Ledger** first, then **Stock Balance** for `FM-IND-001` (voucher movement before summary position—same sequencing as [Stock proof (MFG-03)](#stock-proof-mfg-03) later in this doc).
- **Owner-language talk tracks:**
  - **Audit confidence:** Voucher-level movement proves what moved before you trust a closing quantity.
  - **Warehouse truth:** Stock is visible by warehouse so operations and dispatch stay aligned.
  - **Cause before summary:** Showing ledger lines before balance answers “why” before “how much is left.”
  - **Manufacturing linkage:** Movements tied to production vouchers connect shop output to inventory.

### <a id="mgmt-tier-a-manufacturing"></a> Tier A — Manufacturing

- **Desk entry:** `Manufacturing > Work Order` (list or open WO)
- **Concrete screen/report:** **Work Order** for `FM-IND-001` using default BOM `BOM-FM-IND-001-001`
- **Owner-language talk tracks:**
  - **Commitment to execution:** Sales demand becomes a controlled shop-floor job, not a side spreadsheet.
  - **Planned consumption:** BOM-linked material use explains what production expects to consume.
  - **Traceable output:** Produced quantity and posting show real output, not a static status field.
  - **Cross-module visibility:** Manufacturing ties to stock movement so leadership sees end-to-end flow.
- **Cross-reference:** Detailed live steps remain in the runbook FLOW-03 section—do not re-read the full script here.

### <a id="mgmt-tier-a-buying"></a> Tier A — Buying

- **Desk entry:** `Buying > Material Request` and `Buying > Purchase Order`
- **Concrete screen/report:** Submitted **Purchase Order** (and supporting **Material Request** when explaining internal need)
- **Owner-language talk tracks:**
  - **Spend visibility:** PO creates accountable supplier commitment before goods arrive.
  - **Production alignment:** Buying a BOM line item (e.g. `SPR-BEARING-6204`) shows procurement feeding manufacturing, not isolated purchasing.
  - **Operational continuity:** MR → PO is the standard internal story; RFQ variants stay out of v1 timing unless asked.
  - **Traceability:** Same `SM-LL-YYYYMMDD-01` reference family keeps buying documents searchable alongside selling.
- **Cross-reference:** Full BUY-01 narrative and backup IDs are in [Buying readiness (Tier A — procurement) — BUY-01](#mgmt-buying-readiness) below in this doc.

### <a id="mgmt-tier-a-selling"></a> Tier A — Selling

- **Desk entry:** `Selling > Quotation` / `Selling > Sales Order`
- **Concrete screen/report:** **Sales Order** in open/to-deliver state linked to the demo chain
- **Owner-language talk tracks:**
  - **Commercial clarity:** Quotation locks customer intent; Sales Order locks operational commitment.
  - **Delivery readiness:** Order status shows what must ship and bill next without ad-hoc follow-ups.
  - **Single-chain story:** Selling documents share the same reference family as manufacturing and dispatch.
  - **Customer accountability:** One customer thread from quote through order reduces revenue leakage risk.
- **Cross-reference:** Live FLOW-01..02 steps stay in the runbook—use this block only for management framing.

### <a id="mgmt-tier-a-accounts"></a> Tier A — Accounts

- **Desk entry:** `Accounts > Accounts Receivable` or **Party Ledger** for `Sonal Demo Customer`; plus **Sales Invoice** / **Payment Entry** as proof objects
- **Concrete screen/report:** **Accounts Receivable** or **Party Ledger** snapshot showing billed vs collected; **Sales Invoice** tax rows for GST visibility
- **Owner-language talk tracks:**
  - **Cash confidence:** Invoice → payment linkage shows money collected against what was billed.
  - **Outstanding clarity:** AR / party view answers “who owes what” without a parallel spreadsheet.
  - **GST-ready posture:** Tax breakup on invoice plus company GSTIN supports compliance narrative without a filing workshop.
  - **Audit trail:** Posted documents remain the evidence base for statutory reporting later.
- **Cross-reference:** ACC-01/ACC-02 detail sits in [Accounts and GST readiness (Tier A) — ACC-01, ACC-02](#mgmt-accounts-readiness) below in this doc.

### Tier B — presenter index (CRM & Quality)

| Scenario | Jump |
|----------|------|
| CRM (Lead → Opportunity) | [CRM](#mgmt-tier-b-crm) |
| Quality (IQC on purchased component) | [Quality](#mgmt-tier-b-quality) |

### <a id="mgmt-tier-b-crm"></a> Tier B — CRM (MGMT-02)

- **Purpose:** One **linear** management story—**Lead → Opportunity**—with optional hook to the live selling context (quotation/customer) already used in FLOW-01..02.
- **Desk entry:** `CRM > Lead` then convert / link to `CRM > Opportunity`
- **Deterministic demo naming:** Create or reference records whose **title/name** includes the traceability token **`SM-LL-YYYYMMDD-01`** (same family as selling documents) so CRM questions stay searchable in one story.
- **Concrete path:** **Lead** (captured need) → **Opportunity** (qualified deal) → *optional* link to **Quotation** for `Sonal Demo Customer` / flagship item when you want to show selling continuity.
- **Owner-language talk tracks:**
  - **Pipeline truth:** Early interest is captured before it disappears from memory.
  - **Handoff discipline:** Opportunity stage shows where revenue conversations sit before they become orders.
  - **Optional continuity:** Linking to an existing quotation proves CRM is not separate from operations.
- **Scope guard:** Do **not** expand into multi-branch automation, campaigns, or deep reporting in v1—one path only.
- **Runbook cross-reference:** Short CRM Q&A handoff note is in `docs/Sonal_Motors_Live_Flow_Runbook.md` (see *Management Q&A addendum — CRM & Quality*).

### <a id="mgmt-tier-b-quality"></a> Tier B — Quality (MGMT-03)

- **Purpose:** One **incoming quality inspection (IQC)** story tied to a **BOM-relevant purchased item** so Quality connects to Buying + Manufacturing.
- **Item anchor:** **`SPR-BEARING-6204`** (purchased spare used in flagship BOM narrative; aligns with procurement seed in BUY-01).
- **Desk entry:** `Quality > Quality Inspection` (Incoming / IQC path as enabled on site)
- **Concrete screen/report:** Submitted **Quality Inspection** referencing the purchase receipt / item line for `SPR-BEARING-6204` where applicable
- **Owner-language talk tracks:**
  - **Gate before use:** IQC shows material is checked before it feeds production or stock confidence.
  - **Supplier accountability:** Inspection records make acceptance/rejection visible, not informal.
  - **BOM coherence:** Checking a BOM-line component proves quality is part of the same product story as manufacturing.
- **Continuity-safe backup (D-08):** If live IQC is missing or not submitted during prep, **do not block the session**—hand off to a **pre-submitted backup** record and continue the narrative. Use the same naming family as other backups, e.g. placeholder token **`QI-BKP-SM-LL-YYYYMMDD-01`** (adjust to match your site’s actual Quality Inspection name/ID when you capture evidence). Log the real name in `.planning/phases/05-management-coverage-pack/verification-notes/05-management-scenario-evidence.log`.
- **Scope guard:** **One** IQC scenario only—skip in-process or final inspection variants in v1 (deferred).
- **Runbook cross-reference:** Fallback cue summarized in `docs/Sonal_Motors_Live_Flow_Runbook.md` under *Management Q&A addendum — CRM & Quality*.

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

<a id="mgmt-buying-readiness"></a>

## Buying readiness (Tier A — procurement) — BUY-01

- **Demo path:** **Material Request** → **Purchase Order** (standard ERPNext Buying). **RFQ** and **Supplier Quotation** are **out of scope** for the v1 live owner script; mention only if the audience asks.
- **Pre-seed before session:** Supplier **`Sonal Demo Supplier`**; submitted backup documents **`MR-BKP-SM-LL-YYYYMMDD-01`** (Material Request) and **`PO-BKP-SM-LL-YYYYMMDD-01`** (Purchase Order) with at least one line for **`SPR-BEARING-6204`** so procurement visibly supports the **BOM** story for `FM-IND-001`.
- **Evidence / operator log:** `.planning/phases/04-buying-and-accounts-readiness/verification-notes/04-procurement-evidence.log`

<a id="mgmt-accounts-readiness"></a>

## Accounts and GST readiness (Tier A) — ACC-01, ACC-02

- **Cash chain:** Show **Sales Invoice** → **Payment Entry** with backup docs **`SI-BKP-SM-LL-YYYYMMDD-01`** and **`PE-BKP-SM-LL-YYYYMMDD-01`** when live steps fail (see runbook FLOW-05/FLOW-06).
- **Supporting view:** Open **Accounts Receivable** or **Party Ledger** for **`Sonal Demo Customer`** to prove billed vs collected in owner language.
- **GST on invoice:** Point to tax rows (CGST/SGST or IGST) and **Company GSTIN** on the invoice — **no live GSTR-1 / GSTR-3B filing demo** in v1; compliance one-liner: GST-ready postings in ERP are the base; statutory returns are generated from this data when your team runs the filing cycle.
- **Evidence:** `.planning/phases/04-buying-and-accounts-readiness/verification-notes/04-accounts-payment-proof.md`

## User management and permissions (Phase 06)

Use this section as the canonical setup script for deterministic demo personas and presentation-safe role boundaries.

### <a id="demo-user-roster-d-01-d-02"></a> Demo user roster (D-01, D-02)

| Persona | Full name | Login email | Primary role lane |
|--------|-----------|-------------|-------------------|
| Sales | Sonal Demo Sales User | `sonal.demo.sales@example.com` | Selling (quotation, sales order, customer follow-through) |
| Stores | Sonal Demo Stores User | `sonal.demo.stores@example.com` | Stock operations (stock entry, stock ledger checks) |
| Manufacturing | Sonal Demo Manufacturing User | `sonal.demo.manufacturing@example.com` | Work order and production execution |
| Accounts | Sonal Demo Accounts User | `sonal.demo.accounts@example.com` | Invoicing, payment entry, receivables checks |
| Owner/Admin | Sonal Demo Owner Admin | `sonal.demo.owner@example.com` | Oversight, user/role governance, final audit checks |

### Credential policy and immediate-login setup (D-03, D-04)

- Use one **shared strong demo password** for the four functional personas (Sales, Stores, Manufacturing, Accounts) in internal rehearsal only.
- Keep a **separate owner/admin credential** for `sonal.demo.owner@example.com` and never publish that admin secret in public presenter notes.
- Enable each user account before rehearsal and confirm "Welcome Email" / verification flows are not required for first login.
- Keep all five users in enabled state during the demo window to avoid login friction between handoffs.

### Internal demo-prep credential handling (restricted section)

- Functional persona credential bundle: one shared credential for Sales/Stores/Manufacturing/Accounts.
- Admin credential handling: store owner/admin secret separately in presenter-private notes or password manager entry.
- If setup notes are shared externally, rotate both functional and admin credentials before the next session.

### Role assignment and permission matrix (D-05, D-06, D-07)

- Standard-role-first setup: assign built-in roles (or a Role Profile wrapper) and avoid custom permission code.
- Verify each role label against your site's Role list before final save because ERPNext role names can vary by install.
- Use Role Permissions Manager for deny-focused tightening on obvious wrong areas; keep lane access fast for demo flow.

#### Persona role mapping baseline

| Persona | Built-in role baseline | Optional Role Profile note |
|--------|-------------------------|----------------------------|
| Sales | Sales User (+selling reads as needed) | Role Profile can bundle common selling roles |
| Stores | Stock User | Keep Stock User first; add User Permission only if quick test is too broad |
| Manufacturing | Manufacturing User | Role Profile may bundle manufacturing-only roles |
| Accounts | Accounts User | Role Profile may bundle receivable/payable + reporting reads |
| Owner/Admin | System Manager / Administrator path | Keep governance account outside functional role bundle |

#### Permission matrix (allowed lane vs denied lane)

| Persona | Allowed lane checks | Denied lane checks |
|--------|----------------------|--------------------|
| Sales | Create/update Quotation and Sales Order, view own selling dashboards | denied access to user setup, Role Permissions Manager, and accounting settings |
| Stores | Stock Entry, Stock Ledger, Stock Balance for assigned operations | cannot submit finance setup changes, denied from user management/settings |
| Manufacturing | Work Order creation/execution and production stock movement views | denied access to company settings and user/role administration |
| Accounts | Sales Invoice, Payment Entry, Accounts Receivable and Party Ledger | cannot edit role policy, denied from manufacturing control settings |

#### Conditional tightening for Stores (Warehouse scope)

- Run a quick Stock view test after assigning Stock User.
- If Stores can see unrelated warehouse data, add a User Permission on Warehouse for `sonal.demo.stores@example.com`.
- Re-run allowed and denied checks after Warehouse restriction to confirm lane flow still works.

#### Presentation-safe denied zones checklist

- Functional personas must be denied from Users, Roles, Role Profile administration.
- Functional personas must be denied from core settings and company-level configuration.
- Keep denied outcomes explicit ("Permission denied" / cannot open page) and capture that in smoke evidence.

### Three-step owner governance walkthrough (USER-03, D-08)

This is the **three-step governance walkthrough** for USER-03: prove roster clarity, permission boundaries, and tangible activity on a real submitted record. **Target duration: under five minutes** (rehearse once with a stopwatch).

**Who presents:** Log in as **Owner/Admin** (`sonal.demo.owner@example.com`) for Steps 1 and 3, and use the **functional persona** only where Step 2 requires a boundary demo. Do **not** read admin passwords aloud.

#### Step 1 — User list: active personas and role assignments (~1 min)

- **Click path:** `Home` → `Users and Permissions` → **User** (list).
- **Show:** All five demo users are **Enabled**; point at **Roles** (or open one user) so the owner sees Sales, Stores, Manufacturing, and Accounts vs Owner/Admin.
- **Owner line:** "This is the live roster—who can log in and which responsibility bundle each login carries."

#### Step 2 — Role and permission boundary proof: functional role is not System Manager (~1.5 min)

- **Switch:** Log out; log in as a **functional** persona (e.g. `sonal.demo.sales@example.com`) using the internal shared functional password.
- **Denied privileged access (explicit):** Attempt a path that must **fail** for that persona—e.g. **`Settings` → `Company`** or **`Users and Permissions` → `User`** / **`Role`**. Expect **no access**, **Not permitted**, or missing menu entries after your tightened rules.
- **Contrast:** Log back in as **Owner/Admin** and confirm the same areas are reachable for governance (without verbalizing secrets).
- **Owner line:** "A functional login runs the business lane; it does **not** carry System Manager or company-master control—that separation is by design."

#### Step 3 — Activity proof on a submitted Sales Order or Stock Entry (~2 min)

- **Document pick (real chain):** Open a **submitted Sales Order** from the live owner flow (same `SM-LL-YYYYMMDD-01` family as FLOW-02) **or** a **submitted Stock Entry** used for manufacturing/stock proof (FLOW-03 / stock movement).
- **Evidence clicks:** On the document, open **Activity** and **Versions** (and **Comments** if used). Point to at least one **timestamped** action with a named user.
- **Continuity-safe fallback:** If the live Sales Order is unavailable, open submitted backup **`SO-BKP-SM-LL-YYYYMMDD-01`** (or another submitted Sales Order/Stock Entry backup already on site from prep). Do **not** block the walkthrough—pick any submitted document from the same demo story that still shows Activity/Versions.
- **Owner line:** "Here is the trail on a real document—not a slide—so we can answer who did what, when."

### Optional Access Log (D-09) — non-blocking narrative support

- **If available:** When **Access Log** is enabled on your site (Awesome Bar search **Access Log**, or the entry under **Settings** / **Users and Permissions** depending on version), you may show **one** example row (export/print/private file event) as **optional** reinforcement after Step 3.
- **Non-blocking:** If Access Log is missing, disabled, or empty, **do not** treat that as a failed rehearsal—USER-03 is already satisfied by the three-step walkthrough above (User list, boundary proof, Activity/Versions on a submitted document).
- **Framing:** Present optional log visibility as **operational awareness**, not statutory compliance or full audit substitution for v1.

### Presenter bullets and what to click (D-10)

- **What to click (USER-03):** `User` list → (optional) open one user to show roles → **functional login** → attempt denied path (`Settings` / `Company` or `Users`) → **Owner/Admin** login → open **submitted Sales Order** or **Stock Entry** → **Activity**, **Versions**, **Comments** (if used).
- **Presenter bullets:** (1) "Here is who can sign in." (2) "A lane login cannot own the company or users." (3) "Here is the timestamped trail on a real order or stock movement we already used in the demo."
- **Deep-dive guard:** Do **not** open **Role Permissions Manager** live unless the owner asks—keep the story moving; matrix tables earlier in this section are the reference.

### Owner/Admin governance review readiness (acceptance checklist)

- [ ] **Roster:** Five demo users are **Enabled** and match the [Demo user roster](#demo-user-roster-d-01-d-02) table.
- [ ] **Boundary smoke:** One functional persona is blocked from **Company** / **User** administration; Owner/Admin can open those areas (see Step 2).
- [ ] **Activity proof:** A **submitted** Sales Order (FLOW-02 chain) or **Stock Entry** (FLOW-03 proof) is chosen; backup **`SO-BKP-SM-LL-YYYYMMDD-01`** or an on-site Stock Entry backup is named if live doc is unavailable.
- [ ] **Timing:** Full USER-03 walkthrough rehearses **under five minutes**.
- [ ] **Optional:** Access Log peek only if enabled—**never** a hard gate for a successful owner session.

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

<a id="stock-proof-mfg-03"></a>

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
6. Owner/Admin USER-03 governance walkthrough rehearsed (roster, boundary denial, Activity/Versions on a submitted Sales Order or Stock Entry—see Phase 06 section); optional Access Log is not required

If you want production-like master data, follow:

- `docs/Sonal_Motors_Developer_Demo_Guide.md`

