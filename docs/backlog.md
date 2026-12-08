# Backlog de départ

Les issues vivent dans GitHub. Ce fichier donne l'ordre de départ ; `tools/bootstrap_issues.sh` crée les labels, les jalons et ces issues.

## Jalon 0 · Socle — avant le 15 décembre

1. **Demander lab, compte de service en lecture seule et runners** (`humain`). Rien d'autre n'est aussi urgent : ces accès ne s'obtiendront pas pendant le freeze.
2. Relire les ADR 0001 à 0012 et les passer à Accepté (`humain`).
3. Déclarer les hooks pour Copilot et activer le pre-commit (`humain`).
4. Adapter la CI aux runners internes (`humain`).
5. Squelette Python du moteur (`agent-ok`).

## Jalon 1 · Observer — freeze, jusqu'à la porte J1

6. Interface de transport et transport fichier (`agent-ok`).
7. Chargement de l'intention et héritage (`agent-ok`).
8. Capturer et anonymiser les fixtures NTP du lab (`humain`).
9. NTP : modèle neutre, driver IOS-XE en lecture, commande `plan` (`agent-ok`).
10. Moteur : apply et vérification (`agent-ok`).
11. NTP : lecture en direct puis push sur le lab (`humain`).
12. Workflow `drift` planifié avec une issue par infra (`humain`).
13. DNS, ACL d'admin, interfaces inutilisées : découpage en issues (`agent-ok`, agent `planner`).

## Jalon 2 · Corriger

14. Trancher l'ADR 0011 : retour arrière automatique (`humain`).

La suite se découpe à la porte J1, avec ce que le lab aura appris.
