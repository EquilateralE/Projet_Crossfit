-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : mar. 19 nov. 2024 à 11:06
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `projet_crossfit`
--
CREATE DATABASE IF NOT EXISTS `projet_crossfit` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `projet_crossfit`;

-- --------------------------------------------------------

--
-- Structure de la table `activité`
--

CREATE TABLE `activité` (
  `Id_Activité` int(11) NOT NULL,
  `Nom_activité` varchar(50) NOT NULL,
  `Description` varchar(800) NOT NULL,
  `Lien_video` varchar(200) NOT NULL,
  `Repetition` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `activité`
--

INSERT INTO `activité` (`Id_Activité`, `Nom_activité`, `Description`, `Lien_video`, `Repetition`) VALUES
(1, 'Burpees', 'Un exercice complet qui engage tout le corps. Le mouvement consiste en une combinaison de squat, pompe, et saut explosif.', 'https://www.example.com/videos/burpees', 20),
(2, 'Pull-ups', 'Travailler la force du haut du corps en tirant le menton au-dessus de la barre de traction.', 'https://www.example.com/videos/pullups', 15),
(3, 'Squats', 'Exercice de renforcement des jambes et des fessiers. Descendre en position assise tout en gardant le dos droit.', 'https://www.example.com/videos/squats', 25),
(4, 'Push-ups', 'Exercice classique de musculation visant à renforcer les pectoraux, les triceps et les épaules.', 'https://www.example.com/videos/pushups', 20),
(5, 'Box Jumps', 'Saut explosif sur une boîte ou une plateforme surélevée, idéal pour améliorer la puissance et l\'agilité.', 'https://www.example.com/videos/boxjumps', 15),
(6, 'Kettlebell Swings', 'Exercice de balancier utilisant un kettlebell, parfait pour le travail du cardio et des muscles postérieurs.', 'https://www.example.com/videos/kettlebellswings', 20),
(7, 'Deadlifts', 'Un exercice de force qui sollicite les jambes, le dos et les fessiers en soulevant une charge au sol.', 'https://www.example.com/videos/deadlifts', 12),
(8, 'Wall Balls', 'Exercice combinant squat et lancer d\'un ballon médicinal contre un mur, idéal pour le renforcement et le cardio.', 'https://www.example.com/videos/wallballs', 20),
(9, 'Plank Holds', 'Exercice statique visant à renforcer les muscles abdominaux et stabilisateurs.', 'https://www.example.com/videos/plankholds', 1),
(10, 'Double Unders', 'Exercice de corde à sauter où la corde passe deux fois sous les pieds à chaque saut, excellent pour le cardio.', 'https://www.example.com/videos/doubleunders', 50),
(11, 'Lunges', 'Exercice ciblant les jambes et les fessiers, consistant à faire un grand pas en avant tout en pliant le genou arrière.', 'https://www.example.com/videos/lunges', 20),
(12, 'Mountain Climbers', 'Exercice de cardio rapide où l’on alterne les jambes en position de planche, comme si l’on grimpait une montagne.', 'https://www.example.com/videos/mountainclimbers', 30),
(13, 'Snatches', 'Un mouvement explosif où une barre est soulevée du sol à la position au-dessus de la tête en une seule action.', 'https://www.example.com/videos/snatches', 10),
(14, 'Thrusters', 'Exercice combinant un squat et une poussée de barre au-dessus de la tête, parfait pour le cardio et la force.', 'https://www.example.com/videos/thrusters', 15),
(15, 'Clean and Jerks', 'Soulever une barre du sol aux épaules (clean) puis la pousser au-dessus de la tête (jerk).', 'https://www.example.com/videos/cleanandjerks', 12),
(16, 'Handstand Push-ups', 'Pompes effectuées en équilibre sur les mains, contre un mur, ciblant les épaules et le haut du corps.', 'https://www.example.com/videos/handstandpushups', 10),
(17, 'Rope Climbs', 'Exercice d’escalade sur une corde, idéal pour renforcer le haut du corps et l’endurance.', 'https://www.example.com/videos/ropeclimbs', 5),
(18, 'Dumbbell Snatches', 'Variante du snatch avec un haltère, pour développer la force et la coordination.', 'https://www.example.com/videos/dumbbellsnatches', 12),
(19, 'Sit-ups', 'Exercice de renforcement abdominal où l’on se redresse complètement à partir d’une position couchée.', 'https://www.example.com/videos/situps', 30),
(20, 'Rowing', 'Exercice utilisant un rameur pour travailler le cardio, les jambes, le dos et les bras.', 'https://www.example.com/videos/rowing', 500);

-- --------------------------------------------------------

--
-- Structure de la table `check_in`
--

CREATE TABLE `check_in` (
  `Id_Check_in` int(11) NOT NULL,
  `Date_entree` datetime NOT NULL,
  `Date_sortie` datetime NOT NULL,
  `Id_Utilisateur` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `coach`
--

CREATE TABLE `coach` (
  `Id_Coach` int(11) NOT NULL,
  `Nom` varchar(50) NOT NULL,
  `Prenom` varchar(50) NOT NULL,
  `Email` varchar(250) NOT NULL,
  `Specialisation` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `coaching`
--

CREATE TABLE `coaching` (
  `Id_Utilisateur` int(11) NOT NULL,
  `Id_Coach` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `historique_seance`
--

CREATE TABLE `historique_seance` (
  `Id_Utilisateur` int(11) NOT NULL,
  `Id_Seance` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `membership`
--

CREATE TABLE `membership` (
  `Id_Membership` int(11) NOT NULL,
  `Type_membership` varchar(50) NOT NULL,
  `Prix` decimal(15,2) NOT NULL,
  `Date_Inscription` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `membership`
--

INSERT INTO `membership` (`Id_Membership`, `Type_membership`, `Prix`, `Date_Inscription`) VALUES
(1, 'Standard', 29.99, '2024-01-01'),
(2, 'Premium', 49.99, '2024-01-01'),
(3, 'Famille', 69.99, '2024-01-01');

-- --------------------------------------------------------

--
-- Structure de la table `planning`
--

CREATE TABLE `planning` (
  `Id_Activité` int(11) NOT NULL,
  `Id_Seance` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `planning`
--

INSERT INTO `planning` (`Id_Activité`, `Id_Seance`) VALUES
(1, 1),
(2, 1),
(3, 2),
(4, 2),
(5, 3),
(6, 3);

-- --------------------------------------------------------

--
-- Structure de la table `seance`
--

CREATE TABLE `seance` (
  `Id_Seance` int(11) NOT NULL,
  `Type_seance` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `seance`
--

INSERT INTO `seance` (`Id_Seance`, `Type_seance`) VALUES
(1, 'Séance Personnalisé'),
(2, 'Séance Personnalisé'),
(3, 'Séance Personnalisé');

-- --------------------------------------------------------

--
-- Structure de la table `utilisateur`
--

CREATE TABLE `utilisateur` (
  `Id_Utilisateur` int(11) NOT NULL,
  `Nom` varchar(50) NOT NULL,
  `Prenom` varchar(50) NOT NULL,
  `Email` varchar(250) NOT NULL,
  `Id_Membership` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `utilisateur`
--

INSERT INTO `utilisateur` (`Id_Utilisateur`, `Nom`, `Prenom`, `Email`, `Id_Membership`) VALUES
(11, 'Dupont', 'Jean', 'jean.dupont@example.com', 1),
(12, 'Martin', 'Sophie', 'sophie.martin@example.com', 2),
(13, 'Durand', 'Louis', 'louis.durand@example.com', 3),
(14, 'Bernard', 'Claire', 'claire.bernard@example.com', 1),
(15, 'Petit', 'Lucas', 'lucas.petit@example.com', 2),
(16, 'Morel', 'Emma', 'emma.morel@example.com', 1),
(17, 'Girard', 'Julien', 'julien.girard@example.com', 3),
(18, 'Roux', 'Camille', 'camille.roux@example.com', 3),
(19, 'Blanc', 'Alice', 'alice.blanc@example.com', 1),
(20, 'Garcia', 'Paul', 'paul.garcia@example.com', 2);

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `activité`
--
ALTER TABLE `activité`
  ADD PRIMARY KEY (`Id_Activité`);

--
-- Index pour la table `check_in`
--
ALTER TABLE `check_in`
  ADD PRIMARY KEY (`Id_Check_in`),
  ADD KEY `Id_Utilisateur` (`Id_Utilisateur`);

--
-- Index pour la table `coach`
--
ALTER TABLE `coach`
  ADD PRIMARY KEY (`Id_Coach`);

--
-- Index pour la table `coaching`
--
ALTER TABLE `coaching`
  ADD PRIMARY KEY (`Id_Utilisateur`,`Id_Coach`),
  ADD KEY `Id_Coach` (`Id_Coach`);

--
-- Index pour la table `historique_seance`
--
ALTER TABLE `historique_seance`
  ADD PRIMARY KEY (`Id_Utilisateur`,`Id_Seance`),
  ADD KEY `Id_Seance` (`Id_Seance`);

--
-- Index pour la table `membership`
--
ALTER TABLE `membership`
  ADD PRIMARY KEY (`Id_Membership`);

--
-- Index pour la table `planning`
--
ALTER TABLE `planning`
  ADD PRIMARY KEY (`Id_Activité`,`Id_Seance`),
  ADD KEY `Id_Seance` (`Id_Seance`);

--
-- Index pour la table `seance`
--
ALTER TABLE `seance`
  ADD PRIMARY KEY (`Id_Seance`);

--
-- Index pour la table `utilisateur`
--
ALTER TABLE `utilisateur`
  ADD PRIMARY KEY (`Id_Utilisateur`),
  ADD KEY `Id_Membership` (`Id_Membership`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `activité`
--
ALTER TABLE `activité`
  MODIFY `Id_Activité` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT pour la table `check_in`
--
ALTER TABLE `check_in`
  MODIFY `Id_Check_in` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `coach`
--
ALTER TABLE `coach`
  MODIFY `Id_Coach` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `membership`
--
ALTER TABLE `membership`
  MODIFY `Id_Membership` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pour la table `seance`
--
ALTER TABLE `seance`
  MODIFY `Id_Seance` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pour la table `utilisateur`
--
ALTER TABLE `utilisateur`
  MODIFY `Id_Utilisateur` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `check_in`
--
ALTER TABLE `check_in`
  ADD CONSTRAINT `check_in_ibfk_1` FOREIGN KEY (`Id_Utilisateur`) REFERENCES `utilisateur` (`Id_Utilisateur`);

--
-- Contraintes pour la table `coaching`
--
ALTER TABLE `coaching`
  ADD CONSTRAINT `coaching_ibfk_1` FOREIGN KEY (`Id_Utilisateur`) REFERENCES `utilisateur` (`Id_Utilisateur`),
  ADD CONSTRAINT `coaching_ibfk_2` FOREIGN KEY (`Id_Coach`) REFERENCES `coach` (`Id_Coach`);

--
-- Contraintes pour la table `historique_seance`
--
ALTER TABLE `historique_seance`
  ADD CONSTRAINT `historique_seance_ibfk_1` FOREIGN KEY (`Id_Utilisateur`) REFERENCES `utilisateur` (`Id_Utilisateur`),
  ADD CONSTRAINT `historique_seance_ibfk_2` FOREIGN KEY (`Id_Seance`) REFERENCES `seance` (`Id_Seance`);

--
-- Contraintes pour la table `planning`
--
ALTER TABLE `planning`
  ADD CONSTRAINT `planning_ibfk_1` FOREIGN KEY (`Id_Activité`) REFERENCES `activité` (`Id_Activité`),
  ADD CONSTRAINT `planning_ibfk_2` FOREIGN KEY (`Id_Seance`) REFERENCES `seance` (`Id_Seance`);

--
-- Contraintes pour la table `utilisateur`
--
ALTER TABLE `utilisateur`
  ADD CONSTRAINT `utilisateur_ibfk_1` FOREIGN KEY (`Id_Membership`) REFERENCES `membership` (`Id_Membership`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
