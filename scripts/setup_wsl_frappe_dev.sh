#!/usr/bin/env bash
# ERPNext development setup for Ubuntu on WSL (or native Ubuntu 24.04+).
# Matches Frappe install docs: https://frappeframework.com/docs/user/en/installation
#
# From Windows (PowerShell, from this repo root):
#   .\scripts\Start-WslErpnextSetup.ps1
#
# Or inside WSL:
#   bash scripts/setup_wsl_frappe_dev.sh
#
# Environment overrides:
#   BENCH_NAME   default: frappe-bench
#   SITE_NAME    default: erpnext.localhost
#   FRAPPE_BRANCH default: develop
#   SKIP_APT=1   skip apt packages (if you already installed them)
#   SKIP_NODE=1  skip nvm/node/yarn
#   SKIP_UV=1    skip uv / Python install

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BENCH_PARENT="${BENCH_PARENT:-$HOME/frappe}"
BENCH_NAME="${BENCH_NAME:-frappe-bench}"
SITE_NAME="${SITE_NAME:-erpnext.localhost}"
FRAPPE_BRANCH="${FRAPPE_BRANCH:-develop}"
ADMIN_PASSWORD="${ADMIN_PASSWORD:-admin}"
MYSQL_ROOT_PASSWORD="${MYSQL_ROOT_PASSWORD:-}"

log() { printf "\n\033[0;32m==>\033[0m %s\n" "$*"; }
warn() { printf "\n\033[0;33m!!\033[0m %s\n" "$*" >&2; }

if [[ "$(uname -s)" != "Linux" ]]; then
	warn "Run this script inside Linux (Ubuntu on WSL), not on Windows Git Bash alone."
	exit 1
fi

if [[ ! -d "$REPO_ROOT/erpnext" ]]; then
	warn "Expected ERPNext app at $REPO_ROOT/erpnext â€” are you running from the repo root?"
	exit 1
fi

if [[ "${SKIP_APT:-0}" != "1" ]]; then
	log "Installing system packages (sudo required)â€¦"
	sudo apt-get update
	sudo apt-get install -y \
		git redis-server libmariadb-dev mariadb-server mariadb-client pkg-config \
		curl build-essential python3-dev python3-pip \
		xvfb libfontconfig
fi

if ! systemctl is-active --quiet redis-server 2>/dev/null && ! service redis-server status &>/dev/null; then
	warn "Start Redis if needed: sudo service redis-server start"
fi
if ! systemctl is-active --quiet mariadb 2>/dev/null && ! service mariadb status &>/dev/null; then
	log "Starting MariaDBâ€¦"
	sudo service mariadb start || sudo service mysql start || true
fi

if [[ "${SKIP_NODE:-0}" != "1" ]]; then
	export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"
	if [[ ! -s "$NVM_DIR/nvm.sh" ]]; then
		log "Installing nvmâ€¦"
		curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash
	fi
	# shellcheck source=/dev/null
	. "$NVM_DIR/nvm.sh"
	log "Installing Node 24â€¦"
	nvm install 24
	nvm use 24
	npm install -g yarn
fi

load_nvm() {
	if [[ -s "${NVM_DIR:-$HOME/.nvm}/nvm.sh" ]]; then
		# shellcheck source=/dev/null
		. "${NVM_DIR:-$HOME/.nvm}/nvm.sh"
		nvm use 24 2>/dev/null || true
	fi
}
load_nvm

if [[ "${SKIP_UV:-0}" != "1" ]]; then
	if ! command -v uv &>/dev/null; then
		log "Installing uvâ€¦"
		curl -LsSf https://astral.sh/uv/install.sh | sh
	fi
	export PATH="$HOME/.local/bin:$PATH"
	if ! command -v uv &>/dev/null; then
		warn "uv not on PATH. Open a new shell or: export PATH=\"\$HOME/.local/bin:\$PATH\""
		exit 1
	fi
	log "Installing Python 3.14 (via uv)â€¦"
	uv python install 3.14 --default
fi

export PATH="$HOME/.local/bin:$PATH"
if ! command -v bench &>/dev/null; then
	log "Installing frappe-bench CLIâ€¦"
	uv tool install frappe-bench
fi
hash -r 2>/dev/null || true
if ! command -v bench &>/dev/null; then
	export PATH="$HOME/.local/share/../bin:$PATH"
fi

BENCH_PATH="$BENCH_PARENT/$BENCH_NAME"
mkdir -p "$BENCH_PARENT"

if [[ ! -d "$BENCH_PATH/apps/frappe" ]]; then
	log "Initializing bench (Frappe branch: $FRAPPE_BRANCH)â€¦"
	cd "$BENCH_PARENT"
	PY314="$(uv python find 3.14 2>/dev/null || true)"
	if [[ -n "${PY314:-}" ]]; then
		bench init "$BENCH_NAME" --frappe-branch "$FRAPPE_BRANCH" --python "$PY314"
	else
		bench init "$BENCH_NAME" --frappe-branch "$FRAPPE_BRANCH"
	fi
else
	log "Bench already exists at $BENCH_PATH â€” skipping bench init."
fi

cd "$BENCH_PATH"

if [[ ! -d "$BENCH_PATH/apps/erpnext" ]]; then
	log "Linking local ERPNext from $REPO_ROOT (--soft-link)â€¦"
	load_nvm
	bench get-app --soft-link "$REPO_ROOT"
else
	log "erpnext app already present â€” skipping get-app."
fi

if [[ ! -d "$BENCH_PATH/sites/$SITE_NAME" ]]; then
	log "Creating site $SITE_NAME â€¦"
	load_nvm
	ROOT_PW="${MYSQL_ROOT_PASSWORD:-}"
	if [[ -z "$ROOT_PW" ]]; then
		ROOT_PW="password"
		warn "Using MariaDB root password 'password' for --mariadb-root-password."
		warn "If new-site fails, set a root password: sudo mariadb -e \"ALTER USER 'root'@'localhost' IDENTIFIED BY 'password'; FLUSH PRIVILEGES;\""
		warn "Or export MYSQL_ROOT_PASSWORD before re-running."
	fi
	bench new-site "$SITE_NAME" \
		--db-root-username root \
		--mariadb-root-password "$ROOT_PW" \
		--admin-password "$ADMIN_PASSWORD"
else
	log "Site $SITE_NAME already exists â€” skipping new-site."
fi

load_nvm
bench --site "$SITE_NAME" set-config developer_mode 1
bench --site "$SITE_NAME" install-app erpnext || warn "install-app erpnext failed or app already installed."

log "Done."
echo ""
echo "  cd $BENCH_PATH"
echo "  bench use $SITE_NAME"
echo "  bench start"
echo ""
echo "Then open: http://${SITE_NAME}:8000/app"
echo "Add to Windows hosts if needed: 127.0.0.1 $SITE_NAME"
echo ""
