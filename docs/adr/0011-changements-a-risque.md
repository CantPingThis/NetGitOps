# 0011 — Retour arrière automatique pour les changements à risque

- Statut : Ouvert
- Date : 2026-12-02

## Contexte

Certaines fonctionnalités peuvent couper l'accès au switch, en premier lieu l'ACL d'admin appliquée aux lignes VTY. Une erreur poussée sur une infra entière imposerait un déplacement sur site.

## Décision

Pas encore prise. Tant que cet ADR est ouvert, l'ACL d'admin reste en observe sur les infras réelles et en enforce uniquement en lab.

## Pistes à valider en lab

- Retour arrière temporisé de la configuration côté IOS-XE, annulé seulement si le moteur parvient à se reconnecter après le changement. Disponibilité, prérequis (archivage) et comportement selon les versions : à vérifier, rien n'est acquis.
- Vérification depuis une seconde session avant confirmation.
- Déploiement progressif : un switch, puis un site, puis l'infra.

## Conséquences

- La décision conditionne le passage en enforce de toute fonctionnalité capable de couper l'accès.
- Les drivers devront déclarer leur niveau de risque, pour que le moteur choisisse la procédure d'apply.
