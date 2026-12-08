# 0003 — Git possède une fonctionnalité entière, par infra

- Statut : Proposé
- Date : 2026-12-02

## Contexte

Aujourd'hui presque tout se configure en CLI à la main. Si l'outil et les humains écrivent les mêmes lignes, personne ne sait qui a raison.

## Décision

Une fonctionnalité gérée (NTP, DNS…) appartient entièrement à Git sur le périmètre où elle est activée. Ce qui n'est pas déclaré est un écart : signalé en observe, supprimé en enforce. Tout le reste de la configuration est ignoré.

## Alternatives

- **Gestion partielle** (ne gérer que les lignes déclarées) : le drift par ajout manuel devient invisible.
- **Gestion de la configuration complète** : hors de portée et trop risqué pour un MVP.

## Conséquences

- En enforce, une modification manuelle est écrasée au passage suivant : les équipes doivent être prévenues avant l'activation.
- Les options non modélisées d'une fonctionnalité (par exemple une clé d'authentification NTP) doivent être détectées et signalées, jamais supprimées en silence.
