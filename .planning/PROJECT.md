# Sonal Motors ERP Demo Project

## What This Is

This project prepares ERPNext as a Sonal Motors-branded, owner-ready demo environment for a motor manufacturing business. It demonstrates how inquiry, stock, production, buying, dispatch, invoicing, GST-ready accounting, and payment tracking can run in one integrated workflow. It is designed for Sonal Machine Tools business context (sewing machine motors, cloth-cutting motors, standard electric motors, fans, and accessories/parts).

## Core Value

Show Sonal Motors owner that end-to-end operations can be tracked and managed in one ERP system with clear visibility and control.

## Requirements

### Validated

- Branded Sonal Motors ERP interface: title, launcher label, logo, splash/favicon/email branding (`erpnext/hooks.py`, `erpnext/desktop_icon/erpnext.json`, public logo asset) and setup narrative (**Phase 1: Sonal Branding and Identity** — `BRND-01`, `BRND-02`, `BRND-03`)
- Fast live owner demo flow scripted end-to-end with continuity rules (**Phase 2: Fast Live Owner Flow** — `FLOW-01` through `FLOW-06`; human dry-run approved 2026-04-22)
- Sonal product-family-aligned item groups, flagship BOM, and stock-report proof narrative (**Phase 3: Manufacturing and Stock Readiness** — `MFG-01`, `MFG-02`, `MFG-03`)
- Buying + accounts + GST demo narrative and evidence artifacts (**Phase 4: Buying and Accounts Readiness** — `BUY-01`, `ACC-01`, `ACC-02`)
- Tier A management coverage and Tier B CRM + Quality demo points in canonical docs (**Phase 5: Management Coverage Pack** — `MGMT-01`, `MGMT-02`, `MGMT-03`)
- Demo user roster, role/permission matrix, smoke checklist, and owner governance walkthrough in canonical docs (**Phase 6: User Management and Permissions** — `USER-01`, `USER-02`, `USER-03`; human UAT approved 2026-04-22)

### Active

- None for v1.0 scope — all tracked v1 requirements are validated. Use `/gsd-new-milestone` to define v2 goals (see REQUIREMENTS v2 / Out of Scope).

### Out of Scope

- Payroll-first implementation in owner demo - not required for initial manufacturing value story
- Heavy custom development before pilot demo - keep standard ERPNext-first to reduce risk

## Context

- Business source context: `docs/Sonal_Motors_ERP_Pitch_Owner_Print.md`
- Website context: `http://www.sonal-motors.com/`
- Company profile used for demo framing:
  - Motor manufacturing focus
  - Product variety across motors/accessories
  - Manufacturing and export orientation
  - Ahmedabad, Gujarat base

## Constraints

- **Demo speed**: Owner demo should run in one session with minimal setup friction.
- **No removals**: Existing ERP capabilities must stay available; only scope and messaging are prioritized.
- **Clarity-first**: Non-technical business presentation must be possible without deep technical discussion.

## Key Decisions

| Decision | Rationale | Outcome |
|----------|-----------|---------|
| Use dual-track demo strategy (fast flow + broad management coverage) | Balances live storytelling with management confidence | Adopted for v1; see runbook + management pack in docs |
| Keep Tier C modules as deferred in planning docs | Avoids clutter in owner demo while preserving future roadmap | Confirmed in ROADMAP notes and REQUIREMENTS v2 |
| Prioritize standard ERPNext process fit over heavy customization | Faster readiness, lower implementation risk | Confirmed; demo is ERPNext-first with documentation-led configuration |

## Evolution

This document evolves at phase transitions and milestone boundaries.

After each phase transition:
1. Requirements invalidated -> Move to Out of Scope with reason
2. Requirements validated -> Move to Validated with phase reference
3. New requirements emerged -> Add to Active
4. Decisions to log -> Add to Key Decisions
5. "What This Is" still accurate -> Update if drifted

After each milestone:
1. Full review of all sections
2. Core Value check - still the right priority?
3. Audit Out of Scope - reasons still valid?
4. Update Context with current state

---
*Last updated: 2026-04-22 — v1.0 requirements consolidated under Validated; milestone pre-close audit `.planning/v1.0-MILESTONE-AUDIT.md`*
