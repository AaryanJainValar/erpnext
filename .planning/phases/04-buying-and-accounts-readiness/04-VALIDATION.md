---
phase: 04
slug: buying-and-accounts-readiness
status: draft
nyquist_compliant: false
wave_0_complete: false
created: 2026-04-21
---

# Phase 04 — Validation Strategy

> Per-phase validation contract for feedback sampling during execution.

---

## Test Infrastructure

| Property | Value |
|----------|-------|
| **Framework** | Frappe/ERPNext bench (manual + `bench execute` for evidence) |
| **Config file** | `pyproject.toml` |
| **Quick run command** | `bench --site <site> execute frappe.get_all --kwargs "{'doctype':'Purchase Order','filters':{'docstatus':1},'fields':['name','supplier','status'],'limit':5}"` |
| **Full suite command** | `bench --site <site> run-tests --module erpnext.buying --module erpnext.accounts` |
| **Estimated runtime** | ~120–300 seconds (module tests) |

---

## Sampling Rate

- **After procurement tasks:** Confirm MR/PO exist in DB via `get_all` / evidence log grep.
- **After accounts tasks:** Confirm SI/PE linkage via evidence log and outstanding amount checks.
- **Before owner demo:** Run manual-only row in table below.

---

## Per-Task Verification Map

| Task ID | Plan | Wave | Requirement | Threat Ref | Secure Behavior | Test Type | Automated Command | File Exists | Status |
|---------|------|------|-------------|------------|-----------------|-----------|-------------------|-------------|--------|
| 04-01-01 | 01 | 1 | BUY-01 | T-04-01 / - | Supplier/MR/PO created with auditable naming | integration | `bench --site <site> run-tests --module erpnext.buying` | ❌ W0 | ⬜ pending |
| 04-01-02 | 01 | 1 | BUY-01 | T-04-02 / - | Demo docs do not expose secrets | doc grep | `rg "MR-BKP-SM-LL|PO-BKP-SM-LL" docs/Sonal_Motors_ERP_Demo_Ready_Setup.md docs/Sonal_Motors_Live_Flow_Runbook.md` | ✅ | ⬜ pending |
| 04-02-01 | 02 | 2 | ACC-01 | T-04-03 / - | Payment allocation only against intended invoice | integration | `bench --site <site> execute frappe.get_all --kwargs "{'doctype':'Payment Entry','filters':{'docstatus':1},'fields':['name','party','paid_amount'],'limit':5}"` | ❌ W0 | ⬜ pending |
| 04-02-02 | 02 | 2 | ACC-01, ACC-02 | T-04-04 / - | AR/party views read-only demo path | manual | see Manual-Only | ✅ | ⬜ pending |

---

## Wave 0 Requirements

- [ ] Existing ERPNext buying/accounts tests remain green when core app is unchanged — **no new Wave 0 stubs required** for doc-only deliverables.

---

## Manual-Only Verifications

| Behavior | Requirement | Why Manual | Test Instructions |
|----------|-------------|------------|---------------------|
| Owner understands MR→PO without RFQ noise | BUY-01 | Story pacing | Dry run: open MR-BKP then PO-BKP, narrate in business language under 3 min |
| Invoice → payment → AR trail hangs together | ACC-01 | UX clarity | Open SI from runbook, PE allocation, then Party Ledger / AR for customer |
| GST story fits owner expectations | ACC-02 | Subjective tone | Confirm invoice shows tax rows + GSTIN; say compliance one-liner without opening GSTR |

---

## Validation Sign-Off

- [ ] Evidence logs contain grep-verifiable document names
- [ ] Runbook + Demo Ready Setup list the same backup stems
- [ ] `nyquist_compliant: true` set when above are green

**Approval:** pending
