#!/usr/bin/env bash
# Crée labels, jalons et premières issues dans le dépôt courant.
# Usage : GH_HOST=<hote-github-interne> tools/bootstrap_issues.sh
# Non testé sur GitHub Enterprise : relire avant de lancer. À lancer une seule fois.
set -euo pipefail

label() { gh label create "$1" --description "$2" --color "$3" --force; }
label "agent-ok"        "Confiable à un agent IA"                    "0e8a16"
label "humain"          "Équipement réel, secret, accès ou intention" "b60205"
label "adr-requis"      "Demande une décision d'architecture"         "fbca04"
label "type:engine"     "Moteur : diff, plan, apply"                  "1d76db"
label "type:driver"     "Driver plateforme × fonctionnalité"          "1d76db"
label "type:ci"         "CI, workflows, hooks"                        "1d76db"
label "type:doc"        "Documentation et ADR"                        "1d76db"
label "feature:ntp"     "NTP"                                         "5319e7"
label "feature:dns"     "DNS"                                         "5319e7"
label "feature:acl"     "ACL d'admin"                                 "5319e7"
label "feature:ports"   "Interfaces inutilisées"                      "5319e7"

milestone() { gh api "repos/{owner}/{repo}/milestones" -f title="$1" -f description="$2" >/dev/null; }
milestone "0 · Socle"         "Accès, dépôts, instructions, skills, hooks, CI, ADR"
milestone "1 · Observer (J1)" "Héritage, quatre fonctionnalités en lecture, plan, drift, apply en lab"
milestone "2 · Corriger"      "NTP et DNS en enforce par PR sur le pilote"
milestone "3 · Élargir (J2)"  "Autres infras en observe, interfaces inutilisées"

issue() { gh issue create --title "$1" --milestone "$2" --label "$3" --body "$4"; }

issue "Demander lab, compte de service en lecture seule et runners" "0 · Socle" "humain" \
"À obtenir avant le freeze du 15 décembre. Vérifier aussi que la lecture SSH reste permise pendant le freeze. Voir ADR 0010."
issue "Relire les ADR 0001 à 0012 et les passer à Accepté" "0 · Socle" "humain,type:doc" \
"Les ADR sortent du cadrage avec le statut Proposé. Relecture d'équipe, corrections par PR."
issue "Déclarer les hooks pour Copilot et activer le pre-commit" "0 · Socle" "humain,type:ci" \
"Voir tools/hooks/README.md. Critère : une commande ssh lancée par un agent est refusée ; un commit contenant une adresse privée est refusé."
issue "Adapter la CI aux runners internes" "0 · Socle" "humain,type:ci" \
"Adapter .github/workflows/ci.yml. Critère : la CI tourne sur une PR et échoue si tools/scan_real_data.py échoue."
issue "Squelette Python du moteur" "0 · Socle" "agent-ok,type:engine" \
"pyproject.toml, arborescence src/netgitops décrite dans AGENTS.md, CLI Typer avec les commandes vides, premier test. Critère : pip install -e '.[dev]', ruff et pytest passent."
issue "Interface de transport et transport fichier" "1 · Observer (J1)" "agent-ok,type:engine" \
"ADR 0005. Critère : un test rejoue une fixture par le transport fichier et obtient la sortie attendue."
issue "Chargement de l'intention et héritage" "1 · Observer (J1)" "agent-ok,type:engine" \
"ADR 0012 et examples/intent/. Critères : le plus proche gagne ; une liste remplace ; un override sans raison ni date de revue est refusé ; netgitops explain indique le nœud d'origine de chaque valeur."
issue "Capturer et anonymiser les fixtures NTP du lab" "1 · Observer (J1)" "humain,feature:ntp" \
"Skill make-fixture. Plusieurs versions d'IOS-XE. Cinq cas : conforme, serveur en trop, serveur manquant, option non modélisée, sortie vide."
issue "NTP : modèle neutre, driver IOS-XE en lecture, commande plan" "1 · Observer (J1)" "agent-ok,feature:ntp,type:driver" \
"Skill add-feature, étapes 1 à 5 sans apply. Critère : netgitops plan sur les fixtures affiche le drift attendu, commandes natives comprises."
issue "Moteur : apply et vérification" "1 · Observer (J1)" "agent-ok,type:engine" \
"Critère : après apply simulé, le plan suivant est vide ; un plan non vide fait échouer la commande. Le test en lab réel est une issue humain séparée."
issue "NTP : lecture en direct puis push sur le lab" "1 · Observer (J1)" "humain,feature:ntp" \
"Marches 2 et 3 du freeze. Noter l'ordre des commandes et les erreurs CLI rencontrées ; en faire des fixtures."
issue "Workflow drift planifié avec une issue par infra" "1 · Observer (J1)" "humain,type:ci" \
"ADR 0002. Vit dans le dépôt d'intention. Critère : un écart ouvre une issue, la mise en conformité la ferme."
issue "DNS, ACL d'admin, interfaces inutilisées : découpage en issues" "1 · Observer (J1)" "agent-ok,type:doc" \
"Agent planner. Une série d'issues par fonctionnalité sur le modèle de NTP. ACL : ADR 0011 d'abord."
issue "Trancher l'ADR 0011 : retour arrière automatique" "2 · Corriger" "humain,adr-requis,feature:acl" \
"Valider en lab le retour arrière temporisé d'IOS-XE et ses prérequis, puis rédiger la décision."
