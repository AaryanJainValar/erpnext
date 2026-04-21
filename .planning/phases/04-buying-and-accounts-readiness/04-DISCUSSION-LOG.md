# Phase 4: buying-and-accounts-readiness - Discussion Log

> **Audit trail only.** Do not use as input to planning, research, or execution agents.
> Decisions are captured in `04-CONTEXT.md` — this log preserves the alternatives considered.

**Date:** 2026-04-21
**Phase:** 4-buying-and-accounts-readiness
**Areas discussed:** Procurement chain (BUY-01), Accounts proof (ACC-01), GST/compliance (ACC-02), Artifacts vs system data

**Selection:** User chose to discuss **all** gray areas (1–4), then accepted **defaults** (recommended option for every question).

---

## Procurement chain (BUY-01)

| Option | Description | Selected |
|--------|-------------|----------|
| A (Recommended) | MR → PO; RFQ off live path | ✓ |
| B | MR → RFQ → PO | |
| C | PO only | |

| Option | Description | Selected |
|--------|-------------|----------|
| A (Recommended) | Hybrid: backups + optional live | ✓ |
| B | Pre-seeded only | |
| C | Live-first | |

| Option | Description | Selected |
|--------|-------------|----------|
| A (Recommended) | Same `SM-LL-YYYYMMDD-01` family | ✓ |
| B | Separate buying prefix | |
| C | Links only | |

**User's choice:** Defaults (all A).

---

## Accounts proof (ACC-01)

| Option | Description | Selected |
|--------|-------------|----------|
| A (Recommended) | Sales Invoice → Payment Entry | ✓ |
| B | Bank/cash first | |
| C | Claude discretion | |

| Option | Description | Selected |
|--------|-------------|----------|
| A (Recommended) | AR or Party Ledger | ✓ |
| B | General Ledger | |
| C | Invoice + payment only | |

| Option | Description | Selected |
|--------|-------------|----------|
| A (Recommended) | Backup Payment Entry | ✓ |
| B | Verbal only | |
| C | Re-run site (deferred) | |

**User's choice:** Defaults (all A).

---

## GST / compliance (ACC-02)

| Option | Description | Selected |
|--------|-------------|----------|
| A (Recommended) | Invoice tax + GSTIN; no GSTR live | ✓ |
| B | Include one summary report | |
| C | Minimal line | |

| Option | Description | Selected |
|--------|-------------|----------|
| A (Recommended) | Data-ready for returns; no filing demo | ✓ |
| B | Promise filing process | |
| C | Claude discretion | |

**User's choice:** Defaults (all A).

---

## Artifacts vs system data

| Option | Description | Selected |
|--------|-------------|----------|
| A (Recommended) | Update Demo Ready Setup + Runbook | ✓ |
| B | New standalone doc | |
| C | System only | |

| Option | Description | Selected |
|--------|-------------|----------|
| A (Recommended) | Seed supplier + MR + PO + payment alignment | ✓ |
| B | Docs only | |
| C | Full GRN scope | |

**User's choice:** Defaults (all A).

---

## Claude's Discretion

- Exact backup naming and which receivables report to open first—within locked decisions in `04-CONTEXT.md`.

## Deferred Ideas

- None recorded.
