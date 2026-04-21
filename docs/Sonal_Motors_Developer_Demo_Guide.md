# Developer guide — Sonal Machine Tools ERPNext demo environment

**Audience:** Developers / implementers preparing a **repeatable demo** for [Sonal Machine Tools](http://www.sonal-motors.com/)–style motor manufacturing (multi-SKU, BOM-driven, India GST).  
**Assumption:** Bench site exists (e.g. `erpnext.localhost`); ERPNext app installed.

---

## 1. Demo goals

1. Tell a **coherent story**: RM purchase → manufacture → dispatch → invoice.  
2. Use **realistic but anonymized** data (no real customer prices unless approved).  
3. Keep **one flagship BOM** shallow enough to complete in a live session.  
4. Ensure **GST (India)** company setup so tax columns look credible.

---

## Live owner pre-flight matrix (FLOW-01 to FLOW-06)

Use this matrix before the session. For each step: one retry only, then switch to the backup document and continue.

| Flow | Live step goal | Prerequisites before going live | One-retry fallback trigger | Backup document placeholder | Presenter pacing checkpoint |
|---|---|---|---|---|---|
| FLOW-01 | Create Quotation | Customer, flagship item, taxes, naming prefix ready | Quotation save/submit fails after one correction | `QT-BKP-SM-LL-YYYYMMDD-01` | 0-3 min: confirm demand capture value |
| FLOW-02 | Convert to Sales Order | Submitted Quotation, delivery date, warehouse context | Conversion or submit blocked after one correction | `SO-BKP-SM-LL-YYYYMMDD-01` | 3-6 min: confirm commercial commitment value |
| FLOW-03 | Create/execute Work Order | Default BOM, WIP+FG warehouses, item defaults, submitted SO | WO create/submit or execution proof fails after one correction | `WO-BKP-SM-LL-YYYYMMDD-01` | 6-11 min: confirm production execution and stock impact value |
| FLOW-04 | Create Delivery Note | Submitted SO/WO context, dispatch warehouse, deliverable qty | DN create/submit fails after one correction | `DN-BKP-SM-LL-YYYYMMDD-01` | 11-15 min: confirm dispatch accountability value |
| FLOW-05 | Create Sales Invoice | Submitted DN or SO billable state, tax template, receivable account | SI create/submit fails after one correction | `SI-BKP-SM-LL-YYYYMMDD-01` | 15-19 min: confirm billed revenue visibility value |
| FLOW-06 | Record Payment Entry | Submitted SI with outstanding amount, payment mode/account mapped | Payment create/submit or allocation fails after one correction | `PE-BKP-SM-LL-YYYYMMDD-01` | 19-23 min: confirm cash collection and closure value |

20+ minute rule: do not rush transitions; pause at each pacing checkpoint for one business-language value statement before moving to the next flow.

---

## 2. Company master setup (checklist)

- [ ] **Company** — name: e.g. “Demo Motors Pvt Ltd” or “Sonal Demo” (not trademark-infringing if public).  
- [ ] **Country** India; **Currency** INR.  
- [ ] **Chart of Accounts** — standard company template for India (or minimal COA for demo).  
- [ ] **GST** — enable GST India; create **GSTIN** placeholder; tax templates for intra-state / inter-state as needed.  
- [ ] **Fiscal year** — align with demo date.  
- [ ] **Warehouses** — e.g. `Stores - RM`, `WIP`, `Finished Goods`, `Rejected` (optional).

---

## 3. Masters to create (minimum viable demo)

### 3.1 Items

Create item groups mirroring the website structure (simplified):

- Sewing Machine Motors  
- Cloth Cutting Motors  
- Standard Electric Motors  
- Accessories & Parts  
- Raw Materials (copper wire, stampings, bearings, capacitors, packaging)

**Items (examples — adjust naming):**

| Item code | Type | Stock UOM |
|-----------|------|-----------|
| MOT-SM-001 | Manufactured | Nos |
| MOT-CC-001 | Manufactured | Nos |
| RM-CU-WIRE | Purchased | Kg |
| RM-BEARING-608 | Purchased | Nos |
| BO-CAP-5UF | Purchased | Nos |
| ACC-CORD-SET | Purchased | Set |

Enable **Maintain Stock** where applicable; **Has Batch No** / **Has Serial No** only if you plan to demo traceability (adds clicks).

### 3.2 Suppliers & Customers

- 2–3 **suppliers** (wire, stampings, bought-outs).  
- 2 **customers** — one domestic, one “export” (use country + tax template for export scenario if showing).

### 3.3 BOM

- One finished good (e.g. `MOT-SM-001`) with 5–15 components max.  
- Set **Operating Cost** or use **Routing** only if time allows.

### 3.4 Manufacturing settings

- [ ] Enable **Manufacturing** domain / settings per version.  
- [ ] **BOM** active; **Default BOM** on item if applicable.  
- [ ] **Workstation** / **Workstation Type** if routing demo is in scope.

---

## 4. Optional: CRM & Quality

- **Lead** + **Opportunity** — one scripted opportunity linked to a **Quotation**.  
- **Quality Inspection Template** — attach to **Purchase Receipt** or **Delivery Note** (one template only).

---

## 5. Demo script — document sequence (technical)

Execute in order for a clean narrative:

1. **Opening stock** (if needed): Stock Entry → Material Receipt for RM only.  
2. **Sales flow:** Quotation → Sales Order (partial or full).  
3. **MRP / Material Request** (manual is fine): MR → PO → Purchase Receipt → PI.  
4. **Manufacturing:** Work Order from SO or manually; Submit WO → complete Job Card (if used) → Manufacture stock entry.  
5. **Fulfillment:** Delivery Note from SO → Sales Invoice.  
6. **Accounts:** Payment Entry against SI; show **General Ledger** / **Trial Balance** snapshot.  
7. **Reports:** Stock Balance, Stock Ledger, Production Planning (if enabled).

---

## 6. Roles for demo users (recommended)

Create users (not only Administrator):

| User | Roles | Purpose |
|------|-------|---------|
| demo.sales@local | Sales User, Stock User (read) | Quotation / SO |
| demo.store@local | Stock User, Purchase User | Receipts |
| demo.mfg@local | Manufacturing User | Work Order |
| demo.accounts@local | Accounts User | Invoice / payment |

Use **Role Permission Manager** if you need to tighten fields.

---

## 7. Data reset between demos

- Option A: **Restore** from a SQL snapshot of the demo DB (fastest).  
- Option B: Script **cancel/amend** documents in reverse order (invoice → DN → SO) or use a fresh site `demo2.localhost`.  
- Keep a **golden backup** after masters are loaded and before first transactional demo.

---

## 8. Common pitfalls

| Issue | Remedy |
|-------|--------|
| Stock negative | Opening stock or allow negative stock off for demo |
| GST wrong | Company GST settings + item tax templates + party GSTIN |
| Cannot submit WO | BOM inactive, wrong warehouse, or item not manufactured |
| Costing looks zero | Enable valuation method; post stock entries; check price lists |
| Slow demo | Pre-submit long-running docs; use “Resume demo” from saved SO |

---

## 9. Bench commands reference (Linux/WSL)

```bash
cd ~/frappe/frappe-bench
bench use erpnext.localhost
# New site (if needed)
# bench new-site demo.sonal.local --db-root-username root --mariadb-root-password ***
bench --site erpnext.localhost migrate
bench --site erpnext.localhost clear-cache
```

Import fixtures (if you create custom JSON fixtures in a custom app — advanced).

---

## 10. Deliverables checklist for presales

- [ ] Slide deck content synced with `Sonal_Motors_ERP_Pitch_Slides.md`  
- [ ] Owner print doc `Sonal_Motors_ERP_Pitch_Owner_Print.md`  
- [ ] This developer guide executed once as **dry run**  
- [ ] Screenshot pack (optional): SO, WO, Stock Ledger, GST invoice  

---

## Revision

| Ver | Date | Author notes |
|-----|------|--------------|
| 1.0 | 2026-04-08 | Initial developer demo guide |
