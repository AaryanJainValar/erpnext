# Phase 4: buying-and-accounts-readiness - Context

**Gathered:** 2026-04-21
**Status:** Ready for planning

<domain>
## Phase Boundary

Connect **procurement** and **financial control** confidence in the Sonal Motors owner demo: a clear material-request-to-buying narrative (BUY-01), a visible **invoice-to-payment** posting trail (ACC-01), and an **owner-language GST/compliance** story without turning the session into a filing workshop (ACC-02). Scope stays standard ERPNext-first—configuration, seeds, and demo documentation—not heavy custom development.
</domain>

<decisions>
## Implementation Decisions

### Procurement chain (BUY-01)
- **D-01:** Demo script follows **Material Request → Purchase Order**. RFQ / Supplier Quotation are **out of the live path** for v1 timing; may be mentioned briefly if the audience asks.
- **D-02:** **Hybrid** preparation: **pre-seeded submitted backup** MR/PO plus optional live creation/review, consistent with Phase 2’s backup-handoff pattern.
- **D-03:** Extend the same **reference family** `SM-LL-YYYYMMDD-01` (as in the live flow runbook) to buying documents via title/reference/custom reference fields as appropriate so procurement links are obvious in a walkthrough.

### Accounts proof (ACC-01)
- **D-04:** Primary proof path: **Sales Invoice** (from the established sell chain) → **Payment Entry** showing linkage/reconciliation; narrate in owner language that payment is booked against the invoice.
- **D-05:** Add one **supporting** view: **Accounts Receivable** or **Party Ledger** for the demo customer for brief balance/context (not a deep accounting lesson).
- **D-06:** If live payment entry fails after the standard **one retry** rule (aligned with Phase 2), **hand off to a pre-seeded backup Payment Entry** and continue the narrative.

### GST / compliance (ACC-02)
- **D-07:** GST depth: show **tax breakup on the Sales Invoice** (CGST/SGST or IGST as applicable) and **company GSTIN** context in plain language. **No** live GSTR-1/3B or filing walkthrough in v1.
- **D-08:** Compliance one-liner: **GST-ready invoices and postings** are the system base; **returns/reports** are generated from this data in ERPNext—**no filing demo** in the initial owner session.

### Artifacts vs system data
- **D-09:** Update **`docs/Sonal_Motors_ERP_Demo_Ready_Setup.md`** and **`docs/Sonal_Motors_Live_Flow_Runbook.md`** with a concise **buying + accounts + GST** subsection: intent, backup document naming, owner callouts, and sequencing relative to the existing FLOW chain.
- **D-10:** **Seed minimum transactional evidence** in ERP: demo supplier, **submitted** MR and PO for a **BOM-relevant** purchase (component/spare aligned with Phase 3 flagship story); align **payment** proof with the Phase 2 invoice narrative. Prefer standard doctypes and links over custom code.

### Claude's Discretion
- Exact backup document IDs (parallel to `QT-BKP-SM-LL-*` style) and field-level naming on MR/PO/Payment Entry.
- Whether AR vs Party Ledger is the better single supporting screen for a given ERPNext version/site.
- Fine-tuning owner-language callouts while keeping decisions D-01–D-10 intact.

</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### Project and requirement anchors
- `.planning/ROADMAP.md` — Phase 4 goal, requirement mapping (`BUY-01`, `ACC-01`, `ACC-02`), success criteria.
- `.planning/REQUIREMENTS.md` — Buying and accounts requirement definitions and traceability.
- `.planning/PROJECT.md` — Demo constraints (clarity-first, speed, standard ERPNext-first, no removals).
- `.planning/STATE.md` — Current progression and next action.

### Prior locked context
- `.planning/phases/01-sonal-branding-and-identity/01-CONTEXT.md` — Branding and demo-safe policy.
- `.planning/phases/02-fast-live-owner-flow/02-CONTEXT.md` — Live chain, hybrid strategy, backup handoffs, traceability prefix.
- `.planning/phases/03-manufacturing-and-stock-readiness/03-CONTEXT.md` — Item/BOM/stock proof narrative aligned with flagship motor.

### Demo scripts and setup
- `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md` — Tier A module coverage including Buying and Accounts; hybrid pre-seed + live strategy.
- `docs/Sonal_Motors_Live_Flow_Runbook.md` — `SM-LL-YYYYMMDD-01` naming and FLOW-01..03 backup pattern (extend philosophy to buying/payment).

### Business narrative (optional tone)
- `docs/Sonal_Motors_ERP_Pitch_Owner_Print.md` — Owner-facing business framing.

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- `erpnext/buying/` — Material Request, Purchase Order, and related procurement flows for standard demo path.
- `erpnext/accounts/` — Sales Invoice, Payment Entry, receivables/party reporting, and India GST-related invoice behavior where configured.

### Established Patterns
- Phases 1–3 prioritized **standard ERPNext** surfaces and **document-linked traceability** over custom modules.
- Demo reliability uses **pre-seeded backups** when live steps risk failure.

### Integration Points
- Buying story should **reuse Phase 3 item/BOM context** (e.g., purchasing a BOM-line spare/component) so procurement feels connected to manufacturing.
- Accounts story should **close the loop** on the Phase 2 **sell → invoice → payment** chain already in scope.

</code_context>

<specifics>
## Specific Ideas

- User accepted **all recommended defaults** in discuss-phase (single reply: `defaults`).
- Owner should hear procurement and accounts as **confidence checkpoints**, not process training.

</specifics>

<deferred>
## Deferred Ideas

None — discussion stayed within phase scope.

</deferred>

---

*Phase: 04-buying-and-accounts-readiness*
*Context gathered: 2026-04-21*
