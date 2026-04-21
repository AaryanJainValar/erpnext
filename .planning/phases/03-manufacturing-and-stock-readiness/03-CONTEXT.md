# Phase 3: manufacturing-and-stock-readiness - Context

**Gathered:** 2026-04-21
**Status:** Ready for planning

<domain>
## Phase Boundary

Prepare manufacturing and stock demo readiness for Sonal Motors by finalizing product-family-aligned item structure, a presentation-ready flagship BOM, and clear stock impact proof in standard ERP reports.

</domain>

<decisions>
## Implementation Decisions

### Product family structure
- **D-01:** Use a three-tier item-group structure for demo clarity: Finished Motors, Accessories, and Spare Parts.
- **D-02:** Under Finished Motors, use business-facing motor subgroups by usage class to keep owner storytelling simple.

### Flagship BOM depth
- **D-03:** Use a balanced flagship BOM depth: one finished motor with 4-8 key child components.
- **D-04:** Keep BOM component list focused on parts the owner can easily understand in a live narrative.

### Stock impact storyline
- **D-05:** Use Stock Ledger as the primary stock-impact proof after manufacturing execution.
- **D-06:** Pair Stock Ledger with one summary stock report to provide quick audit confidence without overloading the demo.

### Demo data strategy
- **D-07:** Pre-seed core master data and opening stock before the demo session.
- **D-08:** Avoid mostly-live setup for phase 3 so the walkthrough remains reliable and time-efficient.

### Claude's Discretion
- Exact subgroup naming conventions and item-code prefixes can be finalized during planning as long as they stay aligned with Sonal product families.
- The specific summary report paired with Stock Ledger can be finalized during planning based on fastest owner comprehension.

</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### Project and requirement anchors
- `.planning/ROADMAP.md` — Phase 3 goal, requirement mapping (`MFG-01`, `MFG-02`, `MFG-03`), and success criteria.
- `.planning/REQUIREMENTS.md` — Manufacturing and stock requirement definitions and traceability targets.
- `.planning/PROJECT.md` — Demo constraints (clarity-first, speed, standard ERPNext-first).
- `.planning/STATE.md` — Current project progression and continuity context.

### Prior locked context
- `.planning/phases/01-sonal-branding-and-identity/01-CONTEXT.md` — Demo-safe policy and owner-facing language expectations.
- `.planning/phases/02-fast-live-owner-flow/02-CONTEXT.md` — Live-flow continuity approach and manufacturing proof expectations.

### Business demo references
- `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md` — Sonal demo setup framing and owner-facing flow references.
- `docs/Sonal_Motors_ERP_Pitch_Owner_Print.md` — Product-family and business narrative baseline for owner discussions.

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- `erpnext/manufacturing/`: Existing manufacturing doctypes and work-order flows can be reused directly for the flagship BOM narrative.
- `erpnext/stock/`: Existing stock ledger and stock reporting modules are suitable for stock-impact demonstration without custom development.

### Established Patterns
- Demo preparation should stay standard-ERPNext-first rather than adding heavy custom code.
- Transaction and stock traceability are best demonstrated via standard linked doctypes and reports.

### Integration Points
- Phase 3 work should connect through manufacturing item/BOM master data and stock reports, not through invasive core logic changes.
- Naming and data setup should remain consistent with Phase 2 traceability patterns.

</code_context>

<specifics>
## Specific Ideas

- The owner should see a clean product-family structure that matches Sonal's business language.
- The flagship BOM should be realistic enough to build confidence, but compact enough for quick explanation.
- Stock proof should be obvious and repeatable in a live demo setting.

</specifics>

<deferred>
## Deferred Ideas

None — discussion stayed within phase scope.

</deferred>

---

*Phase: 03-manufacturing-and-stock-readiness*
*Context gathered: 2026-04-21*
