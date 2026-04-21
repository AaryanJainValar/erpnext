# Phase 2: fast-live-owner-flow - Context

**Gathered:** 2026-04-21
**Status:** Ready for planning

<domain>
## Phase Boundary

Demonstrate one complete, owner-friendly live business transaction chain from quotation to payment, including a compact manufacturing proof, in a way that business users can explain without technical deep dives.

</domain>

<decisions>
## Implementation Decisions

### Flow sequence and continuity
- **D-01:** Keep the primary live walkthrough on the strict core chain: Quotation -> Sales Order -> Work Order -> Delivery Note -> Sales Invoice -> Payment Entry.
- **D-02:** Use pre-created backup documents as fallback if any live step fails, so the sequence still completes.
- **D-03:** Target a 20+ minute walkthrough window to allow fuller explanation depth.

### Manufacturing proof depth
- **D-04:** Show compact but real manufacturing execution (not status-only), including visible stock impact.
- **D-05:** Use one flagship BOM/work-order scenario in the live run.

### Demo data and traceability
- **D-06:** Use a hybrid data strategy: pre-seed key master data and backups, but execute core transaction chain actions live.
- **D-07:** Apply a strict demo prefix/naming convention across chain documents for clear traceability during walkthrough.

### Owner-facing storytelling format
- **D-08:** Use document-chain-first storytelling with short business-value callouts at each stage.
- **D-09:** Narrate in owner business language only; avoid technical internal detail in the live script.

### Claude's Discretion
- Final fallback trigger criteria per step can be tuned during planning, as long as continuity remains guaranteed.
- Exact naming prefix format may be finalized during planning while preserving strict traceability intent.

</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### Project planning and phase intent
- `.planning/ROADMAP.md` — Phase 2 goal, requirement mapping, and success criteria.
- `.planning/REQUIREMENTS.md` — FLOW-01 to FLOW-06 requirement details and traceability.
- `.planning/PROJECT.md` — Demo constraints: speed, clarity-first owner presentation, standard ERPNext-first approach.
- `.planning/STATE.md` — Current phase progression context and next action baseline.

### Prior locked decisions
- `.planning/phases/01-sonal-branding-and-identity/01-CONTEXT.md` — Demo-safe policy and owner-facing communication approach carried into Phase 2.

### Demo narrative and flow references
- `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md` — Suggested flagship live chain and owner promise statement.
- `docs/Sonal_Motors_ERP_Pitch_Slides.md` — End-to-end owner narrative structure and module sequencing for presentation.

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- `erpnext/selling`, `erpnext/manufacturing`, `erpnext/stock`, `erpnext/accounts` doctypes: existing standard ERPNext transaction flow already supports the required chain.
- Existing branded assets and app identity from Phase 1 can be reused unchanged while preparing this flow.

### Established Patterns
- Prefer standard ERPNext process fit over heavy customization for faster demo readiness and lower risk.
- Frappe/ERPNext doctype workflow and document linking are the natural mechanism to show end-to-end traceability.

### Integration Points
- Phase 2 should primarily integrate through transaction document setup/data readiness and demo scripting, not deep core code changes.
- Any small touchpoints should align with app-level configuration conventions already used in `erpnext/hooks.py` and standard module doctypes.

</code_context>

<specifics>
## Specific Ideas

- Keep the walkthrough sequence highly visible and auditable as a business chain, not as a technical implementation walkthrough.
- Include a clear manufacturing proof moment (real execution + stock effect) to strengthen owner confidence.
- Maintain a single hero scenario for consistency, while backup documents protect continuity.

</specifics>

<deferred>
## Deferred Ideas

None - discussion stayed within phase scope.

</deferred>

---

*Phase: 02-fast-live-owner-flow*
*Context gathered: 2026-04-21*
