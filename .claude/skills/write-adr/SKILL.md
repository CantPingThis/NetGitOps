---
name: write-adr
description: Rédige ou remplace un ADR dans docs/adr/. À utiliser dès qu'un changement touche l'architecture, le modèle neutre, un transport, l'héritage ou une règle sur les données, ou quand une demande contredit un ADR existant.
---

# Écrire un ADR

1. Lis `docs/adr/README.md` et tous les ADR liés au sujet. Si un ADR accepté couvre déjà la question, cite-le et arrête-toi.
2. Prends le prochain numéro libre. Nom du fichier : `NNNN-titre-en-minuscules.md`.
3. Pars de `docs/adr/0000-gabarit.md`. Cinq rubriques, pas une de plus : contexte, décision, alternatives, conséquences, statut.
4. La décision tient en une ou deux phrases affirmatives. Si tu ne peux pas la formuler ainsi, la question n'est pas mûre : statut `Ouvert`, avec les pistes à valider.
5. Au moins une alternative réellement envisagée, avec la raison de son rejet.
6. Les conséquences disent ce que la décision impose au code et ce qu'elle rend plus difficile.
7. Statut initial : `Proposé`. Seul un humain passe un ADR à `Accepté`.
8. Pour remplacer un ADR accepté : ne le modifie pas. Crée le nouveau, puis change seulement la ligne de statut de l'ancien en `Remplacé par NNNN`.
9. Ajoute la ligne au tableau de `docs/adr/README.md`.
10. Un ADR = une PR, sans code dedans.

Une page maximum. Français, phrases courtes, aucune donnée réelle.
