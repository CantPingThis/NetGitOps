# 0004 — Modèle neutre Pydantic, gelé après le deuxième driver

- Statut : Proposé
- Date : 2026-12-02

## Contexte

L'outil doit être indépendant du constructeur, mais le MVP ne couvre que Cisco IOS-XE. Une abstraction conçue à partir d'un seul constructeur est presque toujours fausse.

## Décision

Un modèle Pydantic v2 par fonctionnalité, sans mot-clé constructeur, avec les noms d'OpenConfig quand ils existent. Le diff se calcule dans ce modèle. Le modèle reste modifiable sans cérémonie jusqu'à l'arrivée d'un deuxième driver ; ensuite, tout changement passe par un ADR.

## Alternatives

- **OpenConfig complet** : schémas lourds, couverture inégale selon les constructeurs, inutile en CLI.
- **YAML proche du CLI Cisco** : rapide, mais ferme la porte au multi-constructeur.

## Conséquences

- Les noms logiques (VRF `management`, rôle d'interface) sont traduits par le driver de chaque plateforme.
- Une valeur peut être une référence résolue à l'exécution (voir ADR 0006).
- Choisir tôt une fonctionnalité plus dure que NTP (ACL ordonnées) pour éprouver le modèle.
