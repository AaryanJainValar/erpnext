# Phase 06 User and Role Smoke Checklist

Use this checklist during rehearsal and final demo readiness pass. Record one Allowed and one Denied outcome per persona.

## Execution metadata

- Site:
- Date:
- Tester:
- Functional shared password used (masked):

## Persona smoke matrix

| Persona | Allowed scenario | Allowed result (Pass/Fail) | Denied scenario | Denied result (Pass/Fail) | Evidence (doc id/screenshot/note) |
|--------|------------------|-----------------------------|-----------------|----------------------------|-----------------------------------|
| Sales | Login and create/edit Quotation for Sonal demo customer |  | Open Users or Role Permissions Manager page (should be blocked) |  |  |
| Stores | Login and run Stock Ledger for assigned warehouse flow |  | Access Accounts Settings or User list (should be denied) |  |  |
| Manufacturing | Login and open/create Work Order for flagship BOM item |  | Access Company settings or user-role admin pages (should be denied) |  |  |
| Accounts | Login and post Sales Invoice or Payment Entry |  | Open Manufacturing setup/admin pages outside accounts lane (should be denied) |  |  |

## Optional conditional check for Stores Warehouse scope

| Check | Result | Evidence |
|------|--------|----------|
| Broad warehouse visibility observed before User Permission |  |  |
| User Permission on Warehouse applied |  |  |
| Stores lane still passes after tightening |  |  |

## Sign-off

- Ready for demo: Yes / No
- Blockers:
- Follow-up owner/admin actions:
