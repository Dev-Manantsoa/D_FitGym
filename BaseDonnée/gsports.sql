-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1:3306
-- Généré le : sam. 13 sep. 2025 à 09:33
-- Version du serveur : 5.7.36
-- Version de PHP : 7.4.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `admintest`
--
CREATE DATABASE IF NOT EXISTS `admintest` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `admintest`;

-- --------------------------------------------------------

--
-- Structure de la table `admin`
--

DROP TABLE IF EXISTS `admin`;
CREATE TABLE IF NOT EXISTS `admin` (
  `id` int(2) UNSIGNED ZEROFILL NOT NULL AUTO_INCREMENT,
  `Admin` varchar(25) NOT NULL,
  `Password` int(4) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;

--
-- Déchargement des données de la table `admin`
--

INSERT INTO `admin` (`id`, `Admin`, `Password`) VALUES
(01, 'Dev', 1234);
--
-- Base de données : `formulaire`
--
CREATE DATABASE IF NOT EXISTS `formulaire` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `formulaire`;

-- --------------------------------------------------------

--
-- Structure de la table `client`
--

DROP TABLE IF EXISTS `client`;
CREATE TABLE IF NOT EXISTS `client` (
  `id` int(3) UNSIGNED ZEROFILL NOT NULL AUTO_INCREMENT,
  `Nom` varchar(20) NOT NULL,
  `Prenom` varchar(15) NOT NULL,
  `Age` int(11) NOT NULL,
  `Inscription` date NOT NULL,
  `Photo` longblob NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=116 DEFAULT CHARSET=utf8;

--
-- Déchargement des données de la table `client`
--

INSERT INTO `client` (`id`, `Nom`, `Prenom`, `Age`, `Inscription`, `Photo`) VALUES
(097, 'Mr', 'Tahiana', 22, '2024-11-17', 0x636f6d6d656e74732d322e6a7067),
(099, 'Yael', 'Hasina', 70, '2024-12-15', 0x7465616d2d362e6a7067),
(100, 'Dev ', 'Manantsoa', 20, '2024-11-30', 0x74657374696d6f6e69616c732d352e6a7067),
(101, 'Tolotra', 'Niaina', 23, '2024-11-25', 0x74657374696d6f6e69616c732d322e6a7067),
(107, 'Ranto', 'Xavi', 22, '2024-12-28', 0x73656e696f722d6d616e2d77656172696e672d77686974652d666163652d6d61736b2d636f7669642d31392d63616d706169676e2d776974682d64657369676e2d73706163652e6a706567),
(108, 'Kim', 'Eduard', 23, '2024-12-07', 0x70726f66696c2e6a7067),
(112, ' Romy', 'jojo', 23, '2024-11-22', 0x74657374696d6f6e69616c2d312e6a7067),
(113, ' Helas', 'Tomy', 22, '2024-11-20', 0x7465616d2d312e6a7067),
(114, ' Edmon', 'Ricka', 11, '2024-11-14', 0x74657374696d6f6e69616c2d332e6a7067),
(115, ' Feno', 'Soa', 21, '2024-12-05', 0x74657374696d6f6e69616c2d342e6a7067);
--
-- Base de données : `gconger`
--
CREATE DATABASE IF NOT EXISTS `gconger` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `gconger`;

-- --------------------------------------------------------

--
-- Structure de la table `conger`
--

DROP TABLE IF EXISTS `conger`;
CREATE TABLE IF NOT EXISTS `conger` (
  `idC` int(2) UNSIGNED ZEROFILL NOT NULL AUTO_INCREMENT,
  `DateDemande` date NOT NULL,
  `DateDebut` date NOT NULL,
  `Datefin` date NOT NULL,
  `Raison` varchar(50) NOT NULL,
  `Matricule` int(3) UNSIGNED ZEROFILL NOT NULL,
  `Duree` int(2) NOT NULL,
  PRIMARY KEY (`idC`),
  KEY `Matricule` (`Matricule`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8;

--
-- Déchargement des données de la table `conger`
--

INSERT INTO `conger` (`idC`, `DateDemande`, `DateDebut`, `Datefin`, `Raison`, `Matricule`, `Duree`) VALUES
(12, '2025-01-19', '2025-01-22', '2025-01-26', 'Voyage', 009, 4),
(13, '2025-03-05', '2025-03-26', '2025-04-02', 'Nandevina', 009, 7);

-- --------------------------------------------------------

--
-- Structure de la table `employer`
--

DROP TABLE IF EXISTS `employer`;
CREATE TABLE IF NOT EXISTS `employer` (
  `Matricule` int(3) UNSIGNED ZEROFILL NOT NULL AUTO_INCREMENT,
  `Nom` varchar(25) NOT NULL,
  `Prenom` varchar(15) NOT NULL,
  `CIN` varchar(12) NOT NULL,
  `Solde` int(2) NOT NULL,
  `idP` int(2) UNSIGNED ZEROFILL NOT NULL,
  `Sexe` enum('Masculin','Feminin') NOT NULL,
  PRIMARY KEY (`Matricule`),
  KEY `idP` (`idP`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8;

--
-- Déchargement des données de la table `employer`
--

INSERT INTO `employer` (`Matricule`, `Nom`, `Prenom`, `CIN`, `Solde`, `idP`, `Sexe`) VALUES
(003, 'Dev', 'Manantsoa', '101251145687', 20, 06, 'Masculin'),
(004, 'Andriniana', 'Luca', '101252356847', 20, 06, 'Feminin'),
(005, 'Rakoto', 'Paul', '101252356847', 20, 09, 'Masculin'),
(006, 'Fitiavana', 'Antsa', '101251125879', 20, 05, 'Feminin'),
(007, 'Tolotra', 'Niaina', '101251123678', 20, 08, 'Masculin'),
(009, 'Mirindra', 'Tiana', '101251236985', 9, 10, 'Masculin'),
(010, 'Henitsoa', 'Lala', '101254897', 20, 09, 'Masculin');

-- --------------------------------------------------------

--
-- Structure de la table `poste`
--

DROP TABLE IF EXISTS `poste`;
CREATE TABLE IF NOT EXISTS `poste` (
  `idP` int(2) UNSIGNED ZEROFILL NOT NULL AUTO_INCREMENT,
  `Poste` varchar(20) NOT NULL,
  PRIMARY KEY (`idP`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8;

--
-- Déchargement des données de la table `poste`
--

INSERT INTO `poste` (`idP`, `Poste`) VALUES
(01, 'Infirmier(re)'),
(05, 'Informaticien(e)'),
(06, 'Gardien'),
(07, 'SÃ©cretaire'),
(08, 'Garde'),
(09, 'Vendeur'),
(10, 'Resource Humaine'),
(11, 'Docteur');

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `conger`
--
ALTER TABLE `conger`
  ADD CONSTRAINT `conger_ibfk_1` FOREIGN KEY (`Matricule`) REFERENCES `employer` (`Matricule`);

--
-- Contraintes pour la table `employer`
--
ALTER TABLE `employer`
  ADD CONSTRAINT `employer_ibfk_1` FOREIGN KEY (`idP`) REFERENCES `poste` (`idP`);
--
-- Base de données : `gestion_conge`
--
CREATE DATABASE IF NOT EXISTS `gestion_conge` DEFAULT CHARACTER SET utf8 COLLATE utf8_general_ci;
USE `gestion_conge`;

-- --------------------------------------------------------

--
-- Structure de la table `conge`
--

DROP TABLE IF EXISTS `conge`;
CREATE TABLE IF NOT EXISTS `conge` (
  `idC` int(11) NOT NULL AUTO_INCREMENT,
  `DureeC` int(2) NOT NULL,
  `DateD` date NOT NULL,
  `DateF` date NOT NULL,
  `MotifC` varchar(30) NOT NULL,
  `Etat` varchar(30) NOT NULL,
  `idE` int(11) NOT NULL,
  PRIMARY KEY (`idC`),
  KEY `idE` (`idE`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8;

--
-- Déchargement des données de la table `conge`
--

INSERT INTO `conge` (`idC`, `DureeC`, `DateD`, `DateF`, `MotifC`, `Etat`, `idE`) VALUES
(5, 12, '2025-02-01', '2025-02-13', 'Vavaka', 'EN ATTENTE', 2),
(6, 15, '2025-01-31', '2025-02-15', 'Maladie', 'EN ATTENTE', 12);

-- --------------------------------------------------------

--
-- Structure de la table `departement`
--

DROP TABLE IF EXISTS `departement`;
CREATE TABLE IF NOT EXISTS `departement` (
  `idD` int(11) NOT NULL AUTO_INCREMENT,
  `IntituleD` varchar(30) NOT NULL,
  PRIMARY KEY (`idD`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8;

--
-- Déchargement des données de la table `departement`
--

INSERT INTO `departement` (`idD`, `IntituleD`) VALUES
(1, 'Informatique'),
(2, 'Ressources Humaines'),
(3, 'Informatique'),
(4, 'Ressources Humaines'),
(5, 'Marketing'),
(6, 'Finance'),
(7, 'Production'),
(8, 'Recherche et D?veloppement'),
(9, 'Logistique'),
(10, 'Ventes'),
(11, 'Support Client'),
(12, 'Direction G?n?rale');

-- --------------------------------------------------------

--
-- Structure de la table `employe`
--

DROP TABLE IF EXISTS `employe`;
CREATE TABLE IF NOT EXISTS `employe` (
  `idE` int(11) NOT NULL AUTO_INCREMENT,
  `NomE` varchar(30) NOT NULL,
  `PrenomE` varchar(30) NOT NULL,
  `AdrE` varchar(30) NOT NULL,
  `TelE` varchar(14) NOT NULL,
  `DateE` date NOT NULL,
  `idP` int(11) NOT NULL,
  PRIMARY KEY (`idE`),
  KEY `idP` (`idP`)
) ENGINE=InnoDB AUTO_INCREMENT=53 DEFAULT CHARSET=utf8;

--
-- Déchargement des données de la table `employe`
--

INSERT INTO `employe` (`idE`, `NomE`, `PrenomE`, `AdrE`, `TelE`, `DateE`, `idP`) VALUES
(3, 'Adam', 'Peter', '123 Main St', '032 62 466 44', '2025-02-13', 1),
(4, 'John', 'Doe', '456 Oak Ave', '032 63 477 55', '2025-03-14', 2),
(5, 'Jane', 'Smith', '789 Pine Ln', '032 64 488 66', '2025-04-15', 3),
(6, 'Emily', 'Jones', '321 Maple Dr', '032 65 499 77', '2025-05-16', 4),
(7, 'Michael', 'Brown', '654 Elm St', '032 66 500 88', '2025-06-17', 5),
(8, 'Sarah', 'Davis', '987 Birch Rd', '032 67 511 99', '2025-07-18', 6),
(9, 'David', 'Wilson', '112 Cedar St', '032 68 522 00', '2025-08-19', 7),
(10, 'Laura', 'Clark', '334 Spruce Ln', '032 69 533 11', '2025-09-20', 8),
(11, 'Chris', 'Miller', '556 Ash Ave', '032 70 544 22', '2025-10-21', 9),
(12, 'Anna', 'Lee', '778 Fir St', '032 71 555 33', '2025-11-22', 10),
(13, 'James', 'Taylor', '992 Palm Dr', '032 72 566 44', '2025-12-23', 1),
(14, 'Linda', 'Anderson', '115 Willow St', '032 73 577 55', '2025-01-24', 2),
(15, 'Robert', 'Thomas', '223 Poplar Ave', '032 74 588 66', '2025-02-25', 3),
(16, 'Patricia', 'Jackson', '334 Cherry Ln', '032 75 599 77', '2025-03-26', 4),
(17, 'Daniel', 'White', '445 Redwood Rd', '032 76 611 88', '2025-04-27', 5),
(18, 'Barbara', 'Harris', '556 Pine St', '032 77 622 99', '2025-05-28', 6),
(19, 'William', 'Martin', '667 Birch Dr', '032 78 633 00', '2025-06-29', 7),
(20, 'Elizabeth', 'Thompson', '778 Cedar Ave', '032 79 644 11', '2025-07-30', 8),
(21, 'Matthew', 'Garcia', '889 Maple Rd', '032 80 655 22', '2025-08-31', 9),
(22, 'Jessica', 'Martinez', '990 Oak St', '032 81 666 33', '2025-09-01', 10),
(23, 'Joshua', 'Robinson', '101 Spruce Ln', '032 82 677 44', '2025-10-02', 1),
(24, 'Susan', 'Clark', '202 Fir Ave', '032 83 688 55', '2025-11-03', 2),
(25, 'Nicholas', 'Rodriguez', '303 Elm St', '032 84 699 66', '2025-12-04', 3),
(26, 'Karen', 'Lewis', '404 Palm Dr', '032 85 711 77', '2026-01-05', 4),
(27, 'Brandon', 'Lee', '505 Willow Ln', '032 86 722 88', '2026-02-06', 5),
(28, 'Mary', 'Walker', '606 Poplar St', '032 87 733 99', '2026-03-07', 6),
(29, 'Steven', 'Hall', '707 Cherry Ave', '032 88 744 00', '2026-04-08', 7),
(30, 'Linda', 'Allen', '808 Redwood Dr', '032 89 755 11', '2026-05-09', 8),
(31, 'Paul', 'Young', '909 Pine Ln', '032 90 766 22', '2026-06-10', 9),
(32, 'Kevin', 'Hernandez', '110 Elm Rd', '032 91 777 33', '2026-07-11', 10),
(33, 'Nancy', 'King', '221 Cedar St', '032 92 788 44', '2026-08-12', 1),
(34, 'George', 'Wright', '332 Oak Ave', '032 93 799 55', '2026-09-13', 2),
(35, 'Dorothy', 'Lopez', '443 Spruce Dr', '032 94 811 66', '2026-10-14', 3),
(36, 'Kenneth', 'Hill', '554 Fir Ln', '032 95 822 77', '2026-11-15', 4),
(37, 'Deborah', 'Scott', '665 Maple St', '032 96 833 88', '2026-12-16', 5),
(38, 'Edward', 'Green', '776 Palm Dr', '032 97 844 99', '2027-01-17', 6),
(39, 'Karen', 'Adams', '887 Willow Ave', '032 98 855 00', '2027-02-18', 7),
(40, 'Brian', 'Baker', '998 Poplar Rd', '032 99 866 11', '2027-03-19', 8),
(41, 'Laura', 'Gonzalez', '109 Cherry St', '033 00 877 22', '2027-04-20', 9),
(42, 'Jeffrey', 'Nelson', '210 Redwood Ave', '033 01 888 33', '2027-05-21', 10),
(43, 'Helen', 'Carter', '321 Pine Dr', '033 02 899 44', '2027-06-22', 1),
(44, 'Frank', 'Mitchell', '432 Elm Ln', '033 03 911 55', '2027-07-23', 2),
(45, 'Kimberly', 'Perez', '543 Cedar St', '033 04 922 66', '2027-08-24', 3),
(46, 'Alice', 'Roberts', '654 Oak Dr', '033 05 933 77', '2027-09-25', 4),
(47, 'Ronald', 'Turner', '765 Spruce St', '033 06 944 88', '2027-10-26', 5),
(48, 'Margaret', 'Phillips', '876 Fir Ave', '033 07 955 99', '2027-11-27', 6),
(49, 'Anthony', 'Campbell', '987 Maple Ln', '033 08 966 00', '2027-12-28', 7),
(50, 'Cynthia', 'Parker', '109 Pine St', '033 09 977 11', '2028-01-29', 8),
(51, 'Timothy', 'Evans', '210 Elm Ave', '033 10 988 22', '0000-00-00', 9),
(52, 'Dev', 'Manantsoa', 'Nanisana', '0348875616', '2025-03-26', 13);

-- --------------------------------------------------------

--
-- Structure de la table `poste`
--

DROP TABLE IF EXISTS `poste`;
CREATE TABLE IF NOT EXISTS `poste` (
  `idP` int(11) NOT NULL AUTO_INCREMENT,
  `IntituleP` varchar(30) NOT NULL,
  `idD` int(11) NOT NULL,
  PRIMARY KEY (`idP`),
  KEY `idD` (`idD`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8;

--
-- Déchargement des données de la table `poste`
--

INSERT INTO `poste` (`idP`, `IntituleP`, `idD`) VALUES
(2, 'Secr?taire', 1),
(3, 'Assistant Administratif', 2),
(4, 'Responsable RH', 3),
(5, 'Chef de Projet', 4),
(6, 'D?veloppeur', 5),
(7, 'Analyste', 6),
(8, 'Comptable', 7),
(9, 'Directeur', 8),
(10, 'Technicien', 9),
(11, 'Support IT', 10),
(12, 'Commercial', 1),
(13, 'Marketing', 2),
(14, 'Logistique', 3),
(15, 'Gestionnaire de Paie', 4),
(16, 'Architecte', 5),
(17, 'Ing?nieur', 6),
(18, 'Designer', 7),
(19, 'Consultant', 8),
(20, 'R?dacteur', 9),
(21, 'Contr?leur de Gestion', 10);
--
-- Base de données : `gestion_stock`
--
CREATE DATABASE IF NOT EXISTS `gestion_stock` DEFAULT CHARACTER SET utf8 COLLATE utf8_general_ci;
USE `gestion_stock`;

-- --------------------------------------------------------

--
-- Structure de la table `article`
--

DROP TABLE IF EXISTS `article`;
CREATE TABLE IF NOT EXISTS `article` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nom_article` varchar(50) NOT NULL,
  `id_categorie` int(11) NOT NULL,
  `quantite` int(11) NOT NULL,
  `prix_unitaire` int(11) NOT NULL,
  `date_fabrication` datetime NOT NULL,
  `date_expiration` datetime NOT NULL,
  `images` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `id_categorie` (`id_categorie`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `article`
--

INSERT INTO `article` (`id`, `nom_article`, `id_categorie`, `quantite`, `prix_unitaire`, `date_fabrication`, `date_expiration`, `images`) VALUES
(1, 'HP', 1, 891, 200000, '2022-09-15 22:32:00', '2022-09-18 19:36:00', NULL),
(2, 'Imprimante scanner', 2, 1, 50000, '2022-09-09 20:41:00', '2022-10-02 19:47:00', NULL),
(3, 'Cable VGA', 3, 65, 1500, '2022-09-18 18:55:00', '2022-09-16 18:57:00', NULL),
(4, 'souris', 3, 105, 6000, '2022-09-16 19:58:00', '2022-09-16 19:02:00', NULL),
(5, 'Ecouteur', 3, 3, 1000, '2022-09-23 00:26:00', '2022-09-23 20:33:00', NULL),
(6, 'Chargeur', 3, 35, 500, '2022-09-23 22:27:00', '2022-09-23 01:27:00', NULL),
(7, 'HP 15', 1, 7, 7888, '2023-03-04 18:13:00', '2023-03-04 18:13:00', NULL),
(8, 'Télécommande', 3, 10, 1000, '2023-03-03 18:35:00', '2023-04-09 18:35:00', '../public/images/WhatsApp Image 2023-01-23 at 12.57.19.jpeg');

-- --------------------------------------------------------

--
-- Structure de la table `categorie_article`
--

DROP TABLE IF EXISTS `categorie_article`;
CREATE TABLE IF NOT EXISTS `categorie_article` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `libelle_categorie` varchar(60) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `categorie_article`
--

INSERT INTO `categorie_article` (`id`, `libelle_categorie`) VALUES
(1, 'Ordinateur'),
(2, 'Imprimante'),
(3, 'Accessoire');

-- --------------------------------------------------------

--
-- Structure de la table `client`
--

DROP TABLE IF EXISTS `client`;
CREATE TABLE IF NOT EXISTS `client` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nom` varchar(30) NOT NULL,
  `prenom` varchar(30) NOT NULL,
  `telephone` varchar(30) NOT NULL,
  `adresse` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `client`
--

INSERT INTO `client` (`id`, `nom`, `prenom`, `telephone`, `adresse`) VALUES
(1, 'Adamou', 'Abdoul Razak', '+22798960382', 'Tahoua Niger'),
(2, 'Maiga', 'Abdoul rachid Amadou', '+22758907514', '45 rue saint pallais');

-- --------------------------------------------------------

--
-- Structure de la table `commande`
--

DROP TABLE IF EXISTS `commande`;
CREATE TABLE IF NOT EXISTS `commande` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_article` int(11) NOT NULL,
  `id_fournisseur` int(11) NOT NULL,
  `quantite` int(11) NOT NULL,
  `prix` int(11) NOT NULL,
  `date_commande` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `id_article` (`id_article`),
  KEY `id_fournisseur` (`id_fournisseur`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `commande`
--

INSERT INTO `commande` (`id`, `id_article`, `id_fournisseur`, `quantite`, `prix`, `date_commande`) VALUES
(1, 2, 2, 4, 200000, '2022-09-23 17:54:48'),
(2, 4, 1, 5, 30000, '2022-09-23 17:56:45'),
(3, 1, 2, 12, 2400000, '2022-09-23 19:23:07'),
(4, 4, 2, 56, 336000, '2022-09-24 10:23:22'),
(5, 1, 1, 444, 88800000, '2025-01-24 05:13:19'),
(6, 1, 1, 444, 88800000, '2025-01-24 05:13:19');

-- --------------------------------------------------------

--
-- Structure de la table `contact`
--

DROP TABLE IF EXISTS `contact`;
CREATE TABLE IF NOT EXISTS `contact` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nom` varchar(2) NOT NULL,
  `prenom` varchar(3) NOT NULL,
  `email` varchar(4) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Structure de la table `fournisseur`
--

DROP TABLE IF EXISTS `fournisseur`;
CREATE TABLE IF NOT EXISTS `fournisseur` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nom` varchar(30) NOT NULL,
  `prenom` varchar(30) NOT NULL,
  `telephone` varchar(15) NOT NULL,
  `adresse` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `fournisseur`
--

INSERT INTO `fournisseur` (`id`, `nom`, `prenom`, `telephone`, `adresse`) VALUES
(1, 'Komche', 'Issa', '+22792470763', 'Yantala, Niamey'),
(2, 'MAMAN SANI', 'HASSAN', '+22798655425', 'Zinder, Jeune cadre');

-- --------------------------------------------------------

--
-- Structure de la table `vente`
--

DROP TABLE IF EXISTS `vente`;
CREATE TABLE IF NOT EXISTS `vente` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_article` int(11) NOT NULL,
  `id_client` int(11) NOT NULL,
  `quantite` int(11) NOT NULL,
  `prix` int(11) NOT NULL,
  `date_vente` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `etat` enum('0','1') NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  KEY `id_article` (`id_article`),
  KEY `id_client` (`id_client`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `vente`
--

INSERT INTO `vente` (`id`, `id_article`, `id_client`, `quantite`, `prix`, `date_vente`, `etat`) VALUES
(3, 1, 2, 1, 200000, '2022-09-21 06:31:25', '0'),
(4, 2, 1, 5, 230000, '2022-09-21 06:35:14', '1'),
(5, 4, 1, 2, 12000, '2022-09-21 18:24:18', '0'),
(6, 3, 2, 6, 9000, '2022-09-23 19:24:12', '1'),
(7, 1, 2, 10, 2000000, '2022-09-23 19:25:08', '1'),
(8, 4, 1, 20, 120000, '2022-09-23 19:25:17', '1'),
(9, 5, 1, 5, 5000, '2022-09-23 19:31:02', '1'),
(10, 1, 1, 5, 1000000, '2022-09-23 19:48:16', '1'),
(11, 2, 2, 3, 150000, '2022-09-23 19:48:23', '1'),
(12, 5, 1, 2, 2000, '2022-09-23 19:48:29', '1'),
(13, 6, 1, 40, 20000, '2022-09-23 19:48:37', '1'),
(14, 4, 1, 15, 90000, '2022-09-23 19:48:46', '1'),
(15, 6, 2, 5, 2500, '2022-09-23 19:49:01', '1'),
(16, 3, 1, 13, 19500, '2022-09-23 19:49:07', '1'),
(17, 1, 2, 1, 200000, '2022-09-23 19:49:12', '1'),
(18, 4, 2, 3, 18000, '2022-09-23 19:49:20', '1'),
(19, 4, 2, 8, 48000, '2022-09-24 09:07:14', '1'),
(20, 2, 1, 3, 150000, '2022-09-24 10:23:57', '1');

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `commande`
--
ALTER TABLE `commande`
  ADD CONSTRAINT `commande_ibfk_1` FOREIGN KEY (`id_article`) REFERENCES `article` (`id`),
  ADD CONSTRAINT `commande_ibfk_2` FOREIGN KEY (`id_fournisseur`) REFERENCES `fournisseur` (`id`);

--
-- Contraintes pour la table `vente`
--
ALTER TABLE `vente`
  ADD CONSTRAINT `vente_ibfk_1` FOREIGN KEY (`id_article`) REFERENCES `article` (`id`),
  ADD CONSTRAINT `vente_ibfk_2` FOREIGN KEY (`id_client`) REFERENCES `client` (`id`);
--
-- Base de données : `gsports`
--
CREATE DATABASE IF NOT EXISTS `gsports` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `gsports`;

-- --------------------------------------------------------

--
-- Structure de la table `abonnement`
--

DROP TABLE IF EXISTS `abonnement`;
CREATE TABLE IF NOT EXISTS `abonnement` (
  `id` int(10) UNSIGNED ZEROFILL NOT NULL AUTO_INCREMENT,
  `TypeAbonnement` enum('Mensuel','Annuel') NOT NULL,
  `Duration` varchar(10) NOT NULL,
  `Description` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Structure de la table `admin`
--

DROP TABLE IF EXISTS `admin`;
CREATE TABLE IF NOT EXISTS `admin` (
  `id` int(2) UNSIGNED ZEROFILL NOT NULL AUTO_INCREMENT,
  `Admin` varchar(15) NOT NULL,
  `Password` int(4) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;

--
-- Déchargement des données de la table `admin`
--

INSERT INTO `admin` (`id`, `Admin`, `Password`) VALUES
(01, 'Dev', 1234),
(02, 'Antsa', 4321);

-- --------------------------------------------------------

--
-- Structure de la table `clientabonnement`
--

DROP TABLE IF EXISTS `clientabonnement`;
CREATE TABLE IF NOT EXISTS `clientabonnement` (
  `idA` int(10) UNSIGNED ZEROFILL NOT NULL AUTO_INCREMENT,
  `idM` int(2) UNSIGNED ZEROFILL NOT NULL,
  `idAbonnement` int(10) UNSIGNED ZEROFILL NOT NULL,
  `DebutDate` date NOT NULL,
  `DebutFin` date NOT NULL,
  `Payer` int(11) NOT NULL,
  `DateAbonner` date NOT NULL,
  PRIMARY KEY (`idA`),
  KEY `idM` (`idM`),
  KEY `idAbonnement` (`idAbonnement`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Structure de la table `coach`
--

DROP TABLE IF EXISTS `coach`;
CREATE TABLE IF NOT EXISTS `coach` (
  `id` int(2) UNSIGNED ZEROFILL NOT NULL AUTO_INCREMENT,
  `Nom` varchar(20) NOT NULL,
  `Tel` varchar(13) NOT NULL,
  `Age` int(2) NOT NULL,
  `Sexe` enum('Homme','Femme') DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8;

--
-- Déchargement des données de la table `coach`
--

INSERT INTO `coach` (`id`, `Nom`, `Tel`, `Age`, `Sexe`) VALUES
(10, 'Sans Coach', '000 00 000 00', 0, 'Homme'),
(11, 'Rado', '032 11 125 44', 29, 'Homme'),
(12, 'Basilio', '034 77 754 12', 25, 'Homme');

-- --------------------------------------------------------

--
-- Structure de la table `membre`
--

DROP TABLE IF EXISTS `membre`;
CREATE TABLE IF NOT EXISTS `membre` (
  `id` int(2) UNSIGNED ZEROFILL NOT NULL AUTO_INCREMENT,
  `Nom` varchar(20) NOT NULL,
  `Prenom` varchar(15) NOT NULL,
  `Age` int(2) NOT NULL,
  `Adresse` varchar(20) NOT NULL,
  `Sexe` enum('Homme','Femme') NOT NULL,
  `Tel` varchar(13) NOT NULL,
  `DateSub` varchar(12) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=49 DEFAULT CHARSET=utf8;

--
-- Déchargement des données de la table `membre`
--

INSERT INTO `membre` (`id`, `Nom`, `Prenom`, `Age`, `Adresse`, `Sexe`, `Tel`, `DateSub`) VALUES
(17, 'Finaritra', 'Taniah', 15, 'Ambatobe', 'Femme', '034 58 745 12', '2025-04-17'),
(18, 'Rakoto', 'Jean', 25, '67Ha', 'Homme', '0321234567', '2025-01-01'),
(19, 'Rabe', 'Marie', 22, 'Amboditsiry', 'Femme', '0349876543', '2025-01-02'),
(20, 'Randria', 'Paul', 30, 'Ankadifotsy', 'Homme', '0334567890', '2025-01-03'),
(21, 'Rakotoniaina', 'Sophie', 28, 'Ampefiloha', 'Femme', '0327894561', '2025-01-04'),
(22, 'Andrianina', 'Mickael', 35, 'Anosibe', 'Homme', '0341237895', '2025-01-05'),
(23, 'Rasoa', 'Elodie', 20, 'Ankorondrano', 'Femme', '0331472589', '2025-01-06'),
(24, 'Randrianarisoa', 'Hery', 27, 'Besarety', 'Homme', '0329517538', '2025-01-07'),
(25, 'Ranaivo', 'Lucie', 24, 'Andavamamba', 'Femme', '0347531596', '2025-01-08'),
(26, 'Rakotovao', 'David', 32, 'Anjanahary', 'Homme', '0338527419', '2025-01-09'),
(27, 'Rajo', 'Nirina', 29, 'Ampasanimalo', 'Femme', '0326549873', '2025-01-10'),
(28, 'Ramanantsoa', 'Kevin', 26, 'Antohomadinika', 'Homme', '0343692581', '2025-01-11'),
(29, 'Andriamaro', 'Claire', 31, 'Isotry', 'Femme', '0337418529', '2025-01-12'),
(30, 'Rakotondrazaka', 'Joel', 33, 'Behoririka', 'Homme', '0329632587', '2025-01-13'),
(31, 'Randria', 'Miora', 23, 'Ambanidia', 'Femme', '0341593578', '2025-01-14'),
(32, 'Ranaivo', 'Patrick', 34, 'Ankadilalana', 'Homme', '0332581479', '2025-01-15'),
(33, 'Ravelomanana', 'Sarah', 21, 'Antanimena', 'Femme', '0327413698', '2025-01-16'),
(34, 'Andriatsitohaina', 'Louis', 36, 'Ivandry', 'Homme', '0344561237', '2025-01-17'),
(35, 'Randrianarivelo', 'Laura', 27, 'Ambanilalana', 'Femme', '0333216549', '2025-01-18'),
(36, 'Rakoto', 'Michel', 28, 'Analakely', 'Homme', '0321473698', '2025-01-19'),
(37, 'Rasolo', 'Ines', 22, 'Anosizato', 'Femme', '0349871235', '2025-01-20'),
(38, 'Razanakolona', 'Thierry', 29, 'Andravoahangy', 'Homme', '0336548521', '2025-01-21'),
(39, 'Rakotoarisoa', 'Celine', 25, 'Ambohijatovo', 'Femme', '0329631475', '2025-01-22'),
(40, 'Randria', 'Antoine', 31, 'Tsimbazaza', 'Homme', '0342589631', '2025-01-23'),
(41, 'Rabe', 'Linda', 26, 'Ampasapito', 'Femme', '0337539516', '2025-01-24'),
(42, 'Rakoto', 'Eric', 30, 'Soarano', 'Homme', '0321597536', '2025-01-25'),
(43, 'Rajaonarivelo', 'Aina', 24, 'Ambanidia', 'Femme', '0349874563', '2025-01-26'),
(44, 'Rasamoelina', 'James', 33, 'Mahamasina', 'Homme', '0336541597', '2025-01-27'),
(45, 'Randria', 'Julie', 20, 'Andohalo', 'Femme', '0329514568', '2025-01-28'),
(46, 'Rakotobe', 'Victor', 28, 'Ambatomainty', 'Homme', '0348529631', '2025-01-29'),
(47, 'Andriamalala', 'Sandra', 23, 'Ankazomanga', 'Femme', '0331479632', '2025-01-30'),
(48, 'Rakoto', 'Arnaud', 35, 'Anosizato Ouest', 'Homme', '0329638521', '2025-01-31');

-- --------------------------------------------------------

--
-- Structure de la table `prixseance`
--

DROP TABLE IF EXISTS `prixseance`;
CREATE TABLE IF NOT EXISTS `prixseance` (
  `id` int(1) UNSIGNED NOT NULL,
  `Seance` varchar(10) NOT NULL,
  `Prix` int(5) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Déchargement des données de la table `prixseance`
--

INSERT INTO `prixseance` (`id`, `Seance`, `Prix`) VALUES
(1, 'Seance ', 7000);

-- --------------------------------------------------------

--
-- Structure de la table `seance`
--

DROP TABLE IF EXISTS `seance`;
CREATE TABLE IF NOT EXISTS `seance` (
  `id` int(10) UNSIGNED ZEROFILL NOT NULL AUTO_INCREMENT,
  `NomSeance` varchar(20) NOT NULL,
  `Tel` varchar(13) NOT NULL,
  `Heure` varchar(6) NOT NULL,
  `Payer` int(11) NOT NULL,
  `DateSeance` varchar(13) NOT NULL,
  `Sexe` enum('Homme','Femme') NOT NULL,
  `idCoach` int(2) UNSIGNED ZEROFILL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idCoach` (`idCoach`)
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8;

--
-- Déchargement des données de la table `seance`
--

INSERT INTO `seance` (`id`, `NomSeance`, `Tel`, `Heure`, `Payer`, `DateSeance`, `Sexe`, `idCoach`) VALUES
(0000000043, 'Herneste', '034 84 125 12', '12:58', 5000, '2025-04-17', 'Homme', 11),
(0000000044, 'Finaritra', '024 58 745 12', '11:06', 7000, '2025-09-13', 'Homme', 12);

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `clientabonnement`
--
ALTER TABLE `clientabonnement`
  ADD CONSTRAINT `clientabonnement_ibfk_1` FOREIGN KEY (`idM`) REFERENCES `membre` (`id`),
  ADD CONSTRAINT `clientabonnement_ibfk_2` FOREIGN KEY (`idAbonnement`) REFERENCES `abonnement` (`id`);

--
-- Contraintes pour la table `seance`
--
ALTER TABLE `seance`
  ADD CONSTRAINT `seance_ibfk_1` FOREIGN KEY (`idCoach`) REFERENCES `coach` (`id`) ON DELETE SET NULL;
--
-- Base de données : `laravel`
--
CREATE DATABASE IF NOT EXISTS `laravel` DEFAULT CHARACTER SET utf8 COLLATE utf8_general_ci;
USE `laravel`;
--
-- Base de données : `membre`
--
CREATE DATABASE IF NOT EXISTS `membre` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `membre`;

-- --------------------------------------------------------

--
-- Structure de la table `adresse`
--

DROP TABLE IF EXISTS `adresse`;
CREATE TABLE IF NOT EXISTS `adresse` (
  `id` int(2) UNSIGNED ZEROFILL NOT NULL AUTO_INCREMENT,
  `Quartier` varchar(15) NOT NULL,
  `Code_Postal` int(3) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Structure de la table `etudiants`
--

DROP TABLE IF EXISTS `etudiants`;
CREATE TABLE IF NOT EXISTS `etudiants` (
  `id` int(2) UNSIGNED ZEROFILL NOT NULL AUTO_INCREMENT,
  `Nom` varchar(20) NOT NULL,
  `Prenom` varchar(20) NOT NULL,
  `Age` int(2) NOT NULL,
  `Sexe` enum('Masculin','Feminin') DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
--
-- Base de données : `phptest`
--
CREATE DATABASE IF NOT EXISTS `phptest` DEFAULT CHARACTER SET utf8 COLLATE utf8_general_ci;
USE `phptest`;

-- --------------------------------------------------------

--
-- Structure de la table `admin`
--

DROP TABLE IF EXISTS `admin`;
CREATE TABLE IF NOT EXISTS `admin` (
  `id` int(2) UNSIGNED ZEROFILL NOT NULL AUTO_INCREMENT,
  `Pseudo` varchar(15) NOT NULL,
  `Password` int(4) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8;

--
-- Déchargement des données de la table `admin`
--

INSERT INTO `admin` (`id`, `Pseudo`, `Password`) VALUES
(01, 'Dev', 6543),
(02, 'Feno', 1234);

-- --------------------------------------------------------

--
-- Structure de la table `appartement`
--

DROP TABLE IF EXISTS `appartement`;
CREATE TABLE IF NOT EXISTS `appartement` (
  `idAppart` int(10) UNSIGNED ZEROFILL NOT NULL AUTO_INCREMENT,
  `Appartement` varchar(15) NOT NULL,
  PRIMARY KEY (`idAppart`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Structure de la table `membre`
--

DROP TABLE IF EXISTS `membre`;
CREATE TABLE IF NOT EXISTS `membre` (
  `id` int(2) UNSIGNED ZEROFILL NOT NULL AUTO_INCREMENT,
  `Nom` varchar(20) NOT NULL,
  `Adresse` varchar(18) NOT NULL,
  `Device` int(11) NOT NULL,
  `Pays` varchar(18) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8;

--
-- Déchargement des données de la table `membre`
--

INSERT INTO `membre` (`id`, `Nom`, `Adresse`, `Device`, `Pays`) VALUES
(01, 'Rakoto', 'Nanisana', 100, 'Italy'),
(02, 'Rasoa', 'Avaradoha', 500, 'France'),
(03, 'Erica', 'Itaosy', 740, 'Portugal'),
(04, 'Lahatra', 'Alasora', 120, 'Kenya'),
(05, 'Irinah', 'Behoririka', 630, 'Turquie'),
(06, 'Manuella', 'Berginisa', 320, 'Algerie'),
(07, 'Fameno', 'Meteo', 200, 'Ghana'),
(08, 'Elinah', 'Antsakaviro', 650, 'Hongrie'),
(09, 'Dev', 'Analakely', 300, 'Colombie'),
(10, 'Marcus', 'Mascatte', 499, 'France'),
(11, 'Allain', 'Behenjy', 500, 'Portugal'),
(12, 'Isabelle', 'Analakely', 100, 'Chine'),
(13, 'Marc', 'Analamahintsy', 9000, 'Etat-Unis');
--
-- Base de données : `portefeuille_electronique`
--
CREATE DATABASE IF NOT EXISTS `portefeuille_electronique` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `portefeuille_electronique`;

-- --------------------------------------------------------

--
-- Structure de la table `compte`
--

DROP TABLE IF EXISTS `compte`;
CREATE TABLE IF NOT EXISTS `compte` (
  `idCompte` int(4) UNSIGNED ZEROFILL NOT NULL AUTO_INCREMENT,
  `Utilisateur_id` int(10) UNSIGNED ZEROFILL DEFAULT NULL,
  `Solde` decimal(10,2) DEFAULT '0.00',
  PRIMARY KEY (`idCompte`),
  KEY `Utilisateur_id` (`Utilisateur_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8;

--
-- Déchargement des données de la table `compte`
--

INSERT INTO `compte` (`idCompte`, `Utilisateur_id`, `Solde`) VALUES
(0001, 0000000001, '4000.00'),
(0002, 0000000002, '15500.00'),
(0003, 0000000003, '5500.00'),
(0004, 0000000004, '5000.00'),
(0005, 0000000005, '0.00');

-- --------------------------------------------------------

--
-- Structure de la table `historique`
--

DROP TABLE IF EXISTS `historique`;
CREATE TABLE IF NOT EXISTS `historique` (
  `idHistorique` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `Transaction_id` int(10) UNSIGNED ZEROFILL DEFAULT NULL,
  `Message` text,
  PRIMARY KEY (`idHistorique`),
  KEY `Transaction_id` (`Transaction_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8;

--
-- Déchargement des données de la table `historique`
--

INSERT INTO `historique` (`idHistorique`, `Transaction_id`, `Message`) VALUES
(2, 0000000002, 'Transaction Transfert de 500.00 MGA effectuée avec succès.'),
(3, 0000000003, 'Transaction Retrait de 500.00 MGA effectuée avec succès.'),
(4, 0000000004, 'Transaction Depot de 5500.00 MGA effectuée avec succès.'),
(5, 0000000005, 'Transaction Depot de 2000.00 MGA effectuée avec succès.');

-- --------------------------------------------------------

--
-- Structure de la table `transaction`
--

DROP TABLE IF EXISTS `transaction`;
CREATE TABLE IF NOT EXISTS `transaction` (
  `idTransaction` int(5) UNSIGNED NOT NULL AUTO_INCREMENT,
  `Type` enum('Depot','Retrait','Transfert') NOT NULL,
  `Montant` decimal(10,2) NOT NULL,
  `CompteSource` int(10) UNSIGNED ZEROFILL DEFAULT NULL,
  `CompteDestination` int(10) UNSIGNED ZEROFILL DEFAULT NULL,
  `MDPasse` int(4) NOT NULL,
  `Motif` varchar(100) DEFAULT NULL,
  `DateTransaction` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`idTransaction`),
  KEY `CompteSource` (`CompteSource`),
  KEY `CompteDestination` (`CompteDestination`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8;

--
-- Déchargement des données de la table `transaction`
--

INSERT INTO `transaction` (`idTransaction`, `Type`, `Montant`, `CompteSource`, `CompteDestination`, `MDPasse`, `Motif`, `DateTransaction`) VALUES
(2, 'Transfert', '500.00', 0000000001, 0000000003, 1234, 'Fanafody vidina zao', '2025-06-26 13:57:11'),
(3, 'Retrait', '500.00', 0000000003, NULL, 4321, 'Hividianana Fanafody', '2025-06-26 13:59:31'),
(4, 'Depot', '5500.00', NULL, 0000000003, 5678, 'Tahiry tsinjo', '2025-06-26 14:00:58'),
(5, 'Depot', '2000.00', 0000000001, 0000000001, 1234, 'Compte rejeter', '2025-06-30 09:59:28');

--
-- Déclencheurs `transaction`
--
DROP TRIGGER IF EXISTS `Insert_historique`;
DELIMITER $$
CREATE TRIGGER `Insert_historique` AFTER INSERT ON `transaction` FOR EACH ROW BEGIN
  INSERT INTO Historique 
  VALUES (
null,
    NEW.idTransaction,
    CONCAT('Transaction ', NEW.Type, ' de ', NEW.Montant, ' MGA effectuée avec succès.')
  );
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Structure de la table `utilisateur`
--

DROP TABLE IF EXISTS `utilisateur`;
CREATE TABLE IF NOT EXISTS `utilisateur` (
  `idUtilisateur` int(4) UNSIGNED ZEROFILL NOT NULL AUTO_INCREMENT,
  `Nom` varchar(30) NOT NULL,
  `Prenom` varchar(20) NOT NULL,
  `DateNaissance` date NOT NULL,
  `Adresse` varchar(20) NOT NULL,
  `Tel` varchar(13) NOT NULL,
  `Sexe` enum('Masculin','Feminin') DEFAULT NULL,
  `MdP` int(4) NOT NULL,
  PRIMARY KEY (`idUtilisateur`),
  UNIQUE KEY `Tel` (`Tel`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8;

--
-- Déchargement des données de la table `utilisateur`
--

INSERT INTO `utilisateur` (`idUtilisateur`, `Nom`, `Prenom`, `DateNaissance`, `Adresse`, `Tel`, `Sexe`, `MdP`) VALUES
(0001, 'Dev', 'Manantsoa', '1999-05-12', 'Ambatonakanga', '0324567890', 'Masculin', 1234),
(0002, 'Rasoa', 'Cynthia', '2001-07-20', 'Analakely', '0331122334', 'Feminin', 5678),
(0003, 'Rakoto', 'Basilio', '1998-11-30', 'Ambohijatovo', '0349988776', 'Masculin', 4321),
(0004, 'Ando', 'Luca', '2002-03-15', 'Isoraka', '0327788990', 'Feminin', 2468),
(0005, 'Rabe', 'Antsa', '2000-08-25', 'Ankorondrano', '0336655443', 'Masculin', 1357);

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `compte`
--
ALTER TABLE `compte`
  ADD CONSTRAINT `compte_ibfk_1` FOREIGN KEY (`Utilisateur_id`) REFERENCES `utilisateur` (`idUtilisateur`) ON DELETE SET NULL;

--
-- Contraintes pour la table `historique`
--
ALTER TABLE `historique`
  ADD CONSTRAINT `historique_ibfk_1` FOREIGN KEY (`Transaction_id`) REFERENCES `transaction` (`idTransaction`) ON DELETE CASCADE;

--
-- Contraintes pour la table `transaction`
--
ALTER TABLE `transaction`
  ADD CONSTRAINT `transaction_ibfk_1` FOREIGN KEY (`CompteSource`) REFERENCES `compte` (`idCompte`) ON DELETE SET NULL,
  ADD CONSTRAINT `transaction_ibfk_2` FOREIGN KEY (`CompteDestination`) REFERENCES `compte` (`idCompte`) ON DELETE SET NULL;
--
-- Base de données : `schools`
--
CREATE DATABASE IF NOT EXISTS `schools` DEFAULT CHARACTER SET utf8 COLLATE utf8_general_ci;
USE `schools`;

-- --------------------------------------------------------

--
-- Structure de la table `classe`
--

DROP TABLE IF EXISTS `classe`;
CREATE TABLE IF NOT EXISTS `classe` (
  `codeC` int(4) NOT NULL AUTO_INCREMENT,
  `classe` varchar(6) NOT NULL,
  `ecolage` float NOT NULL,
  `codeET` int(4) NOT NULL,
  PRIMARY KEY (`codeC`),
  KEY `codeET` (`codeET`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Structure de la table `etablissement`
--

DROP TABLE IF EXISTS `etablissement`;
CREATE TABLE IF NOT EXISTS `etablissement` (
  `codeE` int(4) NOT NULL AUTO_INCREMENT,
  `statut` varchar(10) NOT NULL,
  `adrET` varchar(30) NOT NULL,
  PRIMARY KEY (`codeE`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Structure de la table `etudiant`
--

DROP TABLE IF EXISTS `etudiant`;
CREATE TABLE IF NOT EXISTS `etudiant` (
  `matrE` int(4) NOT NULL AUTO_INCREMENT,
  `nomE` varchar(20) NOT NULL,
  `prenomE` varchar(20) NOT NULL,
  `adrE` varchar(40) NOT NULL,
  `numE` varchar(14) NOT NULL,
  `DateI` date NOT NULL,
  `codeC` int(11) NOT NULL,
  PRIMARY KEY (`matrE`),
  KEY `codeC` (`codeC`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8;

--
-- Déchargement des données de la table `etudiant`
--

INSERT INTO `etudiant` (`matrE`, `nomE`, `prenomE`, `adrE`, `numE`, `DateI`, `codeC`) VALUES
(4, 'Antsa', 'Fitiavana', 'Ambanilalana Itaosy', '+261 33 24 501', '2025-01-15', 1),
(5, 'Andriainiana', 'Luca', 'Iavoloha', '+261 32 56 545', '2025-01-15', 1);

-- --------------------------------------------------------

--
-- Structure de la table `professeur`
--

DROP TABLE IF EXISTS `professeur`;
CREATE TABLE IF NOT EXISTS `professeur` (
  `matrP` int(4) NOT NULL AUTO_INCREMENT,
  `nomP` varchar(20) NOT NULL,
  `prenomP` varchar(20) NOT NULL,
  `adrP` varchar(40) NOT NULL,
  `numP` varchar(14) NOT NULL,
  `codeE` int(4) NOT NULL,
  PRIMARY KEY (`matrP`),
  KEY `codeE` (`codeE`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

--
-- Déchargement des données de la table `professeur`
--

INSERT INTO `professeur` (`matrP`, `nomP`, `prenomP`, `adrP`, `numP`, `codeE`) VALUES
(1, 'Monsieur', 'Tahina', 'Androndra', '+261 32 56 545', 1);
--
-- Base de données : `testcrud`
--
CREATE DATABASE IF NOT EXISTS `testcrud` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `testcrud`;

-- --------------------------------------------------------

--
-- Structure de la table `groupe`
--

DROP TABLE IF EXISTS `groupe`;
CREATE TABLE IF NOT EXISTS `groupe` (
  `id` int(2) UNSIGNED ZEROFILL NOT NULL AUTO_INCREMENT,
  `Nom` varchar(15) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;

--
-- Déchargement des données de la table `groupe`
--

INSERT INTO `groupe` (`id`, `Nom`) VALUES
(01, 'Danceur'),
(02, 'Chanteur'),
(03, 'Musicien');

-- --------------------------------------------------------

--
-- Structure de la table `membre`
--

DROP TABLE IF EXISTS `membre`;
CREATE TABLE IF NOT EXISTS `membre` (
  `id` int(2) UNSIGNED ZEROFILL NOT NULL AUTO_INCREMENT,
  `Nom` varchar(25) NOT NULL,
  `Prenom` varchar(20) NOT NULL,
  `Age` int(2) NOT NULL,
  `Adresse` varchar(20) NOT NULL,
  `GroupeId` int(2) UNSIGNED ZEROFILL NOT NULL,
  PRIMARY KEY (`id`),
  KEY `GroupeId` (`GroupeId`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=latin1;

--
-- Déchargement des données de la table `membre`
--

INSERT INTO `membre` (`id`, `Nom`, `Prenom`, `Age`, `Adresse`, `GroupeId`) VALUES
(01, 'Dev', 'Manantsoa', 21, 'Nanisana', 02),
(03, 'Pedro', 'Fitiavana', 15, 'Meteo', 02),
(04, 'Basilio', 'Harilala', 30, 'Betafo', 01);

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `membre`
--
ALTER TABLE `membre`
  ADD CONSTRAINT `membre_ibfk_1` FOREIGN KEY (`GroupeId`) REFERENCES `groupe` (`id`);
--
-- Base de données : `testjava`
--
CREATE DATABASE IF NOT EXISTS `testjava` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `testjava`;

-- --------------------------------------------------------

--
-- Structure de la table `produit`
--

DROP TABLE IF EXISTS `produit`;
CREATE TABLE IF NOT EXISTS `produit` (
  `id` int(2) UNSIGNED ZEROFILL NOT NULL AUTO_INCREMENT,
  `Produit` varchar(15) NOT NULL,
  `Qt` int(2) NOT NULL,
  `Price` int(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8;

--
-- Déchargement des données de la table `produit`
--

INSERT INTO `produit` (`id`, `Produit`, `Qt`, `Price`) VALUES
(01, 'Biscuit', 6, 1000),
(02, 'Ordinateur', 26, 500000),
(03, 'Souris', 40, 50000),
(04, 'USB 3.0', 15, 20000),
(05, 'Tapis', 86, 7000);
--
-- Base de données : `tourisme`
--
CREATE DATABASE IF NOT EXISTS `tourisme` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `tourisme`;

-- --------------------------------------------------------

--
-- Structure de la table `groupe`
--

DROP TABLE IF EXISTS `groupe`;
CREATE TABLE IF NOT EXISTS `groupe` (
  `Code` int(2) UNSIGNED ZEROFILL NOT NULL AUTO_INCREMENT,
  `NomG` varchar(25) NOT NULL,
  PRIMARY KEY (`Code`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8;

--
-- Déchargement des données de la table `groupe`
--

INSERT INTO `groupe` (`Code`, `NomG`) VALUES
(01, 'Sifaka'),
(02, 'Ankoay');

-- --------------------------------------------------------

--
-- Structure de la table `tourist`
--

DROP TABLE IF EXISTS `tourist`;
CREATE TABLE IF NOT EXISTS `tourist` (
  `id_touriste` int(3) UNSIGNED ZEROFILL NOT NULL AUTO_INCREMENT,
  `Nom` varchar(25) NOT NULL,
  `id_groupe` int(2) UNSIGNED ZEROFILL NOT NULL,
  PRIMARY KEY (`id_touriste`),
  KEY `id_groupe` (`id_groupe`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8;

--
-- Déchargement des données de la table `tourist`
--

INSERT INTO `tourist` (`id_touriste`, `Nom`, `id_groupe`) VALUES
(001, 'Dev', 01),
(002, 'Basilio', 02),
(003, 'Antsa', 02),
(004, 'Luca', 01);

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `tourist`
--
ALTER TABLE `tourist`
  ADD CONSTRAINT `tourist_ibfk_1` FOREIGN KEY (`id_groupe`) REFERENCES `groupe` (`Code`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
