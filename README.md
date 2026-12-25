# LAB 10 : Sauvegarde et Migration des Bases de Données

## 1. Objectif du TP

Ce laboratoire a pour objectif de pratiquer les techniques de sauvegarde, de restauration, d'exportation, d'importation et de migration des bases de données avec MySQL.

## 2. Environnement de travail

- Système d'exploitation : Windows
- SGBD : MySQL Server 8.0.46
- MySQL Workbench : 8.0.46
- MySQL Shell : 8.0.46
- Langage : SQL

## 3. Travail réalisé

### Étape 1 : Création et peuplement des bases de données
Exportation et importation des bases de données avec mysqldump.

### Étape 2 : Export et import complet
Sauvegarde complète de la base universite_dev et importation dans universite_prod.

### Étape 3 : Export et import partiel
Exportation de la structure et des données de la table ETUDIANT séparément.

### Étape 4 : Sauvegarde parallèle avec MySQL Pump
Utilisation de mysqlpump avec une parallélisation de 4 threads.

### Étape 5 : Export et import CSV
Utilisation de SELECT INTO OUTFILE et LOAD DATA INFILE pour exporter et importer les données de la table INSCRIPTION.

### Étape 6 : MySQL Shell
Installation, connexion au serveur et vérification de la commande de clonage.

### Étape 7 : Migration Wizard
Utilisation de MySQL Workbench Migration Wizard pour transférer les données de universite_dev vers universite_prod.

## 4. Résultats obtenus

- Exportation et importation de fichiers SQL.
- Création du fichier universite_dev_pump.sql.
- Création du fichier inscriptions.csv.
- Création de la table inscriptions_csv.
- Transfert partiel des données avec MySQL Workbench.

### Problèmes rencontrés

- Étape 4 : Importation de mysqlpump non effectuée à cause des instructions CREATE DATABASE et USE présentes dans le fichier.
- Étape 6 : La commande dba.cloneDatabase n'a pas été reconnue par MySQL Shell.
- Étape 7 : 10 tables sur 11 ont été entièrement copiées. Des erreurs ont été rencontrées dans les tables etudiant et inscriptions_csv.

## 5. Organisation du projet

- Codes : contient les commandes SQL et CMD utilisées dans les différentes étapes.
- Resultats : contient les fichiers SQL et CSV générés pendant le laboratoire.

## 6. Conclusion

Ce laboratoire nous a permis de découvrir et de pratiquer plusieurs méthodes de sauvegarde, de restauration et de migration des bases de données MySQL, ainsi que d'utiliser les outils mysqldump, mysqlpump, MySQL Shell et MySQL Workbench.
