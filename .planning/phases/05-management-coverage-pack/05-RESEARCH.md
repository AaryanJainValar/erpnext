# Phase 05: management-coverage-pack - Research

**Researched:** 2026-04-21  
**Domain:** Documentation-led management walkthrough expansion for ERPNext demo  
**Confidence:** HIGH

## User Constraints (from CONTEXT.md)

### Locked Decisions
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

### Deferred Ideas (OUT OF SCOPE)
- Deeper CRM pipeline reporting and automation variants beyond the single linear scenario can be split into a later phase.
- Multiple quality flows (incoming + in-process + final inspection) beyond one primary IQC storyline can be added in future expansion.

## Phase Requirements

| ID | Description | Research Support |
|----|-------------|------------------|
| MGMT-01 | Tier A modules are mapped in demo documentation (Stock, Manufacturing, Buying, Selling, Accounts) | Section model, anchor strategy, and storyboard template define exact implementation shape |
| MGMT-02 | CRM module demo points are documented for lead/opportunity story | Linear deterministic scenario and naming guidance align to existing live-flow traceability |
| MGMT-03 | Quality module demo points are documented for inspection story | IQC scenario tied to BOM-relevant part and continuity-safe backup evidence pattern |

## Summary

Phase 05 is primarily a documentation architecture phase, not a runtime feature phase. The fastest and safest implementation path is extending `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md` with tightly structured management sections while preserving the existing live-flow chain and backup-handoff philosophy already established in Phase 2 and expanded in Phases 3/4. [VERIFIED: repo docs]

The technical risk is not code breakage; it is narrative drift (duplicate runbook behavior, inconsistent naming family, or disconnected CRM/Quality examples). Planning should enforce continuity controls: same `SM-LL-YYYYMMDD-01` traceability family, BOM-linked examples (`SPR-BEARING-6204`, `FM-IND-001`), and owner-language callouts that remain concise and skimmable during Q&A. [VERIFIED: docs/Sonal_Motors_ERP_Demo_Ready_Setup.md]

Primary recommendation: Implement Phase 05 as a single-source documentation enhancement in `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md` with anchorable Tier A/Tier B sections plus cross-links to runbook evidence artifacts. [VERIFIED: .planning/phases/05-management-coverage-pack/05-CONTEXT.md]

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Tier A management storyboard packaging | Browser / Client (docs consumption) | API / Backend (module references only) | Output is presenter-facing markdown content; backend behavior is referenced, not modified |
| CRM walkthrough narrative | API / Backend (ERP workflows) | Browser / Client (demo navigation) | Scenario explains existing ERP CRM flow, documented for presentation |
| Quality IQC walkthrough narrative | API / Backend (Quality Inspection workflow) | Database / Storage (evidence records) | Scenario depends on existing transaction/evidence data interpreted in docs |
| Continuity-safe backup references | Database / Storage (submitted backup docs) | Browser / Client (operator handoff script) | Backups are persisted records, surfaced through runbook language |

## Project Constraints (from .cursor/rules/)

- No `.cursor/rules/` directory found in repository during this research session. [VERIFIED: workspace glob]
- Planning constraints therefore come from `.planning/PROJECT.md`, phase `05-CONTEXT.md`, and existing phase documentation patterns. [VERIFIED: .planning/PROJECT.md]

## Standard Stack

### Core
| Library | Version | Purpose | Why Standard |
|---------|---------|---------|--------------|
| Markdown docs in-repo | N/A | Management coverage packaging | Existing project already uses markdown docs as operational demo source of truth |
| ERPNext standard modules (`stock`, `manufacturing`, `buying`, `selling`, `accounts`, `crm`, `quality_management`) | In-repo app | Source systems for scenario references | Keeps phase aligned to "standard ERPNext-first" decision and avoids custom build |

### Supporting
| Library | Version | Purpose | When to Use |
|---------|---------|---------|-------------|
| Existing runbook artifacts | N/A | Continuity and fallback behavior | When documenting backup handoffs and proof points |
| Existing verification notes | N/A | Evidence linking for confidence | When tying management narrative to auditable records |

### Alternatives Considered
| Instead of | Could Use | Tradeoff |
|------------|-----------|----------|
| Extend one primary setup doc | Create separate `Management_Coverage.md` | Better isolation, but violates locked preference D-02 for v1 unless maintenance pain emerges |

**Installation:**  
No new package installation is required for this phase. [VERIFIED: phase scope]

## Architecture Patterns

### System Architecture Diagram

```text
Owner Q&A Prompt
   ->
Demo Presenter opens Setup Doc anchors
   ->
Tier A storyboard blocks (Stock/Manufacturing/Buying/Selling/Accounts)
   ->(module question branch)
ERPNext screen/report references + owner talk tracks
   ->
Tier B branch
   -> CRM Lead->Opportunity story
   -> Quality IQC story
   ->
If live evidence missing -> Backup reference pattern
   ->
Management confidence close (linked, auditable chain)
```

