-- phpMyAdmin SQL Dump
-- version 5.1.2
-- https://www.phpmyadmin.net/
--
-- Hôte : localhost:3306
-- Généré le : lun. 09 mars 2026 à 10:38
-- Version du serveur : 5.7.24
-- Version de PHP : 8.3.1

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `reservation_stages`
--

-- --------------------------------------------------------

--
-- Structure de la table `creneaux`
--

CREATE TABLE `creneaux` (
  `id` int(11) NOT NULL,
  `formation_id` int(11) NOT NULL,
  `date_debut` datetime NOT NULL,
  `date_fin` datetime NOT NULL,
  `places_max` int(11) NOT NULL,
  `places_prises` int(11) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `creneaux`
--

INSERT INTO `creneaux` (`id`, `formation_id`, `date_debut`, `date_fin`, `places_max`, `places_prises`) VALUES
(1, 4, '2026-02-17 09:00:00', '2026-02-17 16:00:00', 2, 1),
(2, 4, '2026-02-18 09:00:00', '2026-02-18 16:00:00', 2, 1),
(3, 4, '2026-02-19 09:00:00', '2026-02-19 16:00:00', 2, 2),
(4, 4, '2026-02-20 09:00:00', '2026-02-20 16:00:00', 2, 1),
(5, 4, '2026-02-21 09:00:00', '2026-02-21 16:00:00', 2, 2),
(6, 1, '2026-02-27 09:00:00', '2026-02-27 16:00:00', 2, 1),
(7, 1, '2026-02-20 09:00:00', '2026-02-20 16:00:00', 2, 1),
(8, 1, '2026-02-28 09:00:00', '2026-02-28 16:00:00', 2, 1),
(9, 1, '2026-02-18 09:00:00', '2026-02-18 16:00:00', 2, 1),
(10, 1, '2026-03-04 09:00:00', '2026-03-04 16:00:00', 2, 0),
(11, 1, '2026-03-08 09:00:00', '2026-03-08 16:00:00', 2, 0);

-- --------------------------------------------------------

--
-- Structure de la table `formations`
--

CREATE TABLE `formations` (
  `id` int(11) NOT NULL,
  `nom` varchar(100) NOT NULL,
  `categorie` varchar(100) NOT NULL,
  `description` text,
  `places_max` int(11) NOT NULL DEFAULT '5',
  `horaires` varchar(100) DEFAULT '09h00 - 16h00',
  `prof_referent` varchar(100) DEFAULT NULL,
  `secteur` varchar(50) DEFAULT 'Tertiaire',
  `salle` varchar(50) DEFAULT 'Atelier'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `formations`
--

INSERT INTO `formations` (`id`, `nom`, `categorie`, `description`, `places_max`, `horaires`, `prof_referent`, `secteur`, `salle`) VALUES
(1, 'Bac Pro CIEL', 'Bac Pro CIEL', '', 2, '09:00 - 16:00', 'Chamayou', 'Tertiaire', 'Atelier'),
(2, 'CAP Électricien', 'CAP Électricien', '', 2, '09:00 - 16:00', 'Chamayou', 'Tertiaire', 'Atelier'),
(3, 'Seconde Pro des Métiers de la relation client.', 'Seconde Pro des Métiers de la relation client.', '', 2, '09:00 - 16:00', 'LEBBE', 'Tertiaire', 'Atelier'),
(4, 'Bac Pro Gestion Administration', 'Bac Pro Gestion Administration', '', 2, '09:00 - 16:00', 'LEBBE', 'Tertiaire', 'Atelier'),
(5, 'qsdqsd', 'qsdqs', 'qssdqd', 2, '09:00 - 16:00', 'chama', 'Tertiaire', '126'),
(6, 'qdsfdqs', 'fqdsfdqf', 'sqfsqsfqf', 2, '09:00 - 16:00', 'sqfqfqf', 'Tertiaire', 'qdqfqdf'),
(7, 'dfsddfghfg', 'jfgjgf', 'jgjg', 2, '09:00 - 16:00', 'jghghjgh', 'Tertiaire', 'gfgjhgfjh');

-- --------------------------------------------------------

--
-- Structure de la table `login_attempts`
--

CREATE TABLE `login_attempts` (
  `id` int(11) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `date_attempt` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `login_attempts`
--

INSERT INTO `login_attempts` (`id`, `ip_address`, `date_attempt`) VALUES
(1, '::1', '2026-03-09 11:21:20'),
(2, '::1', '2026-03-09 11:21:23'),
(3, '::1', '2026-03-09 11:21:34'),
(4, '::1', '2026-03-09 11:21:41'),
(5, '::1', '2026-03-09 11:22:04');

-- --------------------------------------------------------

--
-- Structure de la table `reservations`
--

CREATE TABLE `reservations` (
  `id` int(11) NOT NULL,
  `utilisateur_id` int(11) NOT NULL,
  `creneau_id` int(11) NOT NULL,
  `date_reservation` datetime DEFAULT CURRENT_TIMESTAMP,
  `statut` varchar(20) DEFAULT 'en_attente',
  `token_validation` varchar(255) DEFAULT NULL,
  `college_nom` varchar(150) DEFAULT NULL,
  `college_rue` varchar(255) DEFAULT NULL,
  `college_cp` varchar(10) DEFAULT NULL,
  `college_ville` varchar(100) DEFAULT NULL,
  `chef_civilite` varchar(10) DEFAULT NULL,
  `chef_nom` varchar(150) DEFAULT NULL,
  `chef_email` varchar(150) DEFAULT NULL,
  `chef_tel` varchar(20) DEFAULT NULL,
  `referent_civilite` varchar(10) DEFAULT NULL,
  `referent_nom` varchar(150) DEFAULT NULL,
  `referent_fonction` varchar(100) DEFAULT NULL,
  `referent_email` varchar(150) DEFAULT NULL,
  `referent_tel` varchar(20) DEFAULT NULL,
  `eleve_nom` varchar(100) DEFAULT NULL,
  `eleve_prenom` varchar(100) DEFAULT NULL,
  `eleve_sexe` varchar(10) DEFAULT NULL,
  `eleve_naissance` date DEFAULT NULL,
  `eleve_email` varchar(150) DEFAULT NULL,
  `eleve_adresse` varchar(255) DEFAULT NULL,
  `eleve_cp` varchar(10) DEFAULT NULL,
  `eleve_ville` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `reservations`
--

INSERT INTO `reservations` (`id`, `utilisateur_id`, `creneau_id`, `date_reservation`, `statut`, `token_validation`, `college_nom`, `college_rue`, `college_cp`, `college_ville`, `chef_civilite`, `chef_nom`, `chef_email`, `chef_tel`, `referent_civilite`, `referent_nom`, `referent_fonction`, `referent_email`, `referent_tel`, `eleve_nom`, `eleve_prenom`, `eleve_sexe`, `eleve_naissance`, `eleve_email`, `eleve_adresse`, `eleve_cp`, `eleve_ville`) VALUES
(4, 1, 9, '2026-02-15 14:25:58', 'confirme', NULL, 'Lycée La Tournelle', '53 RUE de gode', '95100', 'Argenteuil', 'M.', 'macuh pierre', 'admin@lycee.fr', '0788101961', 'M.', 'guigui', 'prof math', 'admin@lycee.fr', '0788101961', 'macuh', 'pierre', 'Homme', '2008-02-14', 'admin@lycee.fr', '86bv national', '95100', 'Argenteuil'),
(5, 9, 4, '2026-02-18 11:51:08', 'confirme', NULL, 'jeansaray', '53Rue de gode', '95100', 'Argenteuil', 'M.', 'macuh', 'locoasta57@gmail.com', '0788101961', 'M.', 'jack', 'Prof de maths', 'pierre@gmail.com', '0677919970', 'macuh', 'pierre', 'Homme', '2006-05-23', 'jack@gmail.com', '82bv la tournelle', '92200', 'la garenne'),
(6, 1, 3, '2026-02-18 12:05:32', 'confirme', NULL, 'Lycée La Tournelle', 'qqsfdqsdq', '95100', 'argent', 'M.', 'qfsdqf', 'admin@lycee.fr', '0788101961', 'M.', 'sqsdqsdq', 'dqsdqdqd', 'pierre@gmail.com', '0788101961', 'sqdqsd', 'qdqsdqd', 'Homme', '2026-02-11', 'ssqdqdqsd@gmail.com', 'sqdqdqsd', '95100', 'argenteiol'),
(7, 9, 5, '2026-02-18 12:21:16', 'confirme', NULL, 'jeansaray', 'qsfsqsfq', '95100', '&azadsq', 'M.', 'sqdqsd', 'locoasta57@gmail.com', '0788101961', 'M.', 'qsdqsdqd', 'qsdqsdqd', 'bdd@gmail.com', '067791', 'qsdqd', 'sqdqd', 'Homme', '2026-02-03', 'sqdqs@gmail.com', 'qsdqdqs', '92200', 'qsdqdqdq'),
(8, 1, 5, '2026-02-18 15:12:00', 'annule', NULL, 'Lycée La Tournelle', 'qsdqsdq', '95100', 'qsdqsdq', 'M.', 'sqdqdqdqs', 'admin@lycee.fr', '0788', 'M.', 'qsdqsdq', 'dssqdqd', 'bdd@gmail.com', '0677', 'sqdqdsq', 'qsdq', 'Homme', '2026-02-02', 'qqsdqsdqsd@gmail.com', 'qsdqsdqs', '95100', 'qqsdqsd'),
(9, 1, 7, '2026-02-18 15:23:54', 'absent', NULL, 'Lycée La Tournelle', ' 87 Bd national', '92250', 'La Garenne-Colombes', 'M.', 'Ghuilherme Lorenco', 'admin@lycee.fr', '0677919910', 'M.', 'pierre Macuh', 'Prof cyber', 'pierre@gmail.com', '0788101964', 'chamayou', 'Laurent', 'Femme', '1961-02-16', 'chamayou@gmail.com', '87bv de la tour', '92250', 'la garenne colombe'),
(10, 1, 6, '2026-02-18 17:12:42', 'confirme', NULL, 'Lycée La Tournelle', '53 rue de godde', '92500', 'qsdqsd', 'M.', 'qsdqsdsq', 'admin@lycee.fr', '0788101961', 'M.', 'qsdqsddq', 'qdqsdqd', 'aze@gmail.com', '0788101961', 'sqqsd', 'qsdqsd', 'Homme', '2026-02-04', 'qsdqsdqqd@gmail.com', 'bvl testet', '95100', 'asniere '),
(11, 1, 8, '2026-02-18 17:47:33', 'en_attente', NULL, 'Lycée La Tournelle', '87 Bd national', '92250', 'La Garenne-Colombes', 'M.', 'Pierre Macuh', 'pierrecd.25@Versailles.fr', '0788101962', 'M.', 'DIALO', 'professeur de math', 'M.Dialo023@gmail.com', '0677997020', 'pack', 'jack', 'Homme', '2013-02-20', 'jack@gmail.com', '53 rue de gode ', '95100', 'Argenteuil');

-- --------------------------------------------------------

--
-- Structure de la table `utilisateurs`
--

CREATE TABLE `utilisateurs` (
  `id` int(11) NOT NULL,
  `identifiant` varchar(50) NOT NULL,
  `email` varchar(150) NOT NULL DEFAULT 'contact@lycee.fr',
  `mot_de_passe` varchar(255) NOT NULL,
  `nom_etablissement` varchar(100) DEFAULT NULL,
  `role` enum('admin','college') NOT NULL DEFAULT 'college',
  `secteur` varchar(50) DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `est_actif` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `utilisateurs`
--

INSERT INTO `utilisateurs` (`id`, `identifiant`, `email`, `mot_de_passe`, `nom_etablissement`, `role`, `secteur`, `created_at`, `est_actif`) VALUES
(1, 'admin', 'admin@lycee.fr', '$2y$10$YHtTDQEjxSIr.UCLmj/JD.VN7UD4hMBOtJNzfdjxW3s1TmcMyaOYK', 'Lycée La Tournelle', 'admin', NULL, '2026-01-27 13:30:02', 1),
(2, 'jack', 'lyceer2z4@gmail.com', '$2y$10$PaQ1B8g4qIurKmcuRaKhQOEMDbpV0u9icYEXljWo.qNd7aY1SSR2i', 'college jean zay', 'college', NULL, '2026-01-27 14:24:31', 1),
(4, 'cho', 'cho@lycee.fr', '$2y$10$48TFOk76pjU7eI91rfD62.OZUqzAIc4FMqxAocnDQtDytBIGf4rrG', 'la tt', 'college', NULL, '2026-02-02 16:43:55', 1),
(5, 'pierre', 'pierre@gmail.com', '$2y$10$0wMXZY/1UdEzZJYmoJwEg.Ht4gKWl7Wz/53UekanEoF/zPWPh/hia', 'pierre', 'college', NULL, '2026-02-03 15:14:45', 1),
(7, 'locotro', 'pierre.macuh2135@gmail.com', '$2y$10$QfyGZ4Ao3YLJksQQraC/V.NY0K30ngaePMcowwVLLeuQRNAQk5jsa', 'jeanzay', 'college', NULL, '2026-02-08 13:47:05', 1),
(9, 'john', 'locoasta57@gmail.com', '$2y$10$Ertod/HqVEewstzwcT6M9uEEHgxHfLrjMqs1A2YzH/Nvu5n9CGsxq', 'jeansaray', 'college', NULL, '2026-02-18 11:48:24', 1);

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `creneaux`
--
ALTER TABLE `creneaux`
  ADD PRIMARY KEY (`id`),
  ADD KEY `formation_id` (`formation_id`);

--
-- Index pour la table `formations`
--
ALTER TABLE `formations`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `login_attempts`
--
ALTER TABLE `login_attempts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ip_address` (`ip_address`);

--
-- Index pour la table `reservations`
--
ALTER TABLE `reservations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `utilisateur_id` (`utilisateur_id`),
  ADD KEY `creneau_id` (`creneau_id`);

--
-- Index pour la table `utilisateurs`
--
ALTER TABLE `utilisateurs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `identifiant` (`identifiant`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `email_2` (`email`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `creneaux`
--
ALTER TABLE `creneaux`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT pour la table `formations`
--
ALTER TABLE `formations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT pour la table `login_attempts`
--
ALTER TABLE `login_attempts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT pour la table `reservations`
--
ALTER TABLE `reservations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT pour la table `utilisateurs`
--
ALTER TABLE `utilisateurs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `creneaux`
--
ALTER TABLE `creneaux`
  ADD CONSTRAINT `fk_creneaux_formations` FOREIGN KEY (`formation_id`) REFERENCES `formations` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `reservations`
--
ALTER TABLE `reservations`
  ADD CONSTRAINT `fk_reservations_creneaux` FOREIGN KEY (`creneau_id`) REFERENCES `creneaux` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_reservations_utilisateurs` FOREIGN KEY (`utilisateur_id`) REFERENCES `utilisateurs` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
