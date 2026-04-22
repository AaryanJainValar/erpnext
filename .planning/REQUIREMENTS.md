# Requirements: Sonal Motors ERP Demo

**Defined:** 2026-04-21
**Core Value:** Show Sonal Motors owner that end-to-end operations can be tracked and managed in one ERP system.

## v1 Requirements

Requirements for initial owner/demo release.

### Branding

- [x] **BRND-01**: ERP app title and launcher label show "Sonal Motors ERP"
- [x] **BRND-02**: Sonal Motors logo appears in app branding assets
- [x] **BRND-03**: Website/splash branding aligns with Sonal Motors identity

### Core Demo Flow (Fast Live)

- [x] **FLOW-01**: User can create Quotation for motor product line
- [x] **FLOW-02**: User can convert Quotation to Sales Order
- [x] **FLOW-03**: User can create and execute Work Order from BOM-linked item
- [x] **FLOW-04**: User can complete dispatch via Delivery Note
- [x] **FLOW-05**: User can create Sales Invoice from delivery/order
- [x] **FLOW-06**: User can record Payment Entry against invoice

### Stock and Manufacturing Story

- [x] **MFG-01**: Demo data includes Sonal-aligned motor and accessory item groups
- [x] **MFG-02**: At least one flagship motor BOM is available for demonstration
- [x] **MFG-03**: Stock movement impact is visible in standard stock reports

### Buying and Accounts Story

- [x] **BUY-01**: Purchase-side process references material request and supplier cycle
- [x] **ACC-01**: Accounts trail from invoice to payment is demonstrable
- [x] **ACC-02**: GST-relevant accounting context is included in demo narrative

### Management Coverage (Broader Demo Track)

- [x] **MGMT-01**: Tier A modules are mapped in demo documentation (Stock, Manufacturing, Buying, Selling, Accounts)
- [x] **MGMT-02**: CRM module demo points are documented for lead/opportunity story
- [x] **MGMT-03**: Quality module demo points are documented for inspection story

### User Management and Permissions

- [x] **USER-01**: Admin can create demo users for Sales, Stores, Manufacturing, and Accounts roles
- [x] **USER-02**: Role-based permissions are configured so each demo user sees only relevant workflows
- [x] **USER-03**: Owner/admin user can review user activity trail and access boundaries for audit confidence

## v2 Requirements

Deferred to future release.

### Extended Scope

- **EXT-01**: Asset management full pilot setup
- **EXT-02**: HR/Payroll rollout for Sonal teams
- **EXT-03**: Support/warranty ticketing flow for aftermarket service
- **EXT-04**: Advanced routing/labor costing and shop-floor tablet/barcode rollout

## Out of Scope

| Feature | Reason |
|---------|--------|
| Full enterprise-wide go-live in initial owner demo | Demo objective is proof of fit, not full deployment |
| Deep custom module development before pilot acceptance | Standard ERPNext process validation comes first |

## Traceability

| Requirement | Phase | Status |
|-------------|-------|--------|
| BRND-01 | Phase 1 | Done |
| BRND-02 | Phase 1 | Done |
| BRND-03 | Phase 1 | Done |
| FLOW-01 | Phase 2 | Done |
| FLOW-02 | Phase 2 | Done |
| FLOW-03 | Phase 2 | Done |
| FLOW-04 | Phase 2 | Done |
| FLOW-05 | Phase 2 | Done |
| FLOW-06 | Phase 2 | Done |
| MFG-01 | Phase 3 | Done |
| MFG-02 | Phase 3 | Done |
| MFG-03 | Phase 3 | Done |
| BUY-01 | Phase 4 | Done |
| ACC-01 | Phase 4 | Done |
| ACC-02 | Phase 4 | Done |
| MGMT-01 | Phase 5 | Done |
| MGMT-02 | Phase 5 | Done |
| MGMT-03 | Phase 5 | Done |
| USER-01 | Phase 6 | Done |
| USER-02 | Phase 6 | Done |
| USER-03 | Phase 6 | Done |

**Coverage:**
- v1 requirements: 21 total
- Mapped to phases: 21
- Unmapped: 0

---
*Requirements defined: 2026-04-21*
*Last updated: 2026-04-22 — traceability reconciled for all v1 IDs; Phase 2 human UAT approved; milestone audit `.planning/v1.0-MILESTONE-AUDIT.md`*
