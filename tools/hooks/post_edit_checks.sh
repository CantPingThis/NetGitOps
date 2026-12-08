#!/usr/bin/env bash
# Après une modification par un agent : lint et tests. Ne fait rien tant que le moteur n'existe pas.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"

if command -v ruff >/dev/null 2>&1; then
  ruff check .
fi
if [ -d tests ] && command -v pytest >/dev/null 2>&1; then
  pytest -q
fi
