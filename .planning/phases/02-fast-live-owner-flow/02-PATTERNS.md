# Phase 2: Fast Live Owner Flow - Pattern Map

**Mapped:** 2026-04-21  
**Files analyzed:** 10  
**Analogs found:** 9 / 10

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|---|---|---|---|---|
| `.planning/phases/02-fast-live-owner-flow/02-PLAN.md` | config | request-response | `.planning/phases/01-sonal-branding-and-identity/01-PLAN.md` | role-match |
| `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md` | config | batch | `docs/Sonal_Motors_Developer_Demo_Guide.md` | role-match |
| `docs/Sonal_Motors_Developer_Demo_Guide.md` | config | batch | `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md` | role-match |
| `docs/Sonal_Motors_ERP_Pitch_Slides.md` | component | request-response | `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md` | partial |
| `erpnext/selling/doctype/quotation/quotation.py` (touchpoint) | controller | request-response | `erpnext/selling/doctype/sales_order/sales_order.py` | role-match |
| `erpnext/selling/doctype/sales_order/sales_order.py` (touchpoint) | controller | request-response | `erpnext/stock/doctype/delivery_note/delivery_note.py` | exact |
| `erpnext/manufacturing/doctype/work_order/work_order.py` (touchpoint) | model | event-driven | `erpnext/selling/doctype/sales_order/sales_order.py` | partial |
| `erpnext/stock/doctype/delivery_note/delivery_note.py` (touchpoint) | controller | request-response | `erpnext/selling/doctype/sales_order/sales_order.py` | exact |
| `erpnext/accounts/doctype/payment_entry/payment_entry.py` (touchpoint) | service | transform | `erpnext/stock/doctype/delivery_note/delivery_note.py` | partial |
| `docs/Sonal_Motors_Live_Flow_Runbook.md` (implied new artifact) | test | batch | `docs/Sonal_Motors_Developer_Demo_Guide.md` | no-analog |

## Pattern Assignments

### `.planning/phases/02-fast-live-owner-flow/02-PLAN.md` (config, request-response)

**Analog:** `.planning/phases/01-sonal-branding-and-identity/01-PLAN.md`  
**Use pattern:** phase tasks are split into deterministic checkpoints with explicit validation and rollback-safe ordering.  
**Copy structure:** Objective -> Task blocks -> Validation checklist -> Exit criteria.

### `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md` (config, batch)

**Analog:** `docs/Sonal_Motors_Developer_Demo_Guide.md`

**Checklist pattern** (lines 17-25):
```markdown
## 2. Company master setup (checklist)

- [ ] **Company** — name: e.g. “Demo Motors Pvt Ltd” or “Sonal Demo” ...
- [ ] **Country** India; **Currency** INR.
- [ ] **GST** — enable GST India ...
- [ ] **Warehouses** — e.g. `Stores - RM`, `WIP`, `Finished Goods`, `Rejected` (optional).
```

**Live-sequence pattern** (lines 78-88):
```markdown
## 5. Demo script — document sequence (technical)

1. **Opening stock** ...
2. **Sales flow:** Quotation -> Sales Order ...
3. **MRP / Material Request** ...
4. **Manufacturing:** Work Order ...
5. **Fulfillment:** Delivery Note -> Sales Invoice.
6. **Accounts:** Payment Entry ...
```

### `erpnext/selling/doctype/quotation/quotation.py` (controller, request-response)

**Analog:** `erpnext/selling/doctype/sales_order/sales_order.py`

**Imports + mapper convention** (`quotation.py` lines 7-13):
```python
import frappe
from frappe import _
from frappe.model.document import Document
from frappe.model.mapper import get_mapped_doc

from erpnext.controllers.selling_controller import SellingController
```

**Whitelisted transition wrapper** (`quotation.py` lines 359-375):
```python
@frappe.whitelist()
def make_sales_order(source_name: str, target_doc: str | Document | None = None, args: str | dict | None = None):
    ...
    return _make_sales_order(source_name, target_doc, args=args)
```

**Core mapping pattern** (`quotation.py` lines 459-469):
```python
doclist = get_mapped_doc(
    "Quotation",
    source_name,
    {
        "Quotation": {
            "doctype": "Sales Order",
            "validation": {"docstatus": ["=", 1]},
        },
```

### `erpnext/selling/doctype/sales_order/sales_order.py` (controller, request-response)

**Analog:** `erpnext/stock/doctype/delivery_note/delivery_note.py`

**Delivery transition pattern** (`sales_order.py` lines 1155-1183):
```python
@frappe.whitelist()
def make_delivery_note(source_name: str, target_doc: str | Document | None = None, kwargs: dict | None = None):
    ...
    mapper = {
        "Sales Order": {"doctype": "Delivery Note", "validation": {"docstatus": ["=", 1]}},
        "Sales Taxes and Charges": {"doctype": "Sales Taxes and Charges", "reset_value": True},
    }
```

**Post-map recalculation pattern** (`sales_order.py` lines 1195-1203):
```python
def set_missing_values(source, target):
    target.run_method("set_missing_values")
    target.run_method("set_po_nos")
    target.run_method("calculate_taxes_and_totals")
    target.run_method("set_use_serial_batch_fields")
```

**Invoice transition pattern** (`sales_order.py` lines 1330-1358):
```python
@frappe.whitelist()
def make_sales_invoice(...):
    ...
    def set_missing_values(source, target):
        target.flags.ignore_permissions = True
        target.run_method("set_missing_values")
        target.run_method("set_po_nos")
        target.run_method("calculate_taxes_and_totals")
```

### `erpnext/manufacturing/doctype/work_order/work_order.py` (model, event-driven)

**Analog:** existing event hooks in same file (`on_submit` lifecycle)

**Submit event orchestration** (`work_order.py` lines 782-800):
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

**Guard pattern for demo readiness** (`work_order.py` lines 770-777):
```python
def validate_warehouse(self):
    if not self.wip_warehouse and not self.skip_transfer:
        frappe.throw(_("Work-in-Progress Warehouse is required before Submit"))
    if not self.fg_warehouse:
        frappe.throw(_("Target Warehouse is required before Submit"))
```

### `erpnext/stock/doctype/delivery_note/delivery_note.py` (controller, request-response)

**Analog:** `erpnext/selling/doctype/sales_order/sales_order.py`

**Invoice creation with safety checks** (`delivery_note.py` lines 854-880):
```python
@frappe.whitelist()
def make_sales_invoice(source_name: str, target_doc: str | Document | None = None, args: dict | str | None = None):
    ...
    def set_missing_values(source, target):
        target.run_method("set_missing_values")
        target.run_method("set_po_nos")
        if len(target.get("items")) == 0:
            frappe.throw(_("All these items have already been Invoiced/Returned"))
```

**Mapped-doc item linking pattern** (`delivery_note.py` lines 920-938):
```python
doc = get_mapped_doc(
    "Delivery Note",
    source_name,
    {
        "Delivery Note Item": {
            "doctype": "Sales Invoice Item",
            "field_map": {"name": "dn_detail", "parent": "delivery_note", "so_detail": "so_detail"},
            "postprocess": update_item,
```

### `erpnext/accounts/doctype/payment_entry/payment_entry.py` (service, transform)

**Analog:** whitelisted generator methods in transaction doctypes

**Payment Entry generation pattern** (`payment_entry.py` lines 2865-2920):
```python
@frappe.whitelist()
def get_payment_entry(dt: str, dn: str, ...):
    doc = frappe.get_doc(dt, dn)
    ...
    pe = frappe.new_doc("Payment Entry")
    pe.payment_type = payment_type
    pe.company = doc.company
    pe.posting_date = nowdate()
```

**Reference append pattern** (`payment_entry.py` lines 2996-3007):
```python
pe.append(
    "references",
    {
        "reference_doctype": dt,
        "reference_name": dn,
        "outstanding_amount": outstanding_amount,
        "allocated_amount": outstanding_amount,
    },
)
```

## Shared Patterns

### Document-chain transitions (core phase pattern)
**Sources:**  
- `erpnext/selling/doctype/quotation/quotation.py` (`make_sales_order`)  
- `erpnext/selling/doctype/sales_order/sales_order.py` (`make_delivery_note`, `make_sales_invoice`)  
- `erpnext/stock/doctype/delivery_note/delivery_note.py` (`make_sales_invoice`)  
- `erpnext/accounts/doctype/payment_entry/payment_entry.py` (`get_payment_entry`)

**Apply to:** all FLOW-01..FLOW-06 planning tasks.  
**Pattern:** each transition uses `@frappe.whitelist()` + `get_mapped_doc` + `set_missing_values` + validation guard.

### Pre-flight prerequisite guards
**Source:** `erpnext/manufacturing/doctype/work_order/work_order.py` (`validate_warehouse`)  
**Apply to:** runbook/checklist tasks before live demo.  
**Pattern:** explicit fail-fast checks for missing required setup, then submit.

### Owner-facing scripted structure
**Sources:**  
- `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md`  
- `docs/Sonal_Motors_Developer_Demo_Guide.md`  
- `docs/Sonal_Motors_ERP_Pitch_Slides.md`

**Apply to:** planned runbook and narration artifacts.  
**Pattern:** short sectioned checklists, deterministic sequence, and one-line business value statements per step.

## No Analog Found

| File | Role | Data Flow | Reason |
|---|---|---|---|
| `docs/Sonal_Motors_Live_Flow_Runbook.md` (if created in this phase) | test | batch | Existing docs describe setup and pitch, but none defines per-step fallback trigger matrix tied to FLOW-01..FLOW-06. |

## Metadata

**Analog search scope:** `erpnext/selling`, `erpnext/manufacturing`, `erpnext/stock`, `erpnext/accounts`, `docs`, `.planning/phases`  
**Files scanned:** 10  
**Pattern extraction date:** 2026-04-21
