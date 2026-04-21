# Accounts + GST proof checklist (ACC-01, ACC-02)

**Customer:** `Sonal Demo Customer`  
**Backup docs:** `SI-BKP-SM-LL-20260421-01` → `PE-BKP-SM-LL-20260421-01`

---

## 1. Invoice → payment (primary trail)

1. Open **`Selling > Sales Invoice`** → load **`SI-BKP-SM-LL-20260421-01`** (submitted).
2. Confirm **Outstanding Amount** reflects billed state before payment (or zero if already paid via backup PE).
3. Open linked **`PE-BKP-SM-LL-20260421-01`** via **Links** or **Payment Entry** list.
4. On Payment Entry, open **References** (or **Payment References**) and confirm **reference_doctype** = Sales Invoice and **reference_name** = `SI-BKP-SM-LL-20260421-01` with **allocated_amount** matching the invoice.

**Owner line:** "Here the billed amount and collected amount are tied — nothing disappears between billing and bank."

---

## 2. Accounts Receivable or Party Ledger (supporting view)

**Option A — Accounts Receivable (summary):**

- Path: **`Accounts > Accounts Receivable`** (or **Receivables** workspace).
- Filter **Party** = `Sonal Demo Customer` and the demo **posting date** window.
- Show **Invoiced** vs **Paid** / **Outstanding** columns proving the customer position.

**Option B — General Ledger / Party Ledger:**

- Path: **`Accounts > General Ledger`** (or **Party Ledger** report if enabled).
- Filter **Party** = `Sonal Demo Customer`.
- Point to **Sales Invoice** and **Payment Entry** voucher rows that net the receivable.

**Owner line:** "This is the same story in accounting language — what we billed versus what we collected."

---

## 3. GST proof on Sales Invoice (D-07)

On **`SI-BKP-SM-LL-20260421-01`** (submitted):

1. Scroll to **Items** → expand **Item Wise Tax** / **Taxes** table.
2. Show **CGST** / **SGST** (intrastate) or **IGST** (interstate) rows as configured for India GST.
3. Open **Print** or **Preview** and point to **Company GSTIN** and customer billing context.

**Owner line:** "Tax is calculated on the invoice with the right GST breakup — this is what feeds compliance reporting."

**Out of scope (v1):** Do **not** open **GSTR-1** or **GSTR-3B** for a live filing demo; say returns are generated from posted invoices when Accounts runs the cycle (see runbook FLOW-06 compliance one-liner).

---

## 4. Sequence reminder

- Run **Stock Ledger / Stock Balance** proof (Phase 3) before **Buying addendum** if both are shown.
- **Buying** (MR/PO) → optional before **FLOW-04** per runbook.
- **FLOW-05** (invoice + **GST** rows) → **FLOW-06** (payment + compliance one-liner).
