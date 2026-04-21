# Phase 6: add-user-management-and-role-based-permissions - Discussion Log

> **Audit trail only.** Do not use as input to planning, research, or execution agents.
> Decisions are captured in `06-CONTEXT.md` — this log preserves the rationale when the user delegated defaults.

**Date:** 2026-04-22
**Phase:** 6 — add-user-management-and-role-based-permissions
**Areas covered:** Plans checkpoint, demo users &amp; logins, role model &amp; strictness, owner governance narrative, documentation packaging

---

## Plans checkpoint (pre-discussion)

| Option | Description | Selected |
|--------|-------------|----------|
| Continue and replan after | Capture context; existing `01-PLAN.md` should be refreshed via `/gsd-plan-phase 6` | ✓ |
| View existing plans | Summarize plans before deciding | |
| Cancel | Stop discuss-phase | |

**User's choice:** Delegated to agent — **Continue and replan after** (recommended for aligning plan with locked decisions).

**Notes:** One plan (`01-PLAN.md`) existed without prior `CONTEXT.md`; proceeding to lock decisions for replanning.

---

## Demo users and login strategy

| Option | Description | Selected |
|--------|-------------|----------|
| Deterministic naming + shared functional password | Traceable emails, one password for functional personas, separate admin | ✓ |
| Unique passwords per user | More realistic, more presenter friction | |
| Minimal users / merged personas | Fewer logins, weaker USER-01 story | |

**User's choice:** Agent default — see **D-01–D-04** in `06-CONTEXT.md`.

---

## Role and permission model

| Option | Description | Selected |
|--------|-------------|----------|
| Standard ERPNext roles + targeted Permission Manager trims | Fastest fit, matches PROJECT “standard-first” | ✓ |
| Fully custom Sonal roles from scratch | Higher maintenance for a demo | |
| Maximum least-privilege | Risk of breaking live demo steps | |

**User's choice:** Agent default — see **D-05–D-07** in `06-CONTEXT.md`.

---

## Owner governance and activity (USER-03)

| Option | Description | Selected |
|--------|-------------|----------|
| Users → Roles/permissions → Activity/Versions on real doc | Short, tangible, owner-language | ✓ |
| Deep dive Access Log / compliance reporting | Overkill for v1 demo | |

**User's choice:** Agent default — see **D-08–D-09** in `06-CONTEXT.md`.

---

## Documentation packaging

| Option | Description | Selected |
|--------|-------------|----------|
| Extend `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md` | Consistent with Phase 5 | ✓ |
| New standalone permissions doc | Only if setup doc overflows later | |

**User's choice:** Agent default — see **D-10–D-11** in `06-CONTEXT.md`.

---

## Claude's Discretion

Listed in `06-CONTEXT.md` — role name variance, optional “Sonal Stores Demo” profile, warehouse User Permission tuning.

## Deferred Ideas

Enterprise MFA, API scoping, HR policy — noted in `06-CONTEXT.md` deferred section.
