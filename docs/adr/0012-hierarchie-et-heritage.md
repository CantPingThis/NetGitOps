# 0012 — Arbre de profondeur libre : le plus proche gagne, une liste remplace

- Statut : Proposé
- Date : 2026-12-02

## Contexte

Les paramètres se décident à plusieurs niveaux (Global > EMEA > France > Paris > Site A), avec des exceptions locales pour certains sites ou plaques. Le parc est découpé en petites infras distinctes.

## Décision

- L'intention est un arbre de dossiers de profondeur libre. Chaque équipement se rattache à un seul nœud et hérite de tous ses parents. Une infra est un sous-arbre.
- **Le plus proche gagne** : la valeur définie au plus près de l'équipement l'emporte.
- **Une liste remplace, elle ne fusionne pas** : un site qui déclare ses serveurs NTP déclare la liste complète.
- **Un override porte une raison et une date de revue.**
- **La provenance est visible** : `netgitops explain` et le plan indiquent de quel nœud vient chaque valeur.

## Alternatives

- **Niveaux fixes** (global, région, site) : plus simple, mais ne suit pas l'organisation réelle.
- **Fusion des listes** : pratique, mais ambiguë (ajout ou remplacement ?) et source classique d'erreurs.

## Conséquences

- Une PR en haut de l'arbre touche tout le parc : le plan compte les équipements concernés, les approbateurs requis augmentent vers le haut, l'apply avance infra par infra.
- Un override sans date de revue devient un drift documenté : la validation le refuse.
- Limite connue : un arbre géographique ne sait pas dire « tous les switchs d'accès ». Rôle et plateforme forment un second axe, hors MVP, à traiter par un nouvel ADR.
