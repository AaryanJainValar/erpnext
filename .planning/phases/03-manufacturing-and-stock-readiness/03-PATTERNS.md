# Phase 03: manufacturing-and-stock-readiness - Pattern Map

**Mapped:** 2026-04-21
**Files analyzed:** 8
**Analogs found:** 7 / 8

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|---|---|---|---|---|
| `erpnext/setup/doctype/item_group/*.json` (demo item-group seed records) | config | CRUD | `erpnext/setup/doctype/item_group/item_group.py` | role-match |
| `erpnext/stock/doctype/item/*.json` (demo finished/accessory/spare items) | config | CRUD | `erpnext/manufacturing/doctype/bom/bom.py` | flow-match |
| `erpnext/manufacturing/doctype/bom/*.json` (flagship BOM seed) | model | CRUD | `erpnext/manufacturing/doctype/bom/bom.py` | exact |
| `erpnext/manufacturing/doctype/work_order/*.json` or scripted work-order transaction fixture | model | request-response | `erpnext/manufacturing/doctype/work_order/work_order.py` | exact |
| `erpnext/stock/report/stock_ledger/*` (report filter/presentation usage in validation script) | utility | transform | `erpnext/stock/report/stock_ledger/stock_ledger.py` | exact |
| `erpnext/stock/report/stock_balance/*` (summary proof usage in validation script) | utility | transform | `erpnext/stock/report/stock_balance/stock_balance.py` | exact |
| `.planning/phases/03-manufacturing-and-stock-readiness/verification-notes/*.md` | test | batch | `erpnext/stock/report/stock_balance/test_stock_balance.py` | flow-match |
| `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md` (phase-3 section updates) | utility | transform | — | no-analog |

## Pattern Assignments

### `erpnext/setup/doctype/item_group/*.json` (config, CRUD)

**Analog:** `erpnext/setup/doctype/item_group/item_group.py`

**Hierarchy/root guard pattern** (lines 33-38):
```python
def validate(self):
	if not self.parent_item_group and not frappe.in_test:
		if frappe.db.exists("Item Group", _("All Item Groups")):
			self.parent_item_group = _("All Item Groups")
	self.validate_item_group_defaults()
	self.check_item_tax()
```

**Tree/cache pattern** (lines 55-66):
```python
def on_update(self):
	NestedSet.on_update(self)
	self.validate_one_root()
	self.delete_child_item_groups_key()

def delete_child_item_groups_key(self):
	frappe.cache().hdel("child_item_groups", self.name)
```

**Apply in Phase 03:** Seed groups in parent-first order (`All Item Groups` -> `Finished Motors` -> subgroup), keep hierarchy updates coherent with nested-set behavior.

---

### `erpnext/manufacturing/doctype/bom/*.json` (model, CRUD)

**Analog:** `erpnext/manufacturing/doctype/bom/bom.py`

**Naming/version pattern** (lines 183-197):
```python
def autoname(self):
	search_key = f"{self.doctype}-{self.item}%"
	existing_boms = frappe.get_all(
		"BOM", filters={"name": search_key, "amended_from": ["is", "not set"]}, pluck="name"
	)
	index = self.get_index_for_bom(existing_boms)
	prefix = self.doctype
	suffix = "%.3i" % index
	bom_name = f"{prefix}-{self.item}-{suffix}"
```

**Validation pipeline pattern** (lines 275-306):
```python
def validate(self):
	self.route = frappe.scrub(self.name).replace("_", "-")
	...
	self.validate_materials()
	self.validate_transfer_against()
	...
	self.calculate_cost()
	self.update_exploded_items(save=False)
	self.update_stock_qty()
```

**Submitted/default behavior pattern** (lines 397-399 and 676-693):
```python
def on_submit(self):
	self.manage_default_bom()
	self.update_bom_creator_status()

def manage_default_bom(self):
	if self.is_default and self.is_active:
		...
		frappe.db.set_value("Item", self.item, "default_bom", self.name)
```

**Apply in Phase 03:** Keep one flagship submitted BOM, mark default for selected finished motor, and avoid post-submit ad-hoc mutation.

---

### `erpnext/manufacturing/doctype/work_order/*.json` or scripted transaction fixture (model, request-response)

**Analog:** `erpnext/manufacturing/doctype/work_order/work_order.py`

**Work-order validation sequence** (lines 186-220):
```python
def validate(self):
	self.validate_production_item()
	if self.bom_no:
		validate_bom_no(self.production_item, self.bom_no)
	...
	self.validate_qty()
	self.validate_transfer_against()
	self.validate_operation_time()
	self.status = self.get_status()
	...
	self.set_required_items(reset_only_qty=len(self.get("required_items")))
```

**Submit side-effects pattern** (lines 782-800):
```python
def on_submit(self):
	self.validate_warehouse()
	...
	self.update_ordered_qty()
	self.update_reserved_qty_for_production()
	self.update_completed_qty_in_material_request()
	self.update_planned_qty()
	self.create_job_card()
```

**Stock-entry generation pattern** (lines 2387-2445):
```python
def make_stock_entry(work_order_id: str, purpose: str, qty: float | None = None, ...):
	work_order = frappe.get_doc("Work Order", work_order_id)
	stock_entry = frappe.new_doc("Stock Entry")
	stock_entry.purpose = purpose
	stock_entry.work_order = work_order_id
	stock_entry.from_bom = 1
	...
	stock_entry.get_items()
	stock_entry.set_secondary_items_from_job_card()
```

**Apply in Phase 03:** Use standard Work Order -> Stock Entry path (no bypass) so Stock Ledger/Stock Balance remain transaction-linked.

---

### `erpnext/stock/report/stock_ledger/*` consumption in demo validation (utility, transform)

**Analog:** `erpnext/stock/report/stock_ledger/stock_ledger.py`

**Report execution pattern** (lines 22-29):
```python
def execute(filters=None):
	is_reposting_item_valuation_in_progress()
	include_uom = filters.get("include_uom")
	columns = get_columns(filters)
	items = get_items(filters)
	sl_entries = get_stock_ledger_entries(filters, items)
```

**Ledger data query pattern** (lines 436-466):
```python
def get_stock_ledger_entries(filters, items):
	...
	query = (
		frappe.qb.from_(sle)
		.select(... sle.actual_qty, ... sle.stock_value_difference, sle.voucher_no, ...)
		.where((sle.docstatus < 2) & (sle.is_cancelled == 0) & (sle.posting_datetime[from_date:to_date]))
		.orderby(sle.posting_datetime)
	)
```

**Apply in Phase 03:** Validate stock impact primarily with voucher-linked Stock Ledger rows constrained by item/warehouse/date filters.

---

### `erpnext/stock/report/stock_balance/*` consumption in demo validation (utility, transform)

**Analog:** `erpnext/stock/report/stock_balance/stock_balance.py`

**Report entrypoint pattern** (lines 39-40):
```python
def execute(filters: StockBalanceFilter | None = None):
	return StockBalanceReport(filters).run()
```

**Balanced aggregation pattern** (lines 370-386):
```python
if entry.posting_date < self.from_date or entry.voucher_no in self.opening_vouchers.get(entry.voucher_type, []):
	qty_dict.opening_qty += qty_diff
	qty_dict.opening_val += value_diff
...
qty_dict.bal_qty += qty_diff
qty_dict.bal_val += value_diff
```

**Columns for summary proof pattern** (lines 520-548):
```python
{"label": _("Balance Qty"), "fieldname": "bal_qty", ...}
{"label": _("Balance Value"), "fieldname": "bal_val", ...}
{"label": _("Opening Qty"), "fieldname": "opening_qty", ...}
{"label": _("Opening Value"), "fieldname": "opening_val", ...}
```

**Apply in Phase 03:** Pair this summary report with Stock Ledger as D-06 companion proof for owner-friendly audit confidence.

---

### `.planning/phases/03-manufacturing-and-stock-readiness/verification-notes/*.md` (test, batch)

**Analog:** `erpnext/stock/report/stock_balance/test_stock_balance.py`

**Invariant-based validation pattern** (lines 63-74):
```python
for row in rows:
	self.assertAlmostEqual(row.bal_qty, row.opening_qty + row.in_qty - row.out_qty, msg)
	self.assertAlmostEqual(row.bal_val, row.opening_val + row.in_val - row.out_val, msg)
	last_sle = item_wh_stock[(row.item_code, row.warehouse)]
	self.assertAlmostEqual(row.bal_qty, last_sle.qty_after_transaction, 3)
	self.assertAlmostEqual(row.bal_val, last_sle.stock_value, 3)
```

**Apply in Phase 03:** Manual checklist should explicitly verify both invariants after manufacturing transaction, not just screenshot rows.

## Shared Patterns

### Validation-first document lifecycle
**Source:** `erpnext/manufacturing/doctype/bom/bom.py`, `erpnext/manufacturing/doctype/work_order/work_order.py`
**Apply to:** BOM and Work Order seed/fixture steps
```python
# BOM
def validate(self):
	...
	self.validate_materials()
	self.calculate_cost()

# Work Order
def validate(self):
	...
	validate_bom_no(self.production_item, self.bom_no)
	self.set_required_items(...)
```

### Transaction-linked stock proof
**Source:** `erpnext/manufacturing/doctype/work_order/work_order.py`, `erpnext/stock/report/stock_ledger/stock_ledger.py`
**Apply to:** Manufacturing demo run + report validation
```python
# transaction creation
stock_entry.work_order = work_order_id
stock_entry.from_bom = 1

# ledger proof
sl_entries = get_stock_ledger_entries(filters, items)
```

### Summary + causality report pairing
**Source:** `erpnext/stock/report/stock_ledger/stock_ledger.py`, `erpnext/stock/report/stock_balance/stock_balance.py`
**Apply to:** MFG-03 proof flow
```python
# detailed causality
{"fieldname": "voucher_type"}, {"fieldname": "voucher_no"}

# summary position
{"fieldname": "bal_qty"}, {"fieldname": "bal_val"}
```

## No Analog Found

| File | Role | Data Flow | Reason |
|---|---|---|---|
| `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md` (phase-3 narrative update) | utility | transform | Existing repo has no stable docs template specifically for Sonal owner-demo phase sections; follow existing doc tone and structure directly in file. |

## Metadata

**Analog search scope:** `erpnext/setup/doctype/item_group/`, `erpnext/manufacturing/doctype/bom/`, `erpnext/manufacturing/doctype/work_order/`, `erpnext/stock/report/stock_ledger/`, `erpnext/stock/report/stock_balance/`
**Files scanned:** 7
**Pattern extraction date:** 2026-04-21
