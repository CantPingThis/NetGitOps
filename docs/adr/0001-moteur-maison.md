# 0001 — Construire un moteur léger maison plutôt qu'adopter un outil existant

- Statut : Proposé
- Date : 2026-12-02

## Contexte

Le besoin : décrire la compliance de base dans Git, mesurer le drift chaque jour, corriger par PR, avec un modèle indépendant du constructeur et un héritage par arbre de sites. Le parc est en SSH seulement et l'équipe possède déjà une librairie Python qui gère les connexions.

## Décision

Écrire un moteur Python léger (modèle neutre, diff, drivers) qui s'appuie sur la librairie interne pour le transport.

## Alternatives

- **Ansible** : outil de push par playbook, sans boucle de réconciliation ; modules propres à chaque constructeur, donc sans modèle neutre ; rapport de drift et héritage resteraient à écrire autour.
- **Cisco NSO** : la référence pour la réconciliation transactionnelle, mais lourd et payant pour un MVP porté par une personne.
- **Cisco Network as Code / Terraform** : orienté contrôleurs et API ; peu adapté à un parc de switchs en SSH et CLI.
- **sdcio, Nokia EDA** : fondés sur YANG, gNMI ou NETCONF, absents du parc actuel.

## Conséquences

- Tout le comportement GitOps (diff, idempotence, vérification) est à notre charge et doit être testé.
- Le périmètre doit rester étroit : quelques fonctionnalités possédées entièrement, pas toute la configuration.
- Si l'ADR est contesté, un spike d'une demi-journée sur Ansible `cisco.ios` tranche avec des faits.
