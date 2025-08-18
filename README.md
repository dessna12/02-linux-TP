# 🐧 Linux : Recherche, Scripts et Réseau

## 🎯 Objectif
Ce TP permet de pratiquer les notions vues en cours :
- Recherche avancée de fichiers
- Analyse de contenu
- Scripts simples : variables, boucles, conditions, paramètres
- Notions réseau : ping, curl, wget, IP locale
- Transfert de fichiers via SSH/SFTP

---

## 🔎 Exercice 1 : Recherche de fichiers récents
1. Depuis votre répertoire personnel, créez un dossier `projet_test` et quelques fichiers texte dedans.

2. Écrivez un script bash qui affiche tous les fichiers `.txt` modifiés dans les dernières 12 heures.

3. Le script doit accepter un paramètre pour le nombre d’heures (ex. $1).

---

## 📈 Exercice 2 : Analyse de contenu
Décompressez l’archive `ressources_formateur.tar.gz` fournie par le formateur.

Écrivez un script bash qui :

- Parcourt tous les fichiers du dossier décompressé

- Recherche le mot `service` dans tous les fichiers

- Compte combien de fichiers contiennent ce mot

- Enregistre le résultat dans `service_report.txt`


---

## 🌐 Exercice 3 : Réseau 
1. Pinger example.org et afficher le temps moyen de réponse.

2. Utilisez curl ou wget pour récupérer la page d’accueil de example.org.

3. Trouvez l’adresse IP locale de votre machine (ip a ou ifconfig).

---

## 🔑 Exercice 4 : Transfert de fichiers 
1. Choisissez un fichier dans votre dossier `projet_test`.

2. Connectez-vous au serveur SSH d’un camarade et copiez le fichier via SFTP.

3. Vérifiez sur le serveur distant que le fichier a bien été transféré.

## ✨ Bonus : Script combiné

Écrivez un script bash qui :

- Recherche les fichiers .txt récents dans un dossier donné

- Compte combien contiennent un mot clé passé en paramètre

- Affiche les résultats et les sauvegarde dans un fichier nommé resultats.txt

