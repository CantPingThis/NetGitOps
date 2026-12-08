#!/usr/bin/env bash
# Refuse toute commande qui ouvrirait une connexion vers un équipement (ADR 0009).
# La commande à vérifier arrive en arguments, ou sur l'entrée standard.
set -euo pipefail

command_text="${*:-$(cat)}"

if printf '%s' "$command_text" | grep -Eiq '(^|[^[:alnum:]_])(ssh|telnet|scp|sftp|netmiko|paramiko|ncclient|nc|netcat)([^[:alnum:]_]|$)'; then
  echo "Refusé : un agent ne se connecte jamais à un équipement. Utilise le transport fichier et tests/fixtures/." >&2
  exit 2
fi
