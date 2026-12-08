#!/usr/bin/env python3
"""Refuse toute donnée d'allure réelle dans le dépôt (ADR 0009).

Règle : une adresse IPv4 n'est acceptée que dans les plages de documentation
(RFC 5737), en loopback, ou si c'est un masque. Des motifs interdits
supplémentaires (domaines, préfixes de noms d'hôtes) peuvent être fournis par
la variable d'environnement NETGITOPS_FORBIDDEN, séparés par des virgules :
ils ne sont jamais écrits dans le dépôt.

Usage : scan_real_data.py [fichier ...]   (sans argument : fichiers suivis par git)
Code de sortie : 0 si propre, 1 sinon.
"""

from __future__ import annotations

import ipaddress
import os
import re
import subprocess
import sys
from pathlib import Path

ALLOWED_NETWORKS = [
    ipaddress.ip_network(n)
    for n in ("192.0.2.0/24", "198.51.100.0/24", "203.0.113.0/24", "127.0.0.0/8")
]
IPV4 = re.compile(r"(?<![\d.])(\d{1,3})\.(\d{1,3})\.(\d{1,3})\.(\d{1,3})(?![\d.])")
SKIP_SUFFIXES = {".png", ".jpg", ".jpeg", ".gif", ".pdf", ".zip", ".gz", ".ico"}


def is_mask(addr: ipaddress.IPv4Address) -> bool:
    """Masque ou masque inversé : bits contigus (255.255.255.0, 0.0.0.255)."""
    value = int(addr)
    inverted = value ^ 0xFFFFFFFF
    return (value & (value + 1)) == 0 or (inverted & (inverted + 1)) == 0


def is_allowed(text: str) -> bool:
    try:
        addr = ipaddress.IPv4Address(text)
    except ipaddress.AddressValueError:
        return True  # pas une adresse valide (numéro de version, etc.)
    return is_mask(addr) or any(addr in net for net in ALLOWED_NETWORKS)


def tracked_files() -> list[Path]:
    out = subprocess.run(
        ["git", "ls-files", "--cached", "--others", "--exclude-standard"],
        capture_output=True,
        text=True,
        check=True,
    )
    return [Path(line) for line in out.stdout.splitlines() if line]


def scan(path: Path, forbidden: list[str]) -> list[str]:
    if path.suffix.lower() in SKIP_SUFFIXES or not path.is_file():
        return []
    try:
        lines = path.read_text(encoding="utf-8").splitlines()
    except UnicodeDecodeError:
        return []
    findings = []
    for number, line in enumerate(lines, start=1):
        for match in IPV4.finditer(line):
            if not is_allowed(match.group(0)):
                findings.append(f"{path}:{number}: adresse hors plages de documentation : {match.group(0)}")
        lowered = line.lower()
        for pattern in forbidden:
            if pattern in lowered:
                findings.append(f"{path}:{number}: motif interdit")
    return findings


def main(argv: list[str]) -> int:
    forbidden = [p.strip().lower() for p in os.environ.get("NETGITOPS_FORBIDDEN", "").split(",") if p.strip()]
    files = [Path(a) for a in argv] if argv else tracked_files()
    findings = [f for path in files for f in scan(path, forbidden)]
    for finding in findings:
        print(finding)
    if findings:
        print(f"\n{len(findings)} donnée(s) d'allure réelle. Anonymise avant de committer (skill make-fixture).")
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
