---
name: make-fixture
description: Crée ou met à jour une fixture de test (sortie de commande rejouée par le transport fichier). À utiliser avant d'écrire ou de modifier un driver.
---

# Fabriquer une fixture

Une fixture est la sortie brute d'une commande, rejouée par le transport `file`.

## D'où vient la sortie

1. **Capture de lab anonymisée** (à préférer). Un humain capture la sortie sur le lab et l'anonymise ; tu ne te connectes jamais à un équipement.
2. **Sortie synthétique**, seulement si aucune capture n'existe. Marque-la `synthetic: true` dans `meta.yaml` et ouvre une issue `humain` pour la remplacer par une capture.

## Règles d'anonymisation

- Adresses IPv4 : uniquement 192.0.2.0/24, 198.51.100.0/24 et 203.0.113.0/24. Garde la cohérence : la même adresse réelle devient partout la même adresse fictive.
- Noms d'hôtes : `sw-site-a-01`, `sw-lab-02`… Domaines : `example.net`.
- Supprime numéros de série, noms d'utilisateurs, communautés SNMP, clés, descriptions d'interfaces.
- Ne touche pas à la mise en forme : espaces, ordre des lignes et bannières font partie de ce que le driver doit savoir lire.

## Rangement

```text
tests/fixtures/<plateforme>/<feature>/<cas>/
├── meta.yaml              # plateforme, version d'OS, origine, synthetic
├── show_run_section.txt   # un fichier par commande rejouée
└── expected.yaml          # le modèle neutre attendu après read()
```

Termine toujours par `python tools/scan_real_data.py`. S'il échoue, corrige la fixture ; n'ajoute jamais d'exception au scanner.
