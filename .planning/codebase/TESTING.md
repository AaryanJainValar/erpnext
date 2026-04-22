# Testing Patterns

**Analysis Date:** 2026-04-21

## Test Framework

**Runner:**
- unittest-based suites through ERPNext/Frappe test utilities
- Config: CI entry in `.github/workflows/server-tests-mariadb.yml` (bench parallel test command)

**Assertion Library:**
- Python `unittest` assertions (`self.assertEqual`, `self.assertTrue`, `self.assertIn`)

**Run Commands:**
```bash
bench --site test_site run-parallel-tests --lightmode --app erpnext
bench --site test_site run-parallel-tests --lightmode --app erpnext --with-coverage
pre-commit run --all-files
```

## Test File Organization

**Location:**
- Co-located tests near modules/doctypes (`erpnext/**/test_*.py`)
- Shared test helpers in `erpnext/tests/`

**Naming:**
- `test_*.py`

**Structure:**
```
erpnext/<module>/.../test_*.py
erpnext/controllers/tests/test_*.py
erpnext/tests/test_*.py
erpnext/tests/utils.py
```

## Test Structure

**Suite Organization:**
```typescript
class TestTaxesAndTotals(ERPNextTestSuite):
	def test_regional_round_off_accounts(self):
		...
```

**Patterns:**
- Setup pattern: fixture generation and document bootstrap helpers from `erpnext/tests/utils.py`
- Teardown pattern: selective DB cleanup in helper utilities (for example `create_test_contact_and_address`)
- Assertion pattern: unittest assert methods with direct object state checks

## Mocking

**Framework:** `unittest.mock` (`patch`)

**Patterns:**
```typescript
with patch("erpnext.controllers.taxes_and_totals.get_regional_round_off_accounts", mock_regional):
	calculate_taxes_and_totals(so)
```

**What to Mock:**
- External calls and framework hook return behavior for deterministic unit tests (example: regional override function patching)

**What NOT to Mock:**
- Core domain invariants when integration-style behavior is being validated against actual document objects

## Fixtures and Factories

**Test Data:**
```typescript
so = make_sales_order(do_not_save=True)
```

**Location:**
- Factory helpers and bootstrap utilities in `erpnext/tests/utils.py`
- Module-specific makers in neighboring test modules (example imports from `erpnext/selling/doctype/sales_order/test_sales_order.py`)

## Coverage

**Requirements:** Coverage upload is part of CI workflow (`.github/workflows/server-tests-mariadb.yml` + Codecov upload)

**View Coverage:**
```bash
bench --site test_site run-parallel-tests --lightmode --app erpnext --with-coverage
```

## Test Types

**Unit Tests:**
- Method-level and rule-level tests around DocType and utility behaviors

**Integration Tests:**
- Document workflow tests that use Frappe ORM and linked doctypes in one flow

**E2E Tests:**
- Not detected in repository workflows for this app package

## Common Patterns

**Async Testing:**
```typescript
# Scheduler/background execution paths are tested via standard sync test invocation patterns.
```

**Error Testing:**
```typescript
with self.assertRaises(SomeError):
	...
```

---

*Testing analysis: 2026-04-21*
