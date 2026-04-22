# Phase 06: add-user-management-and-role-based-permissions - Pattern Map

**Mapped:** 2026-04-22
**Files analyzed:** 5
**Analogs found:** 5 / 5

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|---|---|---|---|---|
| `.planning/phases/06-add-user-management-and-role-based-permissions/01-PLAN.md` | config | batch | `.planning/phases/05-management-coverage-pack/05-01-PLAN.md` | exact |
| `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md` | config | transform | `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md` | exact |
| `docs/Sonal_Motors_Live_Flow_Runbook.md` | utility | request-response | `docs/Sonal_Motors_Live_Flow_Runbook.md` | exact |
| `erpnext/hooks.py` (reference point for permission lifecycle behavior) | hook | event-driven | `erpnext/hooks.py` (`doc_events["User"]`) | exact |
| `erpnext/desktop_icon/erpnext.json` (cross-check branding/owner demo continuity) | config | transform | `erpnext/desktop_icon/erpnext.json` | exact |

## Pattern Assignments

### `.planning/phases/06-add-user-management-and-role-based-permissions/01-PLAN.md` (config, batch)

**Analog:** `.planning/phases/05-management-coverage-pack/05-01-PLAN.md`

**Frontmatter + execution metadata pattern** (lines 1-32):
```yaml
---
phase: "05"
plan: "01"
type: execute
wave: 1
depends_on: []
files_modified:
  - docs/Sonal_Motors_ERP_Demo_Ready_Setup.md
autonomous: true
requirements:
  - MGMT-01
---
```

**Task block structure pattern** (lines 57-125):
```xml
<tasks>
<task type="auto">
  <name>Task ...</name>
  <read_first>...</read_first>
  <files>...</files>
  <action>...</action>
  <acceptance_criteria>...</acceptance_criteria>
  <verify><automated>rg ...</automated></verify>
  <done>...</done>
</task>
</tasks>
```

**Threat model + verification closure pattern** (lines 129-155):
```markdown
<threat_model>
## Trust Boundaries
| Boundary | Description |
...
## STRIDE Threat Register
| Threat ID | Category | Component | Disposition | Mitigation Plan |
...
</threat_model>
```

---

### `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md` (config, transform)

**Analog:** `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md`

**Canonical single-doc extension pattern** (lines 44-57):
```markdown
## Management Coverage Pack (MGMT-01, MGMT-02, MGMT-03)

Use this block for management Q&A...
### Tier A — presenter index (jump links)
| Module | Jump |
|--------|------|
| Stock | [Stock](#mgmt-tier-a-stock) |
```

**Owner-language bullets + concrete desk path pattern** (lines 58-77):
```markdown
### <a id="mgmt-tier-a-stock"></a> Tier A — Stock
- **Desk entry:** `Stock` home or `Stock > Stock Ledger`
- **Concrete screen/report:** **Stock Ledger** first, then **Stock Balance**
- **Owner-language talk tracks:**
  - **Audit confidence:** ...
```

**Deterministic naming and backup continuity pattern** (lines 195-212):
```markdown
## Required backup documents for deterministic continuity (FLOW-01 to FLOW-03)
- `QT-BKP-SM-LL-YYYYMMDD-01`
- `SO-BKP-SM-LL-YYYYMMDD-01`
...
Use the same naming family `SM-LL-YYYYMMDD-01` in live and backup records for traceability.
```

---

### `docs/Sonal_Motors_Live_Flow_Runbook.md` (utility, request-response)

**Analog:** `docs/Sonal_Motors_Live_Flow_Runbook.md`

**Step template with fallback pattern** (lines 18-30):
```markdown
## Step 1 - FLOW-01: Create Quotation
- **ERP action path:** ...
- **Live action:** ...
- **Expected output/status:** ...
- **Owner-language callout:** ...
- **Fallback trigger:** ...
- **Backup handoff:** ...
```

**One-retry continuity guardrail pattern** (lines 158-163):
```markdown
## Continuity guardrail
- Maximum retries per step: **1**
- Second failure at same step: **switch to backup immediately**
- Never restart the full chain live...
```

**Management addendum cross-linking pattern** (lines 150-157):
```markdown
## Management Q&A addendum — CRM & Quality (Tier B)
- **When to use:** After the primary FLOW chain...
- **Setup doc:** Full presenter storyboards and anchors live in ...
```

---

### `erpnext/hooks.py` (hook, event-driven)

**Analog:** `erpnext/hooks.py` (`doc_events` section)

**User lifecycle event hook pattern** (lines 357-361):
```python
"User": {
	"after_insert": "frappe.contacts.doctype.contact.contact.update_contact",
	"validate": "erpnext.setup.doctype.employee.employee.validate_employee_role",
	"on_update": "erpnext.portal.utils.set_default_role",
},
```

**Implication for Phase 06 planning:** keep Phase 06 implementation standard-config-first (User/Role/Profile/User Permission in Desk) and avoid custom hook additions unless a real gap is proven.

---

### `erpnext/desktop_icon/erpnext.json` (config, transform)

**Analog:** `erpnext/desktop_icon/erpnext.json`

**Branding continuity config pattern** (lines 9-13):
```json
"label": "Sonal Motors ERP",
"link": "/app/home",
"logo_url": "/assets/erpnext/images/sonal-motors-logo.png",
```

**Implication for Phase 06 planning:** user/role demo documentation should preserve this owner-facing app identity language and avoid introducing conflicting app labels.

## Shared Patterns

### Single canonical setup doc first
**Source:** `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md`  
**Apply to:** USER-03 documentation updates and role-permission matrix insertion
```markdown
Use one primary doc section with anchors and concise owner-language blocks rather than creating separate v1 docs.
```

### Deterministic naming and continuity language
**Source:** `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md`, `docs/Sonal_Motors_Live_Flow_Runbook.md`  
**Apply to:** demo-user identifiers, smoke-check references, owner walkthrough examples
```markdown
Use stable naming stems (`sonal.demo.<role>@...`, `SM-LL-YYYYMMDD-01`) and explicit fallback wording for live demo resilience.
```

### Plan artifact contract style
**Source:** `.planning/phases/05-management-coverage-pack/05-01-PLAN.md`, `.planning/phases/04-buying-and-accounts-readiness/04-01-PLAN.md`  
**Apply to:** any refinement of `01-PLAN.md` during phase planning
```markdown
Structure plans with: YAML frontmatter -> objective -> context -> auto tasks with acceptance/verify -> threat model -> success criteria -> output summary file.
```

### Permission behavior anchored to standard hooks
**Source:** `erpnext/hooks.py` (`doc_events["User"]`)  
**Apply to:** implementation boundaries for USER-01 and USER-02
```python
"validate": "erpnext.setup.doctype.employee.employee.validate_employee_role",
"on_update": "erpnext.portal.utils.set_default_role",
```

## No Analog Found

None. All likely Phase 06 planning/doc/config touchpoints have strong in-repo analogs.

## Metadata

**Analog search scope:** `.planning/phases/04-*`, `.planning/phases/05-*`, `docs/`, `erpnext/hooks.py`, `erpnext/desktop_icon/erpnext.json`  
**Files scanned:** 9  
**Pattern extraction date:** 2026-04-22
