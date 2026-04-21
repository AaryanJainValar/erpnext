# Stock impact proof (MFG-03, D-05)

**Captured transaction (Task 1):** `work_order` **MFG-WO-2026-00001** for **FM-IND-001**; `voucher_no` **MAT-STE-2026-00007** (Material Transfer for Manufacture), **MAT-STE-2026-00008** (Manufacture). **Posting Date** window: **2026-04-21**.

**Canonical vs ERP warehouse names:** Checklist uses **Raw Material - _TC**, **WIP Warehouse - _TC**, **Finished Goods - _TC**. On site **erpnext.localhost** (Agilux Solution), use **Stores - AS**, **Work In Progress - AS**, **Finished Goods - AS** in report filters.

---

## 1) Stock Ledger — primary proof (D-05)

**Report:** Stock Ledger

**Mandatory filters (deterministic replay):**

Machine-readable filter line (copy/paste checks): `Item Code = FM-IND-001`, `Voucher Type = Stock Entry`, `Voucher No` in captured stock entries.

- **Item Code** = **FM-IND-001**
- **Voucher Type** = **Stock Entry**
- **Voucher No** in (**MAT-STE-2026-00007**, **MAT-STE-2026-00008**) — use “In” list / multi-select where available
- **Warehouse** in (**Work In Progress - AS**, **Finished Goods - AS**) — canonical labels: **WIP Warehouse - _TC**, **Finished Goods - _TC**
- **From Date** / **To Date** = **2026-04-21** (same single-day window as posting)

**Evidence columns to capture (per row):**

- **voucher_no**
- **actual_qty**
- **qty_after_transaction**

**Causality (same work-order):**

- Capture **one inward** and **one outward** movement tied to **MFG-WO-2026-00001** (same work-order narrative):
  - **Inward:** For **FM-IND-001**, the **Manufacture** Stock Entry row into **Finished Goods - AS** (canonical **Finished Goods - _TC**) shows **actual_qty** > 0 (finished good receipt).
  - **Outbound:** For the same manufacturing story, open Stock Ledger with **Item Code** = **SPR-ROTOR-001** (or any BOM component), **Voucher Type** = **Stock Entry**, **Voucher No** = **MAT-STE-2026-00007**, warehouses including **Stores - AS** and **Work In Progress - AS** (canonical **Raw Material - _TC** / **WIP Warehouse - _TC**), same **Posting Date** — capture **actual_qty** negative/outbound from store/WIP. This pairs the same **work_order** trail when **FM-IND-001** only shows the inward FG line.
