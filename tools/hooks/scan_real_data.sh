#!/usr/bin/env bash
# Refuse toute donnée d'allure réelle (ADR 0009). Sans argument : tout le dépôt.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
exec python3 tools/scan_real_data.py "$@"
