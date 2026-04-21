# Phase 2: fast-live-owner-flow - Discussion Log

> **Audit trail only.** Do not use as input to planning, research, or execution agents.
> Decisions are captured in CONTEXT.md - this log preserves the alternatives considered.

**Date:** 2026-04-21
**Phase:** 02-fast-live-owner-flow
**Areas discussed:** Flow sequence and continuity, Manufacturing proof depth, Demo data strategy, Owner-facing storytelling

---

## Flow sequence and continuity

| Option | Description | Selected |
|--------|-------------|----------|
| Strict core chain only | Quotation -> Sales Order -> Work Order -> Delivery -> Invoice -> Payment | |
| Core chain + optional side branch mention | Mention Material Request/PO without running it live | |
| Include branch in live run | Execute Material Request/PO as part of main walkthrough | |
| You decide | Claude discretion for reliability | ✓ |

**User's choice:** You decide (Claude discretion).
**Notes:** Captured as strict core chain default in CONTEXT.md to maximize reliability.

| Option | Description | Selected |
|--------|-------------|----------|
| Pre-created backup | Continue chain with backup docs if a step fails | ✓ |
| Fix live | Troubleshoot live, then continue | |
| Skip step | Verbally explain skipped step | |
| You decide | Runtime discretion | |

**User's choice:** Pre-created backup documents.
**Notes:** Continuity is prioritized over live troubleshooting risk.

| Option | Description | Selected |
|--------|-------------|----------|
| 12-15 min | Balanced and compact | |
| 8-10 min | Very compressed run | |
| 20+ min | More depth and explanation | ✓ |
| You decide | Runtime discretion | |

**User's choice:** 20+ minutes.
**Notes:** Indicates preference for fuller explanation depth.

---

## Manufacturing proof depth

| Option | Description | Selected |
|--------|-------------|----------|
| Status only | Show Work Order creation/status only | |
| Partial execution | Show one key execution action | |
| Full compact execution | Real execution with visible stock impact | ✓ |
| You decide | Runtime discretion | |

**User's choice:** Full compact execution.
**Notes:** Must include a real manufacturing proof moment, not only status screens.

| Option | Description | Selected |
|--------|-------------|----------|
| Single hero scenario | One flagship motor/BOM flow | ✓ |
| Two scenarios | Show variation with two flows | |
| Multi-family scenario | Cover multiple product families | |
| You decide | Runtime discretion | |

**User's choice:** Single hero scenario.
**Notes:** Maintains clarity and lowers demo risk.

---

## Demo data strategy

| Option | Description | Selected |
|--------|-------------|----------|
| Hybrid seeded | Masters/backups pre-seeded, core chain live | ✓ |
| All live | Everything entered from scratch | |
| Mostly pre-created | Minimal live actions | |
| You decide | Runtime discretion | |

**User's choice:** Hybrid seeded approach.
**Notes:** Balances authenticity and reliability.

| Option | Description | Selected |
|--------|-------------|----------|
| Strict demo prefix | Consistent naming convention across docs | ✓ |
| Normal naming | Use default ERP naming only | |
| Mixed | As convenient per step | |
| You decide | Runtime discretion | |

**User's choice:** Strict demo prefix traceability.
**Notes:** Supports owner-friendly chain comprehension.

---

## Owner-facing storytelling

| Option | Description | Selected |
|--------|-------------|----------|
| Document-chain-first | Show process docs with business callouts | ✓ |
| Dashboard-first | Start from dashboards, then drill down | |
| Mixed balanced | Blend both from the start | |
| You decide | Runtime discretion | |

**User's choice:** Document-chain-first.
**Notes:** Keeps operational narrative explicit and linear.

| Option | Description | Selected |
|--------|-------------|----------|
| Owner business language only | Non-technical narration | ✓ |
| Business + light technical | Limited technical detail | |
| Detailed technical | Deep implementation/process internals | |
| You decide | Runtime discretion | |

**User's choice:** Owner business language only.
**Notes:** Aligned with clarity-first project constraint.

---

## Claude's Discretion

- Sequence policy source answer was "You decide"; converted to strict core chain default for reliability and consistency with selected fallback strategy.

## Deferred Ideas

None.
