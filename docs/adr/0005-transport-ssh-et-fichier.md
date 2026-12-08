# 0005 — Deux transports interchangeables : SSH et fichier

- Statut : Proposé
- Date : 2026-12-02

## Contexte

Le parc est en SSH seulement et la librairie interne gère déjà les connexions. Les agents IA et la CI ne doivent jamais toucher un équipement.

## Décision

Les drivers parlent à une interface de transport, avec deux implémentations : `ssh`, un adaptateur vers la librairie interne, et `file`, qui rejoue des sorties capturées. Un driver ne sait pas lequel il utilise. Le transport `file` est permanent : il sert au démarrage, aux agents et aux tests de contrat.

## Alternatives

- **NETCONF ou RESTCONF** : données structurées, mais non activés sur le parc. Ajoutables plus tard comme troisième transport.
- **Mocks dans les tests** : chaque test réinvente sa simulation ; les fixtures rejouées sont plus fidèles.

## Conséquences

- Les fixtures sont capturées sur le lab, sur plusieurs versions d'IOS-XE, puis anonymisées (skill `make-fixture`). Une fixture inventée à la main teste notre idée d'IOS-XE, pas IOS-XE.
- Le transport `file` ne révèle ni l'ordre des commandes ni les erreurs du CLI : le push sur le lab reste indispensable.
