# Phase 03 Data Readiness Checklist

## Submitted Default BOM (pre-seed required before demo)

- Flagship item: `FM-IND-001`
- Submitted Default BOM: `BOM-FM-IND-001-001`
- Lifecycle constraints: `is_default=1`, `is_active=1`, `docstatus=1`
- Demo policy: pre-seed required before demo; no live setup for BOM creation/submission.

## BOM Component Matrix (exactly 6)

1. `SPR-ROTOR-001`
2. `SPR-STATOR-001`
3. `SPR-SHAFT-001`
4. `SPR-BEARING-6204`
5. `ACC-HOUSING-001`
6. `ACC-TERMINAL-001`

## Warehouse Prerequisites (pre-seeded dependencies)

- `Raw Material - _TC`
- `WIP Warehouse - _TC`
- `Finished Goods - _TC`

## Executable Validation Runbook

1. Confirm flagship item exists and default BOM is linked:
   - Query Item `FM-IND-001` and verify `default_bom = BOM-FM-IND-001-001`.
2. Confirm BOM state:
   - Open `BOM-FM-IND-001-001` and verify `is_default=1`, `is_active=1`, `docstatus=1`.
3. Confirm BOM row integrity:
   - Verify all six component rows are present exactly once.
4. Confirm warehouse defaults for manufacturing flow:
   - Ensure `Raw Material - _TC`, `WIP Warehouse - _TC`, `Finished Goods - _TC` exist before demo.
5. Confirm execution evidence:
   - Cross-check `03-master-data-execution.log` for `TASK2_BOM_VERIFY` and `TASK2_DEFAULT_BOM_LINK`.
