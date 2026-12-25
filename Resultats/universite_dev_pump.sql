-- Dump created by MySQL pump utility, version: 8.0.46, Win64 (x86_64)
-- Dump start time: Fri Dec 25 15:54:42 2026
-- Server version: 8.0.46

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE;
SET SQL_MODE="NO_AUTO_VALUE_ON_ZERO";
SET @@SESSION.SQL_LOG_BIN= 0;
SET @OLD_TIME_ZONE=@@TIME_ZONE;
SET TIME_ZONE='+00:00';
SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT;
SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS;
SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION;
SET NAMES utf8mb4;
CREATE DATABASE /*!32312 IF NOT EXISTS*/ `universite_dev` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
CREATE TABLE `universite_dev`.`clients_lab7` (
`id` int NOT NULL,
`dernier_achat` datetime DEFAULT NULL,
PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci
;
CREATE TABLE `universite_dev`.`commandes_erreurs_lab7` (
`id` int NOT NULL AUTO_INCREMENT,
`id_client` int DEFAULT NULL,
`date_commande` datetime DEFAULT NULL,
PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci
;
CREATE TABLE `universite_dev`.`commandes_lab7` (
`id` int NOT NULL AUTO_INCREMENT,
`id_client` int DEFAULT NULL,
`montant` decimal(10,2) DEFAULT NULL,
PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci
;
CREATE TABLE `universite_dev`.`comptes_lab7` (
`id_compte` int NOT NULL,
`solde` decimal(10,2) DEFAULT NULL,
PRIMARY KEY (`id_compte`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci
;
INSERT INTO `universite_dev`.`clients_lab7` VALUES (1,"2026-12-24 16:00:24");
INSERT INTO `universite_dev`.`commandes_erreurs_lab7` VALUES (1,1,"2026-12-24 16:00:24");
CREATE TABLE `universite_dev`.`cours` (
`id` int NOT NULL AUTO_INCREMENT,
`titre` varchar(100) NOT NULL,
`code` varchar(10) NOT NULL,
`credits` int NOT NULL,
PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci
;
INSERT INTO `universite_dev`.`commandes_lab7` VALUES (1,1,500.00);
CREATE TABLE `universite_dev`.`enseignement` (
`cours_id` int NOT NULL,
`professeur_id` int NOT NULL,
`annee` int DEFAULT NULL,
PRIMARY KEY (`cours_id`,`professeur_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci
;
INSERT INTO `universite_dev`.`comptes_lab7` VALUES (1,900.00),(2,600.00);
CREATE TABLE `universite_dev`.`etudiant` (
`id` int NOT NULL AUTO_INCREMENT,
`nom` varchar(100) NOT NULL,
`email` varchar(100) NOT NULL,
PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci
;
CREATE TABLE `universite_dev`.`inscription` (
`etudiant_id` int NOT NULL,
`cours_id` int NOT NULL,
`note` decimal(3,1) DEFAULT NULL,
PRIMARY KEY (`etudiant_id`,`cours_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci
;
INSERT INTO `universite_dev`.`cours` VALUES (1,"Bases de Données","DB101",5),(2,"Algèbre Linéaire","MATH201",4);
CREATE TABLE `universite_dev`.`professeur` (
`id` int NOT NULL AUTO_INCREMENT,
`nom` varchar(100) NOT NULL,
`email` varchar(100) NOT NULL,
`departement` varchar(50) NOT NULL,
PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci
;
CREATE TABLE `universite_dev`.`stock_lab7` (
`id_produit` int NOT NULL,
`quantite` int DEFAULT NULL,
PRIMARY KEY (`id_produit`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci
;
DROP VIEW IF EXISTS `universite_dev`.`vue_etudiant_cours`;
CREATE VIEW `universite_dev`.`vue_etudiant_cours` AS SELECT
 1 AS `id`,
 1 AS `nom`,
 1 AS `email`,
 1 AS `nombre_cours`;
DROP VIEW IF EXISTS `universite_dev`.`vue_notes_moyennes`;
CREATE VIEW `universite_dev`.`vue_notes_moyennes` AS SELECT
 1 AS `nom`,
 1 AS `moyenne`;
INSERT INTO `universite_dev`.`etudiant` VALUES (1,"Alice Martin","alice@univ.fr"),(2,"Bob Dupont","bob@univ.fr"),(3,"Charlie Leroy","charlie@univ.fr");
USE `universite_dev`;
USE `universite_dev`;
ALTER TABLE `universite_dev`.`enseignement` ADD KEY `professeur_id` (`professeur_id`);
ALTER TABLE `universite_dev`.`cours` ADD UNIQUE KEY `code` (`code`);
ALTER TABLE `universite_dev`.`cours` ADD KEY `idx_cours_code` (`code`);
ALTER TABLE `universite_dev`.`enseignement` ADD CONSTRAINT `enseignement_ibfk_1` FOREIGN KEY (`cours_id`) REFERENCES `cours` (`id`);
ALTER TABLE `universite_dev`.`enseignement` ADD CONSTRAINT `enseignement_ibfk_2` FOREIGN KEY (`professeur_id`) REFERENCES `professeur` (`id`);
INSERT INTO `universite_dev`.`stock_lab7` VALUES (10,19);
INSERT INTO `universite_dev`.`professeur` VALUES (1,"Prof. Smith","smith@univ.fr","Informatique"),(2,"Prof. Jones","jones@univ.fr","Mathématiques");
USE `universite_dev`;
ALTER TABLE `universite_dev`.`inscription` ADD KEY `idx_inscription_etudiant` (`etudiant_id`);
USE `universite_dev`;
ALTER TABLE `universite_dev`.`inscription` ADD KEY `idx_inscription_cours` (`cours_id`);
ALTER TABLE `universite_dev`.`inscription` ADD CONSTRAINT `inscription_ibfk_1` FOREIGN KEY (`etudiant_id`) REFERENCES `etudiant` (`id`);
ALTER TABLE `universite_dev`.`etudiant` ADD UNIQUE KEY `email` (`email`);
ALTER TABLE `universite_dev`.`inscription` ADD CONSTRAINT `inscription_ibfk_2` FOREIGN KEY (`cours_id`) REFERENCES `cours` (`id`);
DROP VIEW IF EXISTS `universite_dev`.`vue_etudiant_cours`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `universite_dev`.`vue_etudiant_cours` AS select `e`.`id` AS `id`,`e`.`nom` AS `nom`,`e`.`email` AS `email`,count(`i`.`cours_id`) AS `nombre_cours` from (`universite_dev`.`etudiant` `e` left join `universite_dev`.`inscription` `i` on((`e`.`id` = `i`.`etudiant_id`))) group by `e`.`id`,`e`.`nom`,`e`.`email`;
USE `universite_dev`;
ALTER TABLE `universite_dev`.`professeur` ADD UNIQUE KEY `email` (`email`);
DROP VIEW IF EXISTS `universite_dev`.`vue_notes_moyennes`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `universite_dev`.`vue_notes_moyennes` AS select `e`.`nom` AS `nom`,avg(`i`.`note`) AS `moyenne` from (`universite_dev`.`etudiant` `e` join `universite_dev`.`inscription` `i` on((`e`.`id` = `i`.`etudiant_id`))) group by `e`.`nom`;
SET TIME_ZONE=@OLD_TIME_ZONE;
SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT;
SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS;
SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
SET SQL_MODE=@OLD_SQL_MODE;
-- Dump end time: Fri Dec 25 15:54:42 2026
