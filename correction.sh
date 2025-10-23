#!/bin/bash
# ============================================================
# Script de correction / solution guidée du TP Linux
# ============================================================

# --- Préparation du dossier de travail ---
tar -xzf ressources_tp_linux.tar.gz -C ~/
cd ~/ressources_tp_linux

# ============================================================
#  Exercice 1 — Recherche et filtrage
# ============================================================

# Rechercher tous les fichiers contenant le mot 'service'
grep -ril "service" . > fichiers_trouves.txt

# Trouver les fichiers modifiés avant une certaine date
find . -type f -not -newermt "2025-08-18" > anciens_logs.txt

# Rechercher les utilisateurs présents dans les fichiers
> occurrences_utilisateurs.txt
while read -r user; do
  count=$(grep -rio "$user" . | wc -l)
  echo "$user : $count occurrences" >> occurrences_utilisateurs.txt
done < utilisateurs.txt

# ============================================================
#  Exercice 2 — Analyse CSV / texte
# ============================================================

# Trouver les administrateurs dans equipe.csv
grep -i "admin" equipe.csv > admin_users.txt

# Compter le nombre de personnes par rôle
cut -d',' -f3 equipe.csv | tail -n +2 | sort | uniq -c > roles_count.txt

# Exemple d'attribution utilisateurs/groupes
paste -d':' groupes.txt utilisateurs.txt > attributions.txt


# ============================================================
#  Exercice 3 — Analyse des logs
# ============================================================
cat log.txt web.log | sort > all_logs_sorted.txt

grep -i "erreur" all_logs_sorted.txt | uniq -c > anomalies_logs.txt

# ============================================================
# Exercice 4 — Scripts d’automatisation
# ============================================================

# --- Script 1 : find_service_files.sh ---
# fichier find_service_files.sh
#---
#!/bin/bash
# Recherche tous les fichiers contenant le mot 'service'
grep -ril "service" . > service_files.list
echo "Fichiers trouvés : $(wc -l < service_files.list)"
#---
chmod +x find_service_files.sh

# --- Script 2 : report_team.sh ---
# fichier report_team.sh
#---
#!/bin/bash
# Génère un rapport sur l'équipe à partir de equipe.csv
echo "Rapport d'équipe" > team_report.txt
echo "================" >> team_report.txt
cut -d',' -f3 equipe.csv | tail -n +2 | sort | uniq -c >> team_report.txt
#---
chmod +x report_team.sh

# --- Script 3 : backup_txts.sh ---
# fichier backup_txts.sh
#---
#!/bin/bash
# Sauvegarde des fichiers .txt dans un dossier horodaté
mkdir -p backup_$(date +%Y%m%d_%H%M)
cp *.txt backup_$(date +%Y%m%d_%H%M)/
echo "Sauvegarde effectuée."
#---
chmod +x backup_txts.sh

# ============================================================
#  Exercice 6 — Processus / Signaux
# ============================================================

# fichier fake_service.sh
#---
#!/bin/bash
# Simule un service qui écrit dans un log toutes les 5 secondes
while true; do
  echo "[\$(date '+%H:%M:%S')] Service en cours d'exécution" >> fake_service.log
  sleep 5
done
#---
chmod +x fake_service.sh

# Lancer le service en arrière-plan
./fake_service.sh &

# Lister les processus bash pour retrouver le PID
ps -ef | grep fake_service.sh

# Suspendre le processus (exemple : kill -s STOP <PID>)
# Reprendre le processus (exemple : kill -s CONT <PID>)
# Terminer proprement (exemple : kill -s TERM <PID>)
# Forcer la fin si besoin (kill -s KILL <PID>)

# ============================================================
#  Exercice 7 — Réseau
# ============================================================

cat reseau.conf > reseau_verif.txt

echo "IP : $(grep IP reseau.conf | cut -d'=' -f2)" >> reseau_verif.txt
echo "Passerelle : $(grep Gateway reseau.conf | cut -d'=' -f2)" >> reseau_verif.txt
echo "DNS : $(grep DNS reseau.conf | cut -d'=' -f2)" >> reseau_verif.txt


# ============================================================
#  Exercice Bonus — Audit de configuration
# ============================================================

grep -E 'PasswordAuthentication=yes|PermitRootLogin=yes' ssh.conf > issues_config.txt

echo "Propositions d'améliorations :" > propositions_config.txt
echo "- Désactiver l'authentification par mot de passe (PasswordAuthentication=no)" >> propositions_config.txt
echo "- Limiter l'accès SSH à certains utilisateurs via AllowUsers" >> propositions_config.txt

echo "- Ajouter un deuxième DNS pour redondance" >> propositions_config.txt