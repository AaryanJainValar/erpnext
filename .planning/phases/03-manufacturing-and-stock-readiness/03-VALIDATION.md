---
phase: 03
slug: manufacturing-and-stock-readiness
status: draft
nyquist_compliant: false
wave_0_complete: false
created: 2026-04-21
---

# Phase 03 - Validation Strategy

> Per-phase validation contract for feedback sampling during execution.

---

## Test Infrastructure

| Property | Value |
|----------|-------|
| **Framework** | Frappe/ERPNext bench test runner (python unittest-backed) |
| **Config file** | `pyproject.toml`, `.pre-commit-config.yaml` |
| **Quick run command** | `bench --site test_site run-tests --module erpnext.manufacturing --module erpnext.stock` |
| **Full suite command** | `bench --site test_site run-parallel-tests --app erpnext --use-orchestrator` |
| **Estimated runtime** | ~240 seconds |

---

## Sampling Rate

- **After every task commit:** Run `bench --site test_site run-tests --module erpnext.manufacturing --module erpnext.stock`
- **After every plan wave:** Run `bench --site test_site run-parallel-tests --app erpnext --use-orchestrator`
- **Before `/gsd-verify-work`:** Full suite must be green
- **Max feedback latency:** 300 seconds

---

## Per-Task Verification Map

| Task ID | Plan | Wave | Requirement | Threat Ref | Secure Behavior | Test Type | Automated Command | File Exists | Status |
|---------|------|------|-------------|------------|-----------------|-----------|-------------------|-------------|--------|
| 03-01-01 | 01 | 1 | MFG-01 | T-03-01 / - | Item group setup changes remain role-safe and auditable | integration | `bench --site test_site run-tests --module erpnext.stock` | ❌ W0 | ⬜ pending |
| 03-01-02 | 01 | 1 | MFG-02 | T-03-02 / - | BOM structure persists without hidden side effects | integration | `bench --site test_site run-tests --module erpnext.manufacturing` | ❌ W0 | ⬜ pending |
| 03-01-03 | 01 | 1 | MFG-03 | T-03-03 / - | Stock report outputs reflect manufacturing transactions correctly | integration | `bench --site test_site run-tests --module erpnext.stock` | ❌ W0 | ⬜ pending |

*Status: ⬜ pending · ✅ green · ❌ red · ⚠️ flaky*

---

## Wave 0 Requirements

- [ ] `erpnext/stock/tests/test_phase03_item_groups.py` - stubs for MFG-01
- [ ] `erpnext/manufacturing/tests/test_phase03_flagship_bom.py` - stubs for MFG-02
- [ ] `erpnext/stock/tests/test_phase03_stock_impact.py` - stubs for MFG-03

---

## Manual-Only Verifications

| Behavior | Requirement | Why Manual | Test Instructions |
|----------|-------------|------------|-------------------|
| Owner-facing demo readability of product-family structure and report narrative | MFG-01, MFG-03 | Business storytelling quality is subjective and best validated live | Run dry demo: open item groups, execute flagship work order, show Stock Ledger + summary report, confirm explanation clarity with non-technical reviewer |

---

## Validation Sign-Off

- [ ] All tasks have `<automated>` verify or Wave 0 dependencies
- [ ] Sampling continuity: no 3 consecutive tasks without automated verify
- [ ] Wave 0 covers all MISSING references
- [ ] No watch-mode flags
- [ ] Feedback latency < 300s
- [ ] `nyquist_compliant: true` set in frontmatter

**Approval:** pending
