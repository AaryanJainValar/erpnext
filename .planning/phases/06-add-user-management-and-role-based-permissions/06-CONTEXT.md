# Phase 6: add-user-management-and-role-based-permissions - Context

**Gathered:** 2026-04-22
**Status:** Ready for planning

<domain>
## Phase Boundary

Prepare **demo-ready user accounts and role-based access** so the owner sees governance and responsibility boundaries in ERPNext: distinct personas for Sales, Stores, Manufacturing, and Accounts; an Owner/Admin oversight path; **restricted** access so each persona stays in their lane for the demo; and a short **owner-facing** way to review who has which access and how activity shows up on records (**USER-01**, **USER-02**, **USER-03**). Scope is **site configuration, seeded users/roles, verification, and documentation** — not custom auth systems, MFA rollout, or HR policy outside standard ERPNext.

</domain>

<decisions>
## Implementation Decisions

### Demo users and login strategy (USER-01)
- **D-01:** Create **five** demo users matching roadmap personas: **Sales**, **Stores**, **Manufacturing**, **Accounts**, and **Owner/Admin** (administrator or system-manager-level oversight as appropriate on the site).
- **D-02:** Use **deterministic, human-readable** user identifiers: full name + email pattern `sonal.demo.<role>@example.com` (e.g. `sonal.demo.sales@example.com`) so the setup doc and presenter script stay easy to follow. Adjust domain segment only if the live site uses a real company mail domain — keep the `sonal.demo.*` prefix for traceability.
- **D-03:** **Password policy for demo:** use one **shared strong demo password** for all four functional personas (Sales/Stores/Mfg/Accounts), documented only in the **internal/demo-prep** part of the setup doc; use a **separate** Administrator/Owner credential for governance demo and **do not** share the admin password in the same public excerpt as the functional users. Rotate if the doc is published broadly.
- **D-04:** Prefer **Enable User** with **no email verification** friction on the demo site so logins work immediately during the session.

### Role and permission model (USER-02)
- **D-05:** **Standard ERPNext-first:** base access on **built-in Roles** and, where it simplifies maintenance, **Role Profiles** — e.g. map Sales → *Sales User* (and related selling roles as needed), Stores → *Stock User* / stock transactions, Manufacturing → *Manufacturing User*, Accounts → *Accounts User* — then **trim** with Permission Manager only where the demo must prove a boundary (e.g. functional users cannot open Company, cannot manage users, cannot touch unrelated modules).
- **D-06:** **Presentation-safe strictness:** enforce clear **denials** for obviously wrong areas (settings, user management, unrelated modules) rather than exhaustive least-privilege that could block a live demo step. The existing `01-PLAN.md` smoke checks (Sales vs accounts settings, Stores vs financial setup, etc.) are the **minimum bar**.
- **D-07:** If a single stock role is too broad for the “Stores” story, use **User Permissions** on **Warehouse** (or allowed warehouses) for the Stores persona — only as needed after quick test; otherwise keep defaults to reduce fragility.

### Owner governance and activity narrative (USER-03)
- **D-08:** Build a **three-step owner walkthrough** (owner-language, under five minutes): (1) **User list** — who exists and active roles; (2) **Role / permissions** — show that a functional role does not carry System Manager/Company master access; (3) **Activity on a real document** — open a submitted doc from an earlier demo chain (e.g. Sales Order or Stock Entry) and show **Activity** / **Versions** (and **Comments** if used) so “who did what” is tangible.
- **D-09:** Optionally mention **Access Log** / session visibility **if** enabled on the site; do not make compliance-grade logging a v1 requirement — enough that the owner **feels** auditability exists.

### Documentation and artifacts
- **D-10:** Add a **User management and permissions** section to **`docs/Sonal_Motors_ERP_Demo_Ready_Setup.md`** (same primary-doc pattern as Phase 5): user table (name, email, role), **permission matrix** (persona × key modules/doctypes), presenter script bullets, and **what to click** for USER-03. Keep a one-page **role-wise smoke checklist** in that section or an adjacent subsection.
- **D-11:** Do **not** introduce a separate standalone permissions doc in v1 unless the setup doc becomes unwieldy — consistent with extending the canonical demo setup file first.

### Claude's Discretion
- Exact ERPNext **role names** if the installed version’s defaults differ slightly (always verify against the site’s Role list).
- Whether Stores uses **only** Stock User vs a **custom Role Profile** named “Sonal Stores Demo” wrapping Stock + minimal Buying reads — choose the smallest change that passes smoke tests.
- Fine-tuning **User Permission** rows (warehouse/item) if the first pass is too open or too tight.

</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### Roadmap and requirements
- `.planning/ROADMAP.md` — Phase 6 goal, success criteria, `USER-01`–`USER-03`.
- `.planning/REQUIREMENTS.md` — User management requirement definitions and traceability.
- `.planning/PROJECT.md` — Demo constraints (clarity-first, standard ERPNext-first, minimal friction).
- `.planning/STATE.md` — Current milestone focus and progression.

### Prior phase continuity
- `.planning/phases/05-management-coverage-pack/05-CONTEXT.md` — Primary demo doc pattern (`Sonal_Motors_ERP_Demo_Ready_Setup.md`) and Tier A/B narrative alignment.
- `.planning/phases/04-buying-and-accounts-readiness/04-CONTEXT.md` — Evidence and backup-document philosophy to reference when picking “activity” sample docs.
- `.planning/phases/02-fast-live-owner-flow/02-CONTEXT.md` — Live flow and document references for choosing a submitted transaction for activity demo.

### Demo documentation to extend
- `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md` — **Target file** for user/role matrix and owner walkthrough notes.
- `docs/Sonal_Motors_Live_Flow_Runbook.md` — Cross-reference for which submitted docs exist for activity/version demo.

### Codebase navigation
- `.planning/codebase/STRUCTURE.md` — Module locations (selling, stock, manufacturing, accounts) for aligning permission matrix language with ERP navigation.

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable assets
- ERPNext/Frappe **User**, **Role**, **Role Profile**, **Module Profile**, **Permission Manager**, **User Permission** — configured on the live site; this repo documents and scripts bench-level prep where applicable.

### Established patterns
- Prior phases prioritized **standard workflows**, **owner-language** docs, and **single canonical setup doc** updates over new files.

### Integration points
- Demo users must **coexist** with existing company, items, BOM, and seeded docs from Phases 2–5; smoke tests should use **real** navigation paths already in the demo script.

</code_context>

<specifics>
## Specific Ideas

User asked to **“do best according to you”** for discuss-phase — decisions above use **recommended defaults**: standard roles, shared functional demo password with separate admin credential, primary-doc extension, and a three-step governance walkthrough.

</specifics>

<deferred>
## Deferred Ideas

- MFA, password policies for production, API keys, field-level security deep dive — **out of scope** for v1 owner demo (covered under extended enterprise hardening, not this phase).

</deferred>

---

*Phase: 06-add-user-management-and-role-based-permissions*
*Context gathered: 2026-04-22*
