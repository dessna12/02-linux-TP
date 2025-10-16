# 🐧 Linux Jour 2 : Recherche, Scripts et Processus

## 🎯Objectif 

Exploiter et analyser les fichiers fournis pour extraire des informations, produire des rapports, vérifier la configuration, manipuler des données et écrire plusieurs scripts d’automatisation. 


## 🔍 Exercice 1 — Recherche et filtrage (fichiers)

1. Parcourez l’arborescence fournie et identifiez tous les fichiers contenant le mot service.

2. Produisez une liste de tous les fichiers modifiés avant le 2025-08-18.

3. Cherchez dans les fichiers tous les noms d’utilisateurs présents dans utilisateurs.txt et produisez un rapport `occurrences_utilisateurs.txt` indiquant, pour chaque utilisateur, dans quels fichiers il apparaît et combien de fois.

## 🌿 Exercice 2 — Analyse de données CSV / texte

1. Faites la liste des administrateurs à partir de `equipe.csv`

2. À partir de equipe.csv, calculez le nombre de personnes par rôle (Admin, User, Moderator, etc.).

3. À partir de groupes.txt et utilisateurs.txt, proposez une attribution hypothétique d’utilisateurs à groupes (au moins une proposition par groupe) et sauvegardez-la dans attributions.txt.


## 🧾 Exercice 3 — Analyse des logs

1. Regroupez et triez chronologiquement toutes les entrées de log.txt et web.log dans un fichier all_logs_sorted.txt.

3. Identifiez les périodes où des erreurs se répètent (au moins 2 occurrences dans un intervalle de 10 minutes) et produisez anomalies_logs.txt listant la période et les messages concernés.

## 🛠️ Exercice 4 — Scripts d’automatisation

Vous allez devoir écrire les scripts suivants : 

- `find_service_files.sh` : script qui recherche tous les fichiers contenant le mot service, affiche le nombre total et écrit la liste dans `service_files.list`.

- `report_team.sh` : script qui utilise equipe.csv pour générer un rapport sommaire (par rôle : nombre et âges moyens) dans `team_report.txt`.

- `backup_txts.sh` : script qui copie tous les .txt du dossier fourni vers un sous-dossier backup/ horodaté (backup_YYYYMMDD_HHMM).

Chaque script doit être exécutable et inclure un bref commentaire d’usage en entête.

## 🔁 Exercice 5 — Processus / Signaux (mise en situation)

1. Simulez un service qui écrit dans un log toutes les 5 secondes (fournir un script minimal). Lancez‑le en arrière‑plan et notez son PID.

2. Interrompez temporairement ce service (suspendre) puis reprenez‑le ; documentez les commandes et l’état avant/après.

3. Envoyez un signal pour demander un arrêt propre, puis un signal pour forcer l’arrêt et expliquez la différence dans signals_report.txt.

Livrable : traces de commandes, signals_report.txt.

## ✨ BONUS — Vérification et audit de configuration

1. Inspectez reseau.conf et ssh.conf. Listez dans issues_config.txt toutes les valeurs qui posent potentiellement problème en production (commenter pourquoi).

2. Proposez et notez dans propositions_config.txt au moins deux améliorations de sécurité ou de robustesse (justifiez brièvement).