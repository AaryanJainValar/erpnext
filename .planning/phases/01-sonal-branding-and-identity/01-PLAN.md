---
phase: "01"
plan: "01"
type: execute
wave: 1
depends_on: []
autonomous: true
requirements:
  - BRND-01
  - BRND-02
  - BRND-03
files_modified:
  - erpnext/hooks.py
  - erpnext/desktop_icon/erpnext.json
  - erpnext/public/images/sonal-motors-logo.png
  - docs/Sonal_Motors_ERP_Demo_Ready_Setup.md
---

## Objective

Finalize Sonal branding so the owner demo clearly presents "Sonal Motors ERP" across core visual touchpoints without altering ERP functional scope.

## Tasks

<task id="T1">
<type>update</type>
<files>
- erpnext/hooks.py
</files>
<read_first>
- erpnext/hooks.py
- .planning/phases/01-sonal-branding-and-identity/01-CONTEXT.md
</read_first>
<action>
Ensure app-facing branding fields use Sonal decisions from context: app title, app logo path, website splash/favicon path, and email brand/footer references.
</action>
<acceptance_criteria>
- `erpnext/hooks.py` contains `app_title = "Sonal Motors ERP"`
- `erpnext/hooks.py` references `/assets/erpnext/images/sonal-motors-logo.png` for branding touchpoints
</acceptance_criteria>
</task>

<task id="T2">
<type>update</type>
<files>
- erpnext/desktop_icon/erpnext.json
</files>
<read_first>y
- erpnext/desktop_icon/erpnext.json
- .planning/phases/01-sonal-branding-and-identity/01-CONTEXT.md
</read_first>
<action>
Set launcher/app icon metadata to Sonal demo identity (label and logo path) while keeping link behavior intact.
</action>
<acceptance_criteria>
- `erpnext/desktop_icon/erpnext.json` label is `Sonal Motors ERP`
- `erpnext/desktop_icon/erpnext.json` logo path points to `sonal-motors-logo.png`
</acceptance_criteria>
</task>

<task id="T3">
<type>verify</type>
<files>
- erpnext/public/images/sonal-motors-logo.png
- docs/Sonal_Motors_ERP_Demo_Ready_Setup.md
</files>
<read_first>
- docs/Sonal_Motors_ERP_Demo_Ready_Setup.md
</read_first>
<action>
Confirm canonical logo asset exists in public images and demo setup doc reflects owner-facing readiness narrative and deferred-scope policy.
</action>
<acceptance_criteria>
- file exists: `erpnext/public/images/sonal-motors-logo.png`
- setup doc mentions core demo scope and deferred Tier C
</acceptance_criteria>
</task>

## Verification

- Run lint/diagnostics for touched files and ensure no new errors
- Confirm all BRND requirements for Phase 1 are satisfied by changed artifacts

## Must Haves

- Sonal logo appears in configured app branding touchpoints
- App naming is consistent with context decision (`Sonal Motors ERP`)
- No feature/module removal introduced by branding phase