### Recommended Project Structure
```text
docs/
├── Sonal_Motors_ERP_Demo_Ready_Setup.md          # primary extended management coverage source
├── Sonal_Motors_Live_Flow_Runbook.md             # fallback and sequence continuity cross-reference
└── Sonal_Motors_ERP_Pitch_Owner_Print.md         # owner-language framing source

.planning/phases/05-management-coverage-pack/
└── verification-notes/                           # optional evidence links referenced in docs
```

### Pattern 1: Anchor-first management navigation
**What:** Add stable markdown anchors for each Tier A module and Tier B scenario for presenter jump navigation. [VERIFIED: D-01]  
**When to use:** When live Q&A needs rapid jumps without breaking narrative flow.  
**Example:**
```markdown
## Management Coverage Pack
### Tier A
#### Stock (anchor)
- Entry: `Stock > Stock Ledger`
- Screen: voucher-level movement for `FM-IND-001`
- Talk track: "Movement before summary gives management audit confidence."
```

### Pattern 2: Scenario compactness guardrail
**What:** Keep each module section to entry point + one concrete screen + 3-5 talk tracks. [VERIFIED: D-03]  
**When to use:** For all Tier A module blocks to avoid runbook duplication.  
**Example:**
```markdown
#### Accounts
- Entry: `Accounts > Accounts Receivable`
- Screen: customer outstanding snapshot
- Talk tracks:
  - Billing vs collection visibility
  - GST-ready posting continuity
  - Payment linkage confidence
```

### Anti-Patterns to Avoid
- **Runbook duplication:** Rewriting step-by-step FLOW-01..06 content inside Phase 05 docs reduces clarity; link to runbook instead. [VERIFIED: D-04]
- **Scenario drift from seeded data:** Introducing new random item/customer names breaks continuity and confidence during demos. [VERIFIED: existing naming patterns]
- **Over-expanding Tier B scope:** Adding multiple CRM or Quality variants violates deferred boundaries and increases prep risk. [VERIFIED: Deferred Ideas]

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Management navigation | Custom app UI for demo index | Markdown anchors in setup doc | Lowest-risk, fastest to maintain |
| CRM storytelling | Custom CRM scripts | Standard Lead->Opportunity narrative in ERPNext docs | Requirement is documentation coverage, not custom behavior |
| Quality evidence resilience | New backup subsystem | Existing backup-document naming + reference pattern | Already proven continuity model in prior phases |

**Key insight:** Custom tooling would add avoidable execution risk to a docs-first phase where existing ERP + docs conventions already satisfy the requirements. [VERIFIED: phase scope and prior phases]

## Common Pitfalls

### Pitfall 1: Treating management pack as second demo runbook
**What goes wrong:** Document becomes too procedural and long for Q&A.  
**Why it happens:** Reusing live-flow script style everywhere.  
**How to avoid:** Enforce concise storyboard template per module.  
**Warning signs:** More than one screen path or excessive step-by-step bullets per module block.

### Pitfall 2: CRM/Quality disconnected from flagship narrative
**What goes wrong:** Management perceives Tier B as unrelated extras.  
**Why it happens:** Scenario data not linked to known customer/item/BOM storyline.  
**How to avoid:** Tie CRM opportunity to existing quotation/customer context and Quality IQC to `SPR-BEARING-6204`.  
**Warning signs:** Scenario names or references do not reuse established prefixes/entities.

### Pitfall 3: No continuity-safe backup cue for Quality
**What goes wrong:** Demo prep stalls if live quality evidence is unavailable.  
**Why it happens:** Backup pattern defined for flow docs but omitted in management section.  
**How to avoid:** Add one explicit backup reference cue for IQC evidence lookup.  
**Warning signs:** Presenter cannot answer "what if quality record isn’t visible now?"

## Code Examples

Verified reusable markdown patterns from repo docs:

### Deterministic backup naming pattern
```text
QT-BKP-SM-LL-YYYYMMDD-01
SO-BKP-SM-LL-YYYYMMDD-01
WO-BKP-SM-LL-YYYYMMDD-01
...
```
Source: `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md` [VERIFIED: repo docs]

### Owner-language callout format
```markdown
- **Owner-language callout:** "This confirms goods are dispatched with quantity accountability..."
```
Source: `docs/Sonal_Motors_Live_Flow_Runbook.md` [VERIFIED: repo docs]

## State of the Art

| Old Approach | Current Approach | When Changed | Impact |
|--------------|------------------|--------------|--------|
| Separate technical and business documents | Single source setup doc + runbook cross-linking | 2026 phase sequence in project docs | Faster maintenance and consistent demo narrative |

