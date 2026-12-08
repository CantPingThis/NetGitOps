# Cadrage — netgitops

Synthèse du cadrage du 2 décembre 2026. La version complète, avec les schémas, est le document « Cadrage — GitOps réseau (netgitops) » : l'exporter en Markdown et la déposer ici sous `docs/cadrage-complet.md`.

## Problème

La configuration de base des switchs n'est ni tenue ni traçable, parce que presque tous les changements se font en CLI à la main. Le parc compte quelques milliers de switchs, surtout IOS-XE, en SSH seulement, répartis en plusieurs petites infras distinctes.

## Objectifs du MVP

- **Conformité visible** : un taux par fonctionnalité et par infra, recalculé chaque jour.
- **Drift détecté en moins de 24 h** : tout écart ouvre ou met à jour une issue.
- **Changements tracés** : sur le pilote, toute correction passe par une PR, avec son plan et son résultat.
- **Moins de mains sur le CLI** : aucune commande tapée à la main pour les fonctionnalités gérées sur le pilote.

L'outil ne gère pas toute la configuration : il possède quelques fonctionnalités bien délimitées et ignore le reste.

## Périmètre

| Fonctionnalité | Nature | Risque | État visé fin février |
| --- | --- | --- | --- |
| NTP | liste de serveurs | faible | enforce par PR sur l'infra pilote |
| DNS | liste de serveurs, domaine | faible | enforce par PR sur l'infra pilote |
| ACL d'admin | liste ordonnée, appliquée aux lignes VTY | perte d'accès | observe en réel, enforce en lab |
| Interfaces inutilisées | règle sur l'état opérationnel | coupure d'un usage légitime | observe ; l'outil propose, un humain valide |

Hors MVP : autres constructeurs, WLC et ISE, contrôleur résident, interface web, source de vérité externe, IA dans l'exécution.

## Fonctionnement

Trois acteurs : GitHub Enterprise (dépôt d'intention), un runner en zone d'admin (exécute le moteur), les switchs.

1. PR sur le dépôt d'intention.
2. Workflow `pr` : validation des fichiers, puis plan en lecture seule, publié en commentaire.
3. Revue du plan, merge approuvé.
4. Workflow `apply` : seule étape qui écrit ; échec si le plan suivant n'est pas vide.
5. Workflow `drift`, chaque jour : un plan par infra, en lecture seule.
6. Une issue par infra en écart.

## Hiérarchie

L'intention suit un arbre de profondeur libre (Global > EMEA > France > Paris > Site A). Chaque switch se rattache à un seul nœud et hérite de ses parents ; une infra est un sous-arbre. Le plus proche gagne, une liste remplace, un override porte une raison et une date de revue. Voir ADR 0012 et `examples/intent/`.

## IA

Les agents construisent le moteur, sur données synthétiques, et ne touchent jamais un équipement. Le dépôt d'intention et les sorties de plan sont des données réelles : aucune IA n'y a accès pendant le MVP. Voir ADR 0009 et `AGENTS.md`.

## Feuille de route

| Phase | Période | Contenu |
| --- | --- | --- |
| 0 · Socle | 2 au 14 décembre | accès demandés, dépôts, instructions, skills, hooks, CI, ADR |
| 1 · Observer | freeze, 15 décembre au 15 janvier | héritage, quatre fonctionnalités en lecture, plan, drift, apply en lab |
| **Porte J1** | mi-janvier | drift mesuré sur une infra réelle ; le projet devient officiel |
| 2 · Corriger | 18 janvier à mi-février | NTP et DNS en enforce par PR sur le pilote ; ACL avec retour arrière en lab |
| 3 · Élargir | seconde moitié de février | autres infras en observe ; interfaces inutilisées en proposition de PR |
| **Porte J2** | fin février | NTP et DNS corrigés par PR, plusieurs infras mesurées |

Le freeze en trois marches, sur NTP seul : fichiers statiques et plan affiché (semaine 1), lecture en direct sur le lab (semaine 2), push sur le lab (semaine 3).

## Questions ouvertes

- Qui accorde un compte de service en lecture seule, et la lecture SSH est-elle permise pendant le freeze ?
- Runners auto-hébergés dans la zone d'admin, ou passant par le bastion ?
- Quel lab (CML ou switchs physiques) ?
- Quelle infra pilote ?
- Où le standard de compliance est-il flou ?
- Qui approuve une PR au niveau Global ?
- Une PR approuvée peut-elle valoir change standard ?
