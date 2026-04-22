# External Integrations

**Analysis Date:** 2026-04-21

## APIs & External Services

**Banking & Finance:**
- Plaid - Bank account linking and transaction sync
  - SDK/Client: `plaid-python` with runtime client in `erpnext/erpnext_integrations/doctype/plaid_settings/plaid_connector.py`
  - Auth: Plaid credentials stored in Plaid Settings DocType (`erpnext/erpnext_integrations/doctype/plaid_settings/plaid_settings.py`)

**Maps & Logistics:**
- Google Maps - Route optimization and map distance use in delivery trips
  - SDK/Client: `googlemaps` imported in `erpnext/stock/doctype/delivery_trip/delivery_trip.py`
  - Auth: Google API key read from `Google Settings` DocType in the same file

**Content APIs:**
- YouTube Data API - Video stats sync for tracked videos
  - SDK/Client: `pyyoutube.Api` in `erpnext/utilities/doctype/video/video.py`
  - Auth: API key managed through `Video Settings` DocType (`erpnext/utilities/doctype/video_settings/video_settings.py`)

## Data Storage

**Databases:**
- Frappe-managed SQL database (MariaDB/Postgres supported by CI workflows)
  - Connection: Bench/Frappe site configuration (`README.md`, workflow install scripts)
  - Client: `frappe.db` ORM/query APIs across app modules (for example `erpnext/__init__.py`)

**File Storage:**
- Frappe file handling (no dedicated object-store SDK detected in repo application code)

**Caching:**
- Redis-backed caching via Frappe utilities (for example `@redis_cache()` in `erpnext/support/doctype/service_level_agreement/service_level_agreement.py`)

## Authentication & Identity

**Auth Provider:**
- Custom Frappe auth/session model
  - Implementation: permission checks and session hooks in `erpnext/hooks.py` and app methods in `erpnext/__init__.py`

## Monitoring & Observability

**Error Tracking:**
- Not detected (no first-party Sentry/Bugsnag SDK use in scanned app files)

**Logs:**
- CI logs and bench runtime logs (for example bench output step in `.github/workflows/server-tests-mariadb.yml`)

## CI/CD & Deployment

**Hosting:**
- Frappe Cloud and self-hosted Docker/manual options documented in `README.md`

**CI Pipeline:**
- GitHub Actions workflows in `.github/workflows/` for server tests, linting, release, and semgrep

## Environment Configuration

**Required env vars:**
- DB/runtime vars are bench-managed in workflows (`.github/workflows/server-tests-mariadb.yml`)
- Integration secrets are represented as DocType secret/password fields (Plaid and webhook secrets in `erpnext/erpnext_integrations/doctype/plaid_settings/` and integration utility code)

**Secrets location:**
- Frappe site config + DocType password fields (no secret values inspected)

## Webhooks & Callbacks

**Incoming:**
- Validated webhook entry helpers in `erpnext/erpnext_integrations/utils.py` (`validate_webhooks_request`, `get_webhook_address`)

**Outgoing:**
- External API fetch/call usage via `requests` and provider SDKs in:
  - `erpnext/accounts/doctype/currency_exchange_settings/currency_exchange_settings.py`
  - `erpnext/setup/utils.py`
  - `erpnext/templates/pages/help.py`
  - `erpnext/edi/doctype/code_list/code_list_import.py`

---

*Integration audit: 2026-04-21*