**Deprecated/outdated:**
- Building new custom module/UI for management coverage in this phase is outdated for scope; docs-first extension is the current project standard. [VERIFIED: phase decisions + project constraints]

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | Existing demo site has accessible CRM and Quality doctypes for screenshot/reference verification during execution | Pitfalls / Verification | Medium: planner may need fallback if module visibility differs by role/site config |

## Open Questions (RESOLVED)

1. **Where should phase-specific evidence logs live for MGMT-02/MGMT-03?**
   - **Resolution:** Keep evidence references in `.planning/phases/05-management-coverage-pack/verification-notes/` only when a new MGMT-specific proof artifact is required during execution. Otherwise, reuse links to already existing verification logs from Phases 3 and 4.
   - **Decision impact:** Prevents redundant artifact sprawl while preserving a deterministic location for any new Phase 5 evidence.

2. **Should Tier A blocks use table or bullets?**
   - **Resolution:** Default to compact bullet sections for each Tier A module (entry point + screen + 3-5 talk tracks). Use short tables only for dense sections where scanning fails in review.
   - **Decision impact:** Aligns with `05-CONTEXT.md` discretion while optimizing live presenter speed.

## Environment Availability

Step 2.6: SKIPPED (no external runtime/service dependency identified; phase is documentation and existing-record referencing only). [VERIFIED: phase scope]

## Validation Architecture

### Test Framework
| Property | Value |
|----------|-------|
| Framework | Python test suite in repo (`test_*.py`, Frappe/ERPNext style) |
| Config file | `pyproject.toml` (ruff/testing-related config present) |
| Quick run command | `python -m pytest erpnext/crm erpnext/quality_management -q` |
| Full suite command | `python -m pytest -q` |

### Phase Requirements -> Test Map
| Req ID | Behavior | Test Type | Automated Command | File Exists? |
|--------|----------|-----------|-------------------|-------------|
| MGMT-01 | Tier A walkthrough documentation coverage present | docs lint/review | `python -m pytest -q -k "docs"` (optional) | ❌ Wave 0 |
| MGMT-02 | CRM scenario documented with deterministic flow | manual doc verification | N/A (content check) | ✅ (manual) |
| MGMT-03 | Quality IQC scenario documented with backup cue | manual doc verification | N/A (content check) | ✅ (manual) |

### Sampling Rate
- **Per task commit:** manual check of updated doc sections + anchor navigation
- **Per wave merge:** manual dry-run walkthrough against setup doc and runbook
- **Phase gate:** management rehearsal confirms all MGMT-01..03 prompts answerable within doc

### Wave 0 Gaps
- [ ] Optional markdown lint command/automation is not standardized in this repo for docs-only checks.
- [ ] Add a concise acceptance checklist in phase verification notes for MGMT-01..03 closure.

## Security Domain

### Applicable ASVS Categories

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V2 Authentication | no | Existing ERP auth (out of this phase scope) |
| V3 Session Management | no | Existing ERP session controls |
| V4 Access Control | yes | Presenter role should retain visibility to referenced modules/screens |
| V5 Input Validation | no | No new input processing is introduced |
| V6 Cryptography | no | No cryptographic change in this phase |

### Known Threat Patterns for this stack

| Pattern | STRIDE | Standard Mitigation |
|---------|--------|---------------------|
| Demo data leakage in screenshots/docs | Information Disclosure | Use sanitized demo entities only; avoid production identifiers |
| Inconsistent fallback references | Tampering (process integrity) | Enforce naming family and submitted backup IDs in docs |

## Sources

### Primary (HIGH confidence)
- `.planning/phases/05-management-coverage-pack/05-CONTEXT.md` - locked decisions and scope
- `.planning/REQUIREMENTS.md` - MGMT requirement definitions
- `.planning/ROADMAP.md` - phase goal and success criteria
- `.planning/PROJECT.md` - global demo constraints
- `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md` - current canonical demo setup patterns
- `docs/Sonal_Motors_Live_Flow_Runbook.md` - backup continuity and owner callout patterns
- `.planning/phases/02-fast-live-owner-flow/02-CONTEXT.md` - live chain continuity constraints
- `.planning/phases/03-manufacturing-and-stock-readiness/03-CONTEXT.md` - BOM/stock narrative continuity
- `.planning/phases/04-buying-and-accounts-readiness/04-CONTEXT.md` - buying/accounts evidence style
- `.planning/codebase/STRUCTURE.md` - module location and test structure context

### Secondary (MEDIUM confidence)
- `pyproject.toml` - test/linting environment signals for validation architecture

### Tertiary (LOW confidence)
- None

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH - no new external tech; decisions are repo-locked
- Architecture: HIGH - phase is documentation architecture with explicit constraints
- Pitfalls: MEDIUM - derived from prior phase patterns and docs process risk

**Research date:** 2026-04-21  
**Valid until:** 2026-05-21
