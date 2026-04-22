---
phase: 06
slug: add-user-management-and-role-based-permissions
status: draft
nyquist_compliant: true
wave_0_complete: false
created: 2026-04-22
---

# Phase 06 - Validation Strategy

> Per-phase validation contract for feedback sampling during execution.

---

## Test Infrastructure

| Property | Value |
|----------|-------|
| **Framework** | ERPNext/Frappe functional smoke verification (manual role-login checks) |
| **Config file** | none - execution is UI-driven in ERPNext demo site |
| **Quick run command** | `role-wise smoke checklist in .planning/phases/06-add-user-management-and-role-based-permissions/verification-notes/06-user-role-smoke-checklist.md` |
| **Full suite command** | `bench run-tests --app erpnext` (only in bench-enabled environment) |
| **Estimated runtime** | ~300 seconds |

---

## Sampling Rate

- **After every task commit:** Run role-wise smoke checklist quick pass for touched personas
- **After every plan wave:** Run full role matrix smoke pass across Sales, Stores, Manufacturing, Accounts, Owner/Admin
- **Before `/gsd-verify-work`:** Full walkthrough and smoke evidence must be green
- **Max feedback latency:** 300 seconds

---

## Per-Task Verification Map

| Task ID | Plan | Wave | Requirement | Threat Ref | Secure Behavior | Test Type | Automated Command | File Exists | Status |
|---------|------|------|-------------|------------|-----------------|-----------|-------------------|-------------|--------|
| 06-01-01 | 06-01 | 1 | USER-01 | T-06-01 / T-06-02 | Deterministic user roster and credential handling without privilege leakage | manual | `rg -n "sonal\\.demo\\.(sales|stores|manufacturing|accounts|owner)|shared strong demo password|separate.*admin" docs/Sonal_Motors_ERP_Demo_Ready_Setup.md` | ✅ | ⬜ pending |
| 06-01-02 | 06-01 | 1 | USER-02 | T-06-01 / T-06-03 / T-06-04 | Persona lanes enforced with explicit denied zones and evidence rows | manual | `rg -n "permission matrix|Role Profile|Role Permissions Manager|User Permission|Warehouse|denied|cannot" docs/Sonal_Motors_ERP_Demo_Ready_Setup.md` | ✅ | ⬜ pending |
| 06-02-01 | 06-02 | 2 | USER-03 | T-06-05 / T-06-06 | Owner walkthrough proves boundaries and activity evidence on submitted records | manual | `rg -n "governance walkthrough|User list|Activity|Versions|submitted (Sales Order|Stock Entry)" docs/Sonal_Motors_ERP_Demo_Ready_Setup.md` | ✅ | ⬜ pending |
| 06-02-02 | 06-02 | 2 | USER-03 | T-06-07 / T-06-08 | Access Log remains optional; canonical doc + runbook cues stay aligned | manual | `rg -n "Access Log|optional|non-blocking" docs/Sonal_Motors_ERP_Demo_Ready_Setup.md && rg -n "governance|activity|submitted (Sales Order|Stock Entry)" docs/Sonal_Motors_Live_Flow_Runbook.md` | ✅ | ⬜ pending |

*Status: ⬜ pending · ✅ green · ❌ red · ⚠ flaky*

---

## Wave 0 Requirements

- [ ] Confirm exact role names available on active demo site before assigning role bundles.
- [ ] Ensure verification-notes directory/checklist file exists before smoke evidence capture.
- [ ] Confirm one submitted transaction reference (Sales Order or Stock Entry) for USER-03 activity proof.

---

## Manual-Only Verifications

| Behavior | Requirement | Why Manual | Test Instructions |
|----------|-------------|------------|-------------------|
| Sales persona can create quotation/sales order but cannot change Accounts settings | USER-02 | Role behavior depends on live ERP role matrix | Log in as Sales -> create draft quotation -> attempt Accounts settings access -> expect denial and capture evidence |
| Stores persona performs stock actions but is blocked from sensitive finance setup | USER-02 | Requires live role + optional warehouse scope behavior | Log in as Stores -> perform stock entry step -> attempt finance setup page -> expect denial and capture evidence |
| Owner/Admin walkthrough shows who has access and who changed what | USER-03 | Requires real submitted doc and timeline evidence | Log in as Owner/Admin -> open Users and roles -> open submitted Sales Order/Stock Entry -> show Activity/Versions (+ Access Log if available) |

---

## Validation Sign-Off

- [x] All tasks have `<automated>` verify or clearly documented manual verification
- [x] Sampling continuity: no three consecutive tasks without verification evidence
- [x] Wave 0 lists all pending preconditions
- [x] No watch-mode flags
- [x] Feedback latency target under 300s for quick checks
- [x] `nyquist_compliant: true` set in frontmatter

**Approval:** pending
