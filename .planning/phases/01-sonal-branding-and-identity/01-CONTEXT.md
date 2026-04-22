# Phase 1: sonal-branding-and-identity - Context

**Gathered:** 2026-04-21
**Status:** Ready for planning

<domain>
## Phase Boundary

Finalize Sonal Motors demo branding across ERP touchpoints so the owner sees a company-ready system, while preserving all existing ERP features and workflows.

</domain>

<decisions>
## Implementation Decisions

### Brand text identity
- **D-01:** Use **"Sonal Motors ERP"** as the primary product-facing label in app/launcher/demo docs.
- **D-02:** Keep reference to **"Sonal Machine Tools"** in narrative/business context documents where company profile is described.

### Logo placement scope
- **D-03:** Sonal logo must appear in app branding touchpoints used in demo: app logo, launcher/app icon, splash image, and website favicon path.
- **D-04:** Keep logo asset centralized at `erpnext/public/images/sonal-motors-logo.png` and reference it via `/assets/erpnext/images/sonal-motors-logo.png`.

### Demo-safe branding policy
- **D-05:** Treat this as a **demo-first branding layer**; do not remove ERP capabilities or aggressively rebrand unrelated internals.
- **D-06:** Keep deferred/optional modules documented instead of removed (Tier C stays deferred, not deleted).

### Owner-facing polish
- **D-07:** Demo must visibly communicate "ready to manage company in one ERP" using owner-language in docs and setup notes.
- **D-08:** Prioritize visible confidence points: clear branding, integrated workflow narrative, and governance/readiness notes.

### Claude's Discretion
- Fine-grained wording updates in demo-facing docs can be optimized for clarity as long as intent above remains unchanged.
- Any additional cosmetic touchpoint can be included if it is low-risk and does not alter functional scope.

</decisions>

<specifics>
## Specific Ideas

- User explicitly wants a non-technical owner demo that shows immediate readiness and end-to-end traceability.
- User explicitly requested that nothing be removed; unnecessary scope should be deferred/commented, not deleted.
- Branding should be visibly Sonal-first while preserving ERPNext core behavior.

</specifics>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### Business and scope source
- `docs/Sonal_Motors_ERP_Pitch_Owner_Print.md` — Owner-facing scope, module priorities (Tier A/B/C), and workflow narrative.
- `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md` — Demo readiness checklist and Sonal-specific setup framing.

### Project-level planning
- `.planning/PROJECT.md` — Core value, constraints, and demo strategy decisions.
- `.planning/REQUIREMENTS.md` — Phase-linked branding requirements (`BRND-01` to `BRND-03`).
- `.planning/ROADMAP.md` — Phase 1 goal and success criteria.

### Code touchpoints
- `erpnext/hooks.py` — App branding keys (title/logo/favicon/splash/email brand/footer).
- `erpnext/desktop_icon/erpnext.json` — Launcher label/logo metadata.
- `erpnext/public/images/sonal-motors-logo.png` — Canonical demo logo asset.

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- `erpnext/public/images/sonal-motors-logo.png`: centralized logo asset used across branding references.

### Established Patterns
- Branding in this repo is primarily configured via `erpnext/hooks.py` constants and website context mappings.
- Launcher/app tile identity follows `erpnext/desktop_icon/erpnext.json` metadata.

### Integration Points
- Any branding-related phase work should flow through hooks + desktop icon metadata + docs, without invasive core module edits.

</code_context>

<deferred>
## Deferred Ideas

- Full production tenant branding hardening beyond demo scope.
- Additional print format/UI theme customization not required for first owner demonstration.

</deferred>

---

*Phase: 01-sonal-branding-and-identity*
*Context gathered: 2026-04-21*
