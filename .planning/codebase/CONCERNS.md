# Codebase Concerns

**Analysis Date:** 2026-04-21

## Tech Debt

**Transaction Controller and Stock Reconciliation TODO backlog:**
- Issue: Multiple open TODO/HACK notes in high-traffic transaction files indicate deferred design cleanup
- Files: `erpnext/public/js/controllers/transaction.js`, `erpnext/stock/doctype/stock_reconciliation/stock_reconciliation.py`, `erpnext/utilities/transaction_base.py`
- Impact: Behavior drift and inconsistent business logic under customization-heavy workflows
- Fix approach: Convert TODOs into tracked issues and refactor targeted hotspots module-by-module with regression tests

**Financial report engine complexity:**
- Issue: Unresolved TODO markers around consistent error handling and refactoring
- Files: `erpnext/accounts/doctype/financial_report_template/financial_report_engine.py`
- Impact: Hard-to-reason report execution paths and increased bug risk on feature changes
- Fix approach: Split large methods, standardize exception strategy, and add focused tests for error branches

## Known Bugs

**Telephony provider compatibility caveat:**
- Symptoms: Current behavior explicitly notes provider-specific assumptions
- Files: `erpnext/telephony/doctype/call_log/call_log.py`
- Trigger: Non-Exotel telephony payloads or divergent webhook formats
- Workaround: Keep provider-specific parsing guarded and validate payload contract before processing

## Security Considerations

**Webhook signature validation depends on correct secret configuration:**
- Risk: Misconfiguration can weaken trust of incoming integration payloads
- Files: `erpnext/erpnext_integrations/utils.py`
- Current mitigation: HMAC signature verification and explicit rejection on mismatch
- Recommendations: Add integration-level audit logging and setup validation checks for missing/invalid secret fields

## Performance Bottlenecks

**Large transactional modules and nested validation paths:**
- Problem: Very large doctype controllers accumulate many responsibilities
- Files: `erpnext/accounts/doctype/sales_invoice/sales_invoice.py`, `erpnext/accounts/doctype/payment_entry/payment_entry.py`, `erpnext/stock/doctype/stock_entry/stock_entry.py`
- Cause: Long-lived feature growth in single modules
- Improvement path: Extract cohesive service functions and enforce focused test coverage before/after decomposition

## Fragile Areas

**Global hook wiring and scheduler fan-out:**
- Files: `erpnext/hooks.py`
- Why fragile: Single file centralizes many runtime links; small mistakes can break unrelated features
- Safe modification: Add or change hook entries with matching tests for each referenced path and run app boot checks
- Test coverage: Hook registration correctness is indirectly covered; dedicated hook integrity tests are limited

## Scaling Limits

**Scheduler maintenance workload concentration:**
- Current capacity: Many daily/hourly jobs configured in one app (`scheduler_events` in `erpnext/hooks.py`)
- Limit: Queue contention and longer maintenance windows as workload grows
- Scaling path: Segment heavy jobs, tune worker queues, and track job latency per task group

## Dependencies at Risk

**Legacy/externally volatile integration SDKs:**
- Risk: External APIs and SDK contract changes (Plaid, YouTube, Google Maps) can break sync jobs
- Impact: Banking sync failures, stale video metadata, delivery route disruptions
- Migration plan: Add explicit API contract tests and fallback behavior around connector boundaries in `erpnext/erpnext_integrations/` and related utility modules

## Missing Critical Features

**Centralized observability integration:**
- Problem: No dedicated external error tracking integration detected in core app code
- Blocks: Faster triage for production incidents across distributed modules

## Test Coverage Gaps

**Hook and scheduler wiring regression checks:**
- What's not tested: Direct verification that each configured hook/scheduler target in `erpnext/hooks.py` resolves and executes safely
- Files: `erpnext/hooks.py`
- Risk: Runtime failures surface only after deployment or scheduled execution
- Priority: High

---

*Concerns audit: 2026-04-21*
