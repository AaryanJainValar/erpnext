# Phase 5: management-coverage-pack - Context

**Gathered:** 2026-04-21
**Status:** Ready for planning

<domain>
## Phase Boundary

Document a management-ready coverage pack that extends the owner demo narrative beyond the fast live flow: Tier A module walkthrough anchors (Stock, Manufacturing, Buying, Selling, Accounts), plus one CRM scenario and one Quality scenario for broader Q&A confidence. Scope is documentation, narrative sequencing, and minimal supporting seed/evidence guidance only.

</domain>

<decisions>
## Implementation Decisions

### Documentation layout and packaging (MGMT-01)
- **D-01:** Use `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md` as the primary source of truth and add dedicated Tier A and Tier B management-coverage sections with anchors for quick presenter navigation.
- **D-02:** Avoid splitting into a separate management doc in v1 unless size or maintenance overhead becomes problematic after this phase.

### Tier A module storyboard depth (MGMT-01)
- **D-03:** For each Tier A module (Stock, Manufacturing, Buying, Selling, Accounts), capture a medium-depth storyboard: module entry point, one concrete screen/report, and 3-5 owner-language talk tracks.
- **D-04:** Keep this as management confidence content, not a second end-to-end runbook.

### CRM management scenario (MGMT-02)
- **D-05:** Document one linear CRM scenario: Lead -> Opportunity -> optional linkage to existing quotation/customer context from the live flow.
- **D-06:** Keep CRM seeding minimal and deterministic, with clear naming that aligns with existing demo traceability patterns.

### Quality management scenario (MGMT-03)
- **D-07:** Document one practical inspection scenario centered on incoming quality check (IQC) for a BOM-relevant purchased component (example: `SPR-BEARING-6204`) to connect Quality with existing buying/manufacturing narrative.
- **D-08:** Include a single continuity-safe backup reference pattern for quality evidence if live setup fails during demo preparation.

### Claude's Discretion
- Exact section headings, anchor names, and final wording style inside the docs, while preserving decisions D-01 through D-08.
- Whether to place module-by-module callouts as short tables or compact bullet lists based on readability in the final doc edits.

</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### Roadmap and requirement anchors
- `.planning/ROADMAP.md` — Phase 5 goal, requirement mapping (`MGMT-01`, `MGMT-02`, `MGMT-03`), and success criteria.
- `.planning/REQUIREMENTS.md` — Exact management coverage requirement definitions and traceability.
- `.planning/PROJECT.md` — Demo constraints (clarity-first, owner-friendly language, standard ERPNext-first approach).
- `.planning/STATE.md` — Current phase progression and next-step expectations.

### Prior phase context to preserve continuity
- `.planning/phases/02-fast-live-owner-flow/02-CONTEXT.md` — Established live-flow narrative and backup continuity pattern.
- `.planning/phases/03-manufacturing-and-stock-readiness/03-CONTEXT.md` — Flagship BOM and stock proof storyline that management narrative must align to.
- `.planning/phases/04-buying-and-accounts-readiness/04-CONTEXT.md` — Buying/accounts/GST owner-language framing and evidence style to carry forward.

### Demo documentation to extend
- `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md` — Primary doc to extend for Tier A/Tier B management walkthrough content.
- `docs/Sonal_Motors_Live_Flow_Runbook.md` — Flow sequence and continuity-safe backup philosophy for cross-reference.
- `docs/Sonal_Motors_ERP_Pitch_Owner_Print.md` — Business-facing narrative tone and positioning context.

### Codebase navigation context
- `.planning/codebase/STRUCTURE.md` — Directory-level structure and ERP module locations (Stock, Manufacturing, Buying, Selling, Accounts, Quality) to guide where references map into ERPNext.

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md`: Already contains tiering language and buying/accounts additions; best base for management coverage expansion.
- `erpnext/stock/`, `erpnext/manufacturing/`, `erpnext/buying/`, `erpnext/selling/`, `erpnext/accounts/`, `erpnext/crm/`, `erpnext/quality_management/`: Domain module homes that storyboard references should align with.

### Established Patterns
- Prior phases favored standard ERPNext workflows and owner-language narration over custom technical detail.
- Existing docs use deterministic backup naming and clear sequencing to keep demos resilient under pressure.

### Integration Points
- Tier A storyboard entries should connect back to the live flow chain where relevant, so management Q&A feels like extension instead of separate narrative.
- CRM and Quality snapshots should cross-link to the established customer/BOM/procurement storyline for coherence.

</code_context>

<specifics>
## Specific Ideas

- Use management-ready language focused on confidence, control, and visibility rather than implementation detail.
- Keep each module section skimmable for live presentation use, with concise owner callouts.

</specifics>

<deferred>
## Deferred Ideas

- Deeper CRM pipeline reporting and automation variants beyond the single linear scenario can be split into a later phase.
- Multiple quality flows (incoming + in-process + final inspection) beyond one primary IQC storyline can be added in future expansion.

</deferred>

---

*Phase: 05-management-coverage-pack*
*Context gathered: 2026-04-21*
