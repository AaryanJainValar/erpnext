# Roadmap v1.0: Sonal Motors ERP Demo

## Milestone Goal

Prepare an owner-ready, business-friendly Sonal Motors ERP demo that proves operational visibility from inquiry to payment while preserving a broader management narrative.

## Proposed Roadmap

**6 phases** | **21 requirements mapped** | All v1 requirements covered

| # | Phase | Goal | Requirements | Success Criteria |
|---|-------|------|--------------|------------------|
| 1 | Sonal Branding and Identity | Ensure demo looks and feels like Sonal Motors ERP | BRND-01, BRND-02, BRND-03 | 3 |
| 2 | Fast Live Owner Flow | Demonstrate one complete business transaction chain live | FLOW-01, FLOW-02, FLOW-03, FLOW-04, FLOW-05, FLOW-06 | 4 |
| 3 | Manufacturing and Stock Readiness | Prepare Sonal product-family data and BOM demonstration story | MFG-01, MFG-02, MFG-03 | 3 |
| 4 | Buying and Accounts Readiness | Connect purchase and accounting confidence points in demo script | BUY-01, ACC-01, ACC-02 | 3 |
| 5 | Management Coverage Pack | Support wider management Q&A after the live flow | MGMT-01, MGMT-02, MGMT-03 | 3 |
| 6 | User Management and Permissions | Ensure controlled role-based access and user governance are demo-ready | USER-01, USER-02, USER-03 | 3 |

## Phase Details

### Phase 1: Sonal Branding and Identity
Goal: Ensure the platform visually represents Sonal Motors for owner confidence.
Requirements: BRND-01, BRND-02, BRND-03
Success criteria:
1. Sonal logo is used in app branding assets.
2. App title/launcher labels reflect Sonal Motors ERP.
3. Branding references are consistent across configured web/app touchpoints.

### Phase 2: Fast Live Owner Flow
Goal: Prove one complete end-to-end operational flow in a short live session.
Requirements: FLOW-01, FLOW-02, FLOW-03, FLOW-04, FLOW-05, FLOW-06
Success criteria:
1. Demo can progress from quotation through sales commitment.
2. Manufacturing step is shown using BOM/work-order path.
3. Dispatch, invoice, and payment tracking can be demonstrated sequentially.
4. Business user can explain value without technical deep dive.

### Phase 3: Manufacturing and Stock Readiness
Goal: Align demo master data with Sonal’s motor manufacturing profile.
Requirements: MFG-01, MFG-02, MFG-03
Success criteria:
1. Product group structure maps to Sonal product families.
2. At least one flagship BOM is presentation-ready.
3. Stock impact can be shown in standard ERP reports.

Plans:
- [x] 03-01-PLAN.md - Execute item groups/items seeding and submitted default BOM readiness
- [x] 03-02-PLAN.md - Complete stock movement proof and report narrative

### Phase 4: Buying and Accounts Readiness
Goal: Show procurement and financial control confidence to owner.
Requirements: BUY-01, ACC-01, ACC-02
Success criteria:
1. Material request and buying chain is represented in the demo narrative.
2. Invoice-to-payment posting trail is visible in ERP records.
3. GST/compliance story is clearly explained in owner language.

Plans:
- [x] 04-01-PLAN.md - Procurement MR/PO seeding, evidence log, buying sections in demo docs
- [x] 04-02-PLAN.md - Accounts SI/PE evidence, AR/party proof, GST narrative in demo docs

### Phase 5: Management Coverage Pack
Goal: Support wider management Q&A after the live flow.
Requirements: MGMT-01, MGMT-02, MGMT-03
Success criteria:
1. Tier A module coverage is documented for management walkthrough.
2. CRM usage scenario is demo-documented.
3. Quality inspection scenario is demo-documented.

Plans:
- [x] 05-01-PLAN.md - Build Tier A management coverage pack and checklist in canonical setup doc
- [x] 05-02-PLAN.md - Add deterministic CRM + Quality Tier B scenarios with evidence template

### Phase 6: User Management and Permissions
Goal: Ensure controlled role-based access and user governance are demo-ready.
Requirements: USER-01, USER-02, USER-03
Success criteria:
1. Demo users exist for Sales, Stores, Manufacturing, Accounts, and Owner/Admin oversight.
2. Each demo user can access relevant docs/modules while restricted from unrelated sensitive areas.
3. Owner/admin can review role assignments and user activity context for governance confidence.

## Notes

<!-- Tier C is intentionally deferred for post-demo expansion -->
<!-- Deferred: Assets, HR/Payroll, Support -->


### Phase 6: Add user management and role-based permissions

**Goal:** Prepare role-based user management for owner-ready governance demo.
**Requirements**: USER-01, USER-02, USER-03
**Depends on:** Phase 5
**Plans:** 2/2 plans complete

Plans:
- [x] 06-01-PLAN.md - Provision deterministic demo users, role boundaries, and role-wise smoke checklist
- [x] 06-02-PLAN.md - Build owner governance walkthrough, activity proof cues, and optional access-log narrative
