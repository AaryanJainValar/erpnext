# Phase 06: add-user-management-and-role-based-permissions - Research

**Researched:** 2026-04-22
**Domain:** ERPNext/Frappe user governance (users, roles, role profiles, role permissions, user permissions, audit visibility)
**Confidence:** HIGH

## User Constraints (from CONTEXT.md)

### Locked Decisions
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

### Deferred Ideas (OUT OF SCOPE)
- MFA, password policies for production, API keys, field-level security deep dive — **out of scope** for v1 owner demo (covered under extended enterprise hardening, not this phase).

## Phase Requirements

| ID | Description | Research Support |
|----|-------------|------------------|
| USER-01 | Admin can create demo users for Sales, Stores, Manufacturing, and Accounts roles | Standard User + Role/Role Profile creation flow, deterministic user naming/password strategy, and enablement flow |
| USER-02 | Role-based permissions are configured so each demo user sees only relevant workflows | Role Permission Manager baseline + targeted User Permissions for Warehouse/Company constraints + denial-focused smoke checks |
| USER-03 | Owner/admin user can review user activity trail and access boundaries for audit confidence | Owner walkthrough using User list, role assignments, document Activity/Version timeline, and optional Access Log |

## Summary

Phase 06 should be planned as a pure configuration-and-verification phase on standard ERPNext/Frappe security primitives, not as custom authorization engineering. Frappe's permission model is role-first (`User` + `Role` + `Role Permission Manager`) with optional per-record scoping through `User Permissions`; this aligns directly with USER-01 and USER-02 and matches your locked "standard ERPNext-first" direction. [CITED: https://docs.frappe.io/framework/user/en/basics/users-and-permissions] [CITED: https://docs.frappe.io/erpnext/role-based-permissions] [CITED: https://docs.frappe.io/erpnext/user-permissions]

For owner-facing governance (USER-03), the strongest demo pattern is to pair static access evidence (User roles and role rules) with dynamic activity evidence (document timeline/version comparison, optionally Access Log). This keeps the narrative practical and short while still demonstrating accountability signals. [CITED: https://docs.frappe.io/framework/user/en/audit-trail] [CITED: https://docs.frappe.io/erpnext/access-log]

**Primary recommendation:** Implement Phase 06 as "seed five users -> assign standard role/profile bundles -> tighten only critical boundaries in Role Permission Manager/User Permissions -> run persona smoke logins -> document an owner 3-step governance walkthrough" with no custom permission code. [VERIFIED: local phase context + official docs]

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Create/manage demo user accounts | API / Backend | Database / Storage | User/Role/User Permission are server-side DocTypes persisted in DB and administered from Desk. [CITED: https://docs.frappe.io/framework/user/en/basics/users-and-permissions] |
| Enforce role-based doctype actions | API / Backend | Frontend Server (Desk UI) | Permission checks are defined server-side and then reflected in Desk UI behavior. [CITED: https://docs.frappe.io/erpnext/role-based-permissions] |
| Restrict Stores visibility to selected warehouses | API / Backend | Database / Storage | User Permissions apply record-level link constraints at data access time. [CITED: https://docs.frappe.io/erpnext/user-permissions] |
| Show owner governance proof (who can do what) | Frontend Server (Desk UI) | API / Backend | Walkthrough runs through Desk tools (Users, Role Permissions) backed by server data. [VERIFIED: official docs navigation paths] |
| Show activity/audit evidence on business docs | Frontend Server (Desk UI) | API / Backend | Audit Trail/Access Log are surfaced in UI but sourced from system logs/versions. [CITED: https://docs.frappe.io/framework/user/en/audit-trail] [CITED: https://docs.frappe.io/erpnext/access-log] |

## Project Constraints (from .cursor/rules/)

- No `.cursor/rules/` directory was found in this workspace at research time, so no additional project rule directives were available to constrain planning. [VERIFIED: filesystem scan]
- Project-skill discovery guidance requires checking `.cursor/skills/` and applying relevant skill conventions; for this phase, those conventions are already reflected in CONTEXT decisions (single canonical doc update, standard-stack-first). [VERIFIED: `.cursor/get-shit-done/references/project-skills-discovery.md` + `06-CONTEXT.md`]

## Standard Stack

### Core
| Library/Feature | Version | Purpose | Why Standard |
|-----------------|---------|---------|--------------|
| ERPNext Role Based Permissions | ERPNext docs current (last updated recently where shown) | Define doctype-level permissions by role and permission level | First-class built-in governance model for transactional access boundaries. [CITED: https://docs.frappe.io/erpnext/role-based-permissions] |
| Frappe Users and Permissions framework | Frappe docs current | Base auth/session/role/user-permission model | Native permission architecture; avoids custom security drift. [CITED: https://docs.frappe.io/framework/user/en/basics/users-and-permissions] |
| Role Profiles | ERPNext docs current | Assign multiple roles as a reusable template | Simplifies seeding repeatable demo personas. [CITED: https://docs.frappe.io/erpnext/role-and-role-profile] |
| User Permissions | ERPNext docs current (page indicates last updated 2 months ago) | Record-level restrictions (e.g., warehouse/company constraints) | Minimal, targeted narrowing without heavy custom role rewrites. [CITED: https://docs.frappe.io/erpnext/user-permissions] |

### Supporting
| Feature | Purpose | When to Use |
|--------|---------|-------------|
| Audit Trail | Compare amended versions and changed fields | Use when showing changed data across amended submittable records. [CITED: https://docs.frappe.io/framework/user/en/audit-trail] |
| Access Log (v13+) | Show exports/prints/private-file access evidence | Use as optional governance add-on in owner walkthrough if available/enabled. [CITED: https://docs.frappe.io/erpnext/access-log] |

### Alternatives Considered
| Instead of | Could Use | Tradeoff |
|------------|-----------|----------|
| Built-in role/profile + permission manager | Custom app-level permission hooks/scripts | Higher maintenance and demo fragility; unnecessary for USER-01..03 scope. [VERIFIED: phase constraints + ERPNext built-ins] |
| Broad Stock role only | Stock role + Warehouse User Permissions | More setup effort, but clearer stores boundary if broad access weakens demo narrative. [CITED: https://docs.frappe.io/erpnext/user-permissions] |

**Installation:** No additional package installation is required for this phase because capabilities are built into ERPNext/Frappe. [VERIFIED: official docs and phase scope]

## Architecture Patterns

### System Architecture Diagram

```text
Admin (Owner/System Manager)
  -> User DocType (create/enable demo users)
  -> Role / Role Profile assignment
  -> Role Permission Manager rules (doctype + actions + levels)
  -> Optional User Permission constraints (Warehouse/Company)
  -> Persona login smoke checks (Sales/Stores/Mfg/Accounts)
  -> Evidence capture in setup doc (matrix + pass/fail checks)
  -> Owner walkthrough:
       [User list] -> [Role boundaries] -> [Doc Activity/Version] -> [Optional Access Log]
```

### Recommended Project Structure
```text
.planning/phases/06-add-user-management-and-role-based-permissions/
├── 06-CONTEXT.md      # locked decisions and constraints
├── 01-PLAN.md         # execution plan (to be updated by planner)
└── 06-RESEARCH.md     # this research

docs/
└── Sonal_Motors_ERP_Demo_Ready_Setup.md   # canonical output artifact for user matrix + walkthrough
```

### Pattern 1: Role-First Persona Provisioning
**What:** Create users, assign standard roles or a role profile, then verify module visibility and doctype actions.
**When to use:** For USER-01 baseline provisioning across Sales/Stores/Mfg/Accounts.
**Example path:** `User -> Roles/Role Profile -> Role Permissions Manager` [CITED: https://docs.frappe.io/erpnext/role-and-role-profile] [CITED: https://docs.frappe.io/erpnext/role-based-permissions]

### Pattern 2: Targeted Data Boundary Tightening
**What:** Keep standard role permissions, then apply user-specific restrictions through User Permissions on linked masters (e.g., Warehouse).
**When to use:** When a persona (especially Stores) still sees too much after standard role assignment.
**Example path:** `User Permissions -> Allow: Warehouse -> For Value: <warehouse> -> Applicable For: Stock transactions` [CITED: https://docs.frappe.io/erpnext/user-permissions]

### Pattern 3: Governance Demo by Paired Evidence
**What:** Demonstrate both configured boundaries and real activity traces in a short sequence.
**When to use:** USER-03 owner confidence walkthrough.
**Example path:** `Users list -> Role rule snapshot -> Submitted document timeline/version -> Access Log (optional)` [CITED: https://docs.frappe.io/framework/user/en/audit-trail] [CITED: https://docs.frappe.io/erpnext/access-log]

### Anti-Patterns to Avoid
- **Custom permission scripting for v1 demo:** Adds risk and debugging time without requirement coverage gain. [VERIFIED: USER-01..03 scope]
- **Over-hardening all modules before smoke tests:** Can block demo path; enforce clear wrong-area denials first, then tighten iteratively. [VERIFIED: D-06]
- **Using Administrator account for every walkthrough step:** Weakens governance narrative; keep owner/admin account separate from persona logins. [VERIFIED: D-03, D-08]

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Persona authorization model | Custom ACL engine | ERPNext Roles + Role Permission Manager | Built-in handles doctype permissions and levels consistently. [CITED: https://docs.frappe.io/erpnext/role-based-permissions] |
| Batch persona assignment | One-off manual role combinations each time | Role Profiles where repeatability helps | Reduces setup mistakes across multiple demo users. [CITED: https://docs.frappe.io/erpnext/role-and-role-profile] |
| Per-record stores restrictions | Custom filters/scripts | User Permissions (Warehouse/Company/etc.) | Native link-field filtering and strict-mode support. [CITED: https://docs.frappe.io/erpnext/user-permissions] |
| Audit evidence mechanism | Custom tracking tables | Activity/Version/Audit Trail + Access Log | Existing framework already tracks key governance actions. [CITED: https://docs.frappe.io/framework/user/en/audit-trail] [CITED: https://docs.frappe.io/erpnext/access-log] |

**Key insight:** Phase 06 quality comes from careful configuration + deterministic smoke verification, not new code.

## Common Pitfalls

### Pitfall 1: Role Assignment Looks Correct but Access Still Fails
**What goes wrong:** User has expected role but cannot open or act on target doctype.
**Why it happens:** Missing/incorrect role permission row or permission level mismatch.
**How to avoid:** Verify each critical doctype in Role Permission Manager after role/profile assignment.
**Warning signs:** Permission errors despite visible role on User profile. [CITED: https://docs.frappe.io/erpnext/role-based-permissions]

### Pitfall 2: Stores Persona Still Sees Unwanted Data
**What goes wrong:** Stock user can access broader records than demo story intends.
**Why it happens:** Role-level permissions are broad by default.
**How to avoid:** Add targeted User Permissions (Warehouse/Company) only where needed.
**Warning signs:** Stores login can open unrelated warehouse records. [CITED: https://docs.frappe.io/erpnext/user-permissions]

### Pitfall 3: Audit Demo is Too Abstract
**What goes wrong:** Owner sees role tables but not convincing "who changed what" evidence.
**Why it happens:** Skipping real document timeline/version example.
**How to avoid:** Use one submitted doc from prior flow and show activity/version/audit comparison.
**Warning signs:** Walkthrough relies only on verbal claims. [CITED: https://docs.frappe.io/framework/user/en/audit-trail]

## Code Examples

Verified operational examples from official docs:

### Configure Role Rules
- Open `Home > Users and Permissions > Role Permissions Manager`.
- Select a target DocType (e.g., Sales Order, Stock Entry).
- Add/adjust role rule rows (read/write/create/submit/etc.) and permission levels. [CITED: https://docs.frappe.io/erpnext/role-based-permissions]

### Configure User Permission Restriction
- Open `Home > User and Permissions > User Permissions`.
- Create rule with `User`, `Allow` (e.g., Warehouse), and `For Value`.
- Optionally set `Applicable For` and `Is Default` for tighter behavior. [CITED: https://docs.frappe.io/erpnext/user-permissions]

### Show Owner Audit Evidence
- For amended submittable documents: use Audit Trail compare view.
- For export/print/private-file events: show Access Log entry and `Show Report/Show Document` actions when present. [CITED: https://docs.frappe.io/framework/user/en/audit-trail] [CITED: https://docs.frappe.io/erpnext/access-log]

## State of the Art

| Old Approach | Current Approach | When Changed | Impact |
|--------------|------------------|--------------|--------|
| Heavy reliance on ad-hoc manual role combinations per user | Role Profiles + role-first permission model for repeatability | Established ERPNext pattern (current docs) | Faster and less error-prone provisioning for demo personas. [CITED: https://docs.frappe.io/erpnext/role-and-role-profile] |
| Treating audit as only document version diff | Pair document-level audit trail with access-event logging | Access Log introduced in ERPNext v13 | Better owner-facing governance narrative with action evidence. [CITED: https://docs.frappe.io/erpnext/access-log] |

**Deprecated/outdated:**
- Building custom permission logic for this scope is outdated for demo-first governance when standard ERPNext controls already map directly to required outcomes. [VERIFIED: phase scope + official permission stack]

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | Exact default role names present on target site will include expected functional roles (e.g., Sales User, Stock User, Manufacturing User, Accounts User). [ASSUMED] | Standard Stack / Plan mapping | Plan tasks may need role-name adaptation before seeding users. |

## Open Questions (RESOLVED)

1. **Which exact role set is preloaded on the active demo site?**
   - **RESOLVED:** Planning includes a first-pass role inventory checkpoint before user-role assignment. Execution maps to actual role labels present on the site while preserving standard-role-first bundles.

2. **Is Access Log available and enabled in the target demo environment?**
   - **RESOLVED:** Access Log is optional narrative support only. USER-03 acceptance is anchored on User list + Role boundary proof + Activity/Versions evidence, so completion is not blocked if Access Log is unavailable.

## Environment Availability

| Dependency | Required By | Available | Version | Fallback |
|------------|------------|-----------|---------|----------|
| Node.js | GSD workflow tooling in this workspace | Yes | v24.14.1 | — |
| npm | GSD/workspace package operations | Yes | 11.11.0 | — |
| Python runtime on PATH | ERPNext/Frappe bench/test command execution from this shell | No | — | Run bench/test steps from configured ERPNext server terminal/session |
| `bench` CLI on PATH | Direct bench operations from this shell | No | — | Execute site configuration manually in UI or from environment where bench is installed |

**Missing dependencies with no fallback:**
- None for planning artifacts. (Would block automated local bench commands only.)

**Missing dependencies with fallback:**
- Python/bench in current shell: use in-app UI configuration and/or run commands in the proper ERPNext bench environment.

## Validation Architecture

### Test Framework
| Property | Value |
|----------|-------|
| Framework | ERPNext/Frappe functional smoke verification (manual, role-login based) + optional existing pytest suite for regressions [VERIFIED: repository has many `test_*.py` files] |
| Config file | No local `pytest.ini` found in workspace root during this scan |
| Quick run command | Manual smoke script in setup doc (`persona login -> allowed action -> blocked action`) |
| Full suite command | `bench run-tests --app erpnext` (execute only in proper bench environment) [ASSUMED: standard bench command] |

### Phase Requirements -> Test Map
| Req ID | Behavior | Test Type | Automated Command | File Exists? |
|--------|----------|-----------|-------------------|-------------|
| USER-01 | Create and enable four functional users (+owner/admin oversight account present) | manual smoke | N/A (UI-driven) | N/A |
| USER-02 | Each persona sees relevant workflows and receives explicit denials outside lane | manual smoke | N/A (UI-driven; optional scripted checklist) | N/A |
| USER-03 | Owner can review boundaries and at least one tangible activity trail | manual smoke | N/A (UI-driven) | N/A |

### Sampling Rate
- **Per task commit:** Run role-wise manual smoke checklist for touched persona.
- **Per wave merge:** Full role matrix smoke pass across all five accounts.
- **Phase gate:** Owner walkthrough rehearsal passes end-to-end without permission surprises.

### Wave 0 Gaps
- [ ] Add explicit role-wise smoke checklist table in `docs/Sonal_Motors_ERP_Demo_Ready_Setup.md`.
- [ ] Add one "evidence document" reference (Sales Order or Stock Entry ID) for USER-03 walkthrough.
- [ ] Confirm exact role names in active site and map them in plan notes.

## Security Domain

### Applicable ASVS Categories

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V2 Authentication | yes | Frappe built-in user authentication/session controls. [CITED: https://docs.frappe.io/framework/user/en/basics/users-and-permissions] |
| V3 Session Management | yes | Cookie-based user sessions managed by Frappe. [CITED: https://docs.frappe.io/framework/user/en/basics/users-and-permissions] |
| V4 Access Control | yes | Role Permission Manager + User Permissions. [CITED: https://docs.frappe.io/erpnext/role-based-permissions] [CITED: https://docs.frappe.io/erpnext/user-permissions] |
| V5 Input Validation | no (phase focus) | Existing ERPNext doctype validation; this phase is config-focused |
| V6 Cryptography | yes | Built-in password hashing in Frappe (`__Auth` storage model). [CITED: https://docs.frappe.io/framework/user/en/basics/users-and-permissions] |

### Known Threat Patterns for ERP permission configuration

| Pattern | STRIDE | Standard Mitigation |
|---------|--------|---------------------|
| Over-privileged functional role | Elevation of Privilege | Keep standard role baseline and remove sensitive doctype access in Role Permission Manager. |
| Cross-domain data visibility (e.g., wrong warehouse/company) | Information Disclosure | Apply User Permissions on key linked masters (Warehouse/Company/Territory). |
| Shared credentials leaked from public demo docs | Information Disclosure | Keep admin credentials separated from functional demo users and rotate if exposed. |
| Unverifiable governance claim during audit demo | Repudiation | Show actual Activity/Version/Audit/Access logs on real documents. |

## Sources

### Primary (HIGH confidence)
- https://docs.frappe.io/framework/user/en/basics/users-and-permissions - user/role/session model, role permissions concepts, password hashing/security controls
- https://docs.frappe.io/erpnext/role-based-permissions - Role Permission Manager usage and permission levels
- https://docs.frappe.io/erpnext/role-and-role-profile - role profile usage for grouped role assignment
- https://docs.frappe.io/erpnext/user-permissions - per-user record-level restrictions and strict permissions behavior
- https://docs.frappe.io/framework/user/en/audit-trail - version comparison audit mechanism
- https://docs.frappe.io/erpnext/access-log - access-event logging and scope
- `.planning/phases/06-add-user-management-and-role-based-permissions/06-CONTEXT.md` - locked user decisions and out-of-scope items
- `.planning/REQUIREMENTS.md` - USER-01..03 requirement definitions
- `.planning/config.json` - nyquist validation and security enforcement flags

### Secondary (MEDIUM confidence)
- None needed; primary official docs covered critical claims.

### Tertiary (LOW confidence)
- None used for authoritative decisions.

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH - Based on official Frappe/ERPNext documentation for the exact features in scope.
- Architecture: HIGH - Directly derived from built-in ERP/Frappe permission architecture and phase decisions.
- Pitfalls: MEDIUM - Grounded in official permission behavior plus practical demo constraints from context.

**Research date:** 2026-04-22
**Valid until:** 2026-05-22
