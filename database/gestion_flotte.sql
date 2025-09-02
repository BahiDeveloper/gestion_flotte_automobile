-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : mer. 26 fév. 2025 à 10:01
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
-- Base de données : `gestion_flotte`
--

-- --------------------------------------------------------

--
-- Structure de la table `alertes_documents`
--

CREATE TABLE `alertes_documents` (
  `id_alerte` bigint(20) UNSIGNED NOT NULL,
  `id_document` bigint(20) UNSIGNED DEFAULT NULL,
  `type_alerte` enum('2_mois','1_mois','1_semaine') NOT NULL,
  `date_alerte` date NOT NULL,
  `statut` enum('active','vue','traitee') DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `alertes_documents`
--

INSERT INTO `alertes_documents` (`id_alerte`, `id_document`, `type_alerte`, `date_alerte`, `statut`, `created_at`, `updated_at`) VALUES
(4, 6, '1_semaine', '2025-02-27', 'active', '2025-02-21 09:12:42', '2025-02-21 09:12:42'),
(5, 7, '2_mois', '2027-09-22', 'active', '2025-02-21 09:19:23', '2025-02-21 09:19:23'),
(6, 7, '1_mois', '2027-10-22', 'active', '2025-02-21 09:19:23', '2025-02-21 09:19:23'),
(7, 7, '1_semaine', '2027-11-14', 'active', '2025-02-21 09:19:23', '2025-02-21 09:19:23'),
(8, 8, '2_mois', '2027-08-21', 'active', '2025-02-21 17:46:21', '2025-02-21 17:46:21'),
(9, 8, '1_mois', '2027-09-20', 'active', '2025-02-21 17:46:21', '2025-02-21 17:46:21'),
(10, 8, '1_semaine', '2027-10-13', 'active', '2025-02-21 17:46:21', '2025-02-21 17:46:21'),
(12, 10, '1_mois', '2025-03-25', 'active', '2025-02-25 11:05:47', '2025-02-25 11:05:47'),
(13, 10, '1_semaine', '2025-04-17', 'active', '2025-02-25 11:05:47', '2025-02-25 11:05:47');

-- --------------------------------------------------------

--
-- Structure de la table `approvisionnements_carburant`
--

CREATE TABLE `approvisionnements_carburant` (
  `id_approvisionnement` bigint(20) UNSIGNED NOT NULL,
  `id_vehicule` bigint(20) UNSIGNED DEFAULT NULL,
  `id_chauffeur` bigint(20) UNSIGNED DEFAULT NULL,
  `date_approvisionnement` datetime NOT NULL,
  `quantite_litres` decimal(10,2) NOT NULL,
  `prix_unitaire` int(11) NOT NULL,
  `prix_total` int(11) NOT NULL,
  `kilometrage` int(11) NOT NULL,
  `station_service` varchar(100) DEFAULT NULL,
  `type_carburant` enum('essence','diesel','hybride') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `approvisionnements_carburant`
--

INSERT INTO `approvisionnements_carburant` (`id_approvisionnement`, `id_vehicule`, `id_chauffeur`, `date_approvisionnement`, `quantite_litres`, `prix_unitaire`, `prix_total`, `kilometrage`, `station_service`, `type_carburant`) VALUES
(8, 14, NULL, '2025-02-20 10:53:00', 1.40, 715, 1000, 60, '', 'diesel'),
(9, 14, NULL, '2025-02-20 10:57:00', 11.19, 715, 8000, 60, 'Shell', 'diesel'),
(10, 14, NULL, '2025-02-20 15:50:00', 6.99, 715, 5000, 60, 'total', 'diesel'),
(11, 14, NULL, '2025-02-21 17:35:00', 6.99, 715, 5000, 60, 'total', 'diesel'),
(12, 16, NULL, '2025-02-22 12:10:00', 5.71, 875, 5000, 120, '', 'essence'),
(13, 17, NULL, '2025-02-25 10:49:00', 11.43, 875, 10000, 150, 'total', 'essence'),
(14, 9, NULL, '2025-02-26 08:19:00', 9.14, 875, 8000, 250, '', 'essence'),
(15, 9, NULL, '2025-02-26 08:19:00', 11.43, 875, 10000, 250, '', 'essence');

-- --------------------------------------------------------

--
-- Structure de la table `chauffeurs`
--

CREATE TABLE `chauffeurs` (
  `id_chauffeur` bigint(20) UNSIGNED NOT NULL,
  `id_utilisateur` bigint(20) UNSIGNED DEFAULT NULL,
  `nom` varchar(255) NOT NULL,
  `prenoms` varchar(255) NOT NULL,
  `date_naissance` date NOT NULL,
  `telephone` varchar(20) NOT NULL,
  `email` varchar(100) NOT NULL,
  `adresse` text NOT NULL,
  `photo_profil` varchar(255) NOT NULL,
  `numero_permis` varchar(50) NOT NULL,
  `type_permis` varchar(20) NOT NULL,
  `date_delivrance_permis` date DEFAULT NULL,
  `date_expiration_permis` date DEFAULT NULL,
  `photo_permis` varchar(255) NOT NULL,
  `date_embauche` date NOT NULL,
  `specialisation` text DEFAULT NULL,
  `statut` enum('disponible','en_course','conge','indisponible') DEFAULT 'disponible',
  `statut_permis` enum('valide','expire','permanant') NOT NULL,
  `vehicule_attribue` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `chauffeurs`
--

INSERT INTO `chauffeurs` (`id_chauffeur`, `id_utilisateur`, `nom`, `prenoms`, `date_naissance`, `telephone`, `email`, `adresse`, `photo_profil`, `numero_permis`, `type_permis`, `date_delivrance_permis`, `date_expiration_permis`, `photo_permis`, `date_embauche`, `specialisation`, `statut`, `statut_permis`, `vehicule_attribue`, `created_at`, `updated_at`) VALUES
(5, NULL, 'KOUASSI', 'JEAN IVES', '2001-05-19', '07 98 54 12 36', 'jean@gmail.com', 'Abobo', '67b73e639d83f_profil-1.jpg', '123456-B', 'A,B,C,D', '2025-02-11', '2025-02-20', '67b73e639daab_permis_conduire.jpg', '2025-01-28', 'Transport de personne VIP', 'disponible', 'expire', 0, '2025-02-20 14:38:27', '2025-02-20 14:39:50'),
(6, NULL, 'koffi', 'SERGE', '1995-02-19', '07 84 52 36 98', 'serg@gmail.com', '8 boulevard Cocody', '67b8bd987afb7_profil-2.jpg', '456789-A', 'A,B', '2023-02-21', '2025-03-01', '67b8bd987b41e_permis_conduire.jpg', '2025-02-06', 'Transport de personne VIP', 'disponible', 'valide', 0, '2025-02-21 17:53:28', '2025-02-21 17:53:28');

-- --------------------------------------------------------

--
-- Structure de la table `documents_administratifs`
--

CREATE TABLE `documents_administratifs` (
  `id_document` bigint(20) UNSIGNED NOT NULL,
  `id_vehicule` bigint(20) UNSIGNED DEFAULT NULL,
  `id_chauffeur` bigint(20) UNSIGNED DEFAULT NULL,
  `id_utilisateur` bigint(20) UNSIGNED DEFAULT NULL,
  `type_document` enum('carte_transport','carte_grise','visite_technique','assurance','carte_stationnement') NOT NULL,
  `numero_document` varchar(50) DEFAULT NULL,
  `date_emission` date NOT NULL,
  `date_expiration` date NOT NULL,
  `fournisseur` varchar(100) DEFAULT NULL,
  `prix` decimal(15,2) DEFAULT NULL,
  `frequence_renouvellement` int(11) DEFAULT NULL,
  `fichier_url` varchar(255) DEFAULT NULL,
  `statut` enum('valide','expire','a_renouveler') NOT NULL,
  `note` text DEFAULT NULL,
  `date_upload` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `documents_administratifs`
--

INSERT INTO `documents_administratifs` (`id_document`, `id_vehicule`, `id_chauffeur`, `id_utilisateur`, `type_document`, `numero_document`, `date_emission`, `date_expiration`, `fournisseur`, `prix`, `frequence_renouvellement`, `fichier_url`, `statut`, `note`, `date_upload`, `created_at`, `updated_at`) VALUES
(6, 9, NULL, NULL, 'carte_transport', '123', '2025-01-28', '2025-03-06', 'Dym', 85000.00, 0, 'doc_67b8438a2daaa_20250221.jpg', 'a_renouveler', 'Note 1', '2025-02-21 09:12:42', '2025-02-21 09:12:42', '2025-02-21 09:12:42'),
(7, 8, NULL, NULL, 'visite_technique', '123', '2025-01-27', '2027-11-21', 'Dym', 8500.00, 0, 'doc_67b8451b863cb_20250221.jpg', 'valide', 'Note 1', '2025-02-21 09:19:23', '2025-02-21 09:19:23', '2025-02-21 09:19:23'),
(8, 16, NULL, NULL, 'carte_transport', '123', '2024-01-21', '2027-10-20', 'Dym', 25000.00, 0, 'doc_67b8bbed924e0_20250221.jpg', 'valide', 'note1', '2025-02-21 17:46:21', '2025-02-21 17:46:21', '2025-02-21 17:46:21'),
(10, 17, NULL, 29, 'carte_transport', '1234', '2025-01-27', '2025-04-24', 'Dym', 45000.00, 0, 'doc_67bda40bb7355_20250225.jpg', 'valide', 'Lorem', '2025-02-25 11:05:47', '2025-02-25 11:05:47', '2025-02-25 11:05:47');

-- --------------------------------------------------------

--
-- Structure de la table `itineraires`
--

CREATE TABLE `itineraires` (
  `id_itineraire` bigint(20) UNSIGNED NOT NULL,
  `id_reservation` bigint(20) UNSIGNED DEFAULT NULL,
  `point_depart` varchar(255) NOT NULL,
  `point_arrivee` varchar(255) NOT NULL,
  `distance_prevue` decimal(10,2) DEFAULT NULL,
  `temps_trajet_prevu` int(11) DEFAULT NULL,
  `points_intermediaires` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `itineraires`
--

INSERT INTO `itineraires` (`id_itineraire`, `id_reservation`, `point_depart`, `point_arrivee`, `distance_prevue`, `temps_trajet_prevu`, `points_intermediaires`) VALUES
(1, 1, 'DYM Manufacture, Cocody', 'Plateau Dokui, Cocody', 7.20, 10, NULL),
(2, 2, 'Abobo, Abobo', 'Marcory, Marcory', 15.70, 20, NULL),
(3, 3, 'DYM Manufacture, Cocody', 'Yopougon, Yopougon', 19.70, 22, NULL),
(4, 4, 'DYM Manufacture, Cocody', 'Cocody, Cocody', 9.20, 13, NULL),
(5, 5, 'Nouvelle Station Petro Ivoire, Cocody', 'Ivoire Trade Center, Cocody', 9.80, 14, NULL),
(6, 6, 'DYM Manufacture, Cocody', 'Yopougon, Yopougon', 22.30, 28, NULL),
(7, 7, 'DYM Manufacture, Cocody', 'Vieux Cocody, Abidjan', 8.70, 11, NULL),
(8, 8, 'DYM Manufacture, Cocody', 'Cocody, Cocody', 10.20, 14, NULL),
(9, 9, 'DYM Manufacture, Cocody', 'Abobo, Abobo', 9.40, 12, NULL),
(10, 10, 'DYM Manufacture, Cocody', 'Yamoussoukro, Yamoussoukro', 242.30, 3, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `journal_activites`
--

CREATE TABLE `journal_activites` (
  `id_activite` bigint(20) UNSIGNED NOT NULL,
  `id_utilisateur` bigint(20) UNSIGNED NOT NULL,
  `type_activite` varchar(50) NOT NULL,
  `description` text NOT NULL,
  `date_activite` datetime DEFAULT current_timestamp(),
  `ip_address` varchar(45) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `journal_activites`
--

INSERT INTO `journal_activites` (`id_activite`, `id_utilisateur`, `type_activite`, `description`, `date_activite`, `ip_address`) VALUES
(110, 29, 'inscription', 'Nouvel utilisateur inscrit', '2025-02-24 14:49:01', '127.0.0.1'),
(113, 29, 'connexion', 'Connexion réussie', '2025-02-24 14:54:31', '127.0.0.1'),
(114, 29, 'deconnexion', 'Déconnexion utilisateur', '2025-02-24 15:16:12', '127.0.0.1'),
(118, 29, 'connexion', 'Connexion réussie', '2025-02-24 15:39:07', '127.0.0.1'),
(119, 29, 'suppression', 'Suppression de l\'utilisateur #17', '2025-02-24 15:39:28', '127.0.0.1'),
(120, 29, 'suppression', 'Suppression de l\'utilisateur #16', '2025-02-24 15:39:33', '127.0.0.1'),
(121, 29, 'suppression', 'Suppression de l\'utilisateur #14', '2025-02-24 15:39:38', '127.0.0.1'),
(122, 29, 'suppression', 'Suppression de l\'utilisateur #13', '2025-02-24 15:39:46', '127.0.0.1'),
(123, 29, 'suppression', 'Suppression de l\'utilisateur #12', '2025-02-24 15:39:51', '127.0.0.1'),
(124, 29, 'suppression', 'Suppression de l\'utilisateur #31', '2025-02-24 15:39:55', '127.0.0.1'),
(125, 29, 'suppression', 'Suppression de l\'utilisateur #30', '2025-02-24 15:39:59', '127.0.0.1'),
(126, 29, 'suppression', 'Suppression de l\'utilisateur #11', '2025-02-24 15:40:02', '127.0.0.1'),
(127, 29, 'suppression', 'Suppression de l\'utilisateur #10', '2025-02-24 15:40:06', '127.0.0.1'),
(128, 29, 'suppression', 'Suppression de l\'utilisateur #9', '2025-02-24 15:40:09', '127.0.0.1'),
(129, 29, 'suppression', 'Suppression de l\'utilisateur #8', '2025-02-24 15:40:13', '127.0.0.1'),
(130, 29, 'création', 'Création de l\'utilisateur Konan Cédric', '2025-02-24 15:41:23', '127.0.0.1'),
(131, 29, 'deconnexion', 'Déconnexion utilisateur', '2025-02-24 15:41:33', '127.0.0.1'),
(132, 32, 'connexion', 'Connexion réussie', '2025-02-24 15:41:56', '127.0.0.1'),
(133, 32, 'deconnexion', 'Déconnexion utilisateur', '2025-02-24 16:53:19', '127.0.0.1'),
(134, 29, 'connexion', 'Connexion réussie', '2025-02-24 16:53:41', '127.0.0.1'),
(135, 29, 'connexion', 'Connexion réussie', '2025-02-24 16:54:07', '127.0.0.1'),
(136, 29, 'modification', 'Modification de l\'utilisateur #32', '2025-02-24 16:59:08', '127.0.0.1'),
(137, 29, 'deconnexion', 'Déconnexion utilisateur', '2025-02-24 16:59:24', '127.0.0.1'),
(138, 32, 'connexion', 'Connexion réussie', '2025-02-24 16:59:40', '127.0.0.1'),
(139, 32, 'deconnexion', 'Déconnexion utilisateur', '2025-02-24 17:20:10', '127.0.0.1'),
(140, 29, 'connexion', 'Connexion réussie', '2025-02-24 17:20:25', '127.0.0.1'),
(141, 29, 'modification', 'Modification de l\'utilisateur #32', '2025-02-24 17:20:39', '127.0.0.1'),
(142, 29, 'deconnexion', 'Déconnexion utilisateur', '2025-02-24 17:20:51', '127.0.0.1'),
(143, 32, 'connexion', 'Connexion réussie', '2025-02-24 17:21:08', '127.0.0.1'),
(144, 32, 'deconnexion', 'Déconnexion utilisateur', '2025-02-24 17:24:00', '127.0.0.1'),
(145, 29, 'connexion', 'Connexion réussie', '2025-02-24 17:24:51', '127.0.0.1'),
(146, 29, 'modification', 'Modification de l\'utilisateur #32', '2025-02-24 17:25:08', '127.0.0.1'),
(147, 29, 'deconnexion', 'Déconnexion utilisateur', '2025-02-24 17:25:16', '127.0.0.1'),
(148, 32, 'connexion', 'Connexion réussie', '2025-02-24 17:25:48', '127.0.0.1'),
(149, 32, 'deconnexion', 'Déconnexion utilisateur', '2025-02-24 17:43:09', '127.0.0.1'),
(150, 29, 'connexion', 'Connexion réussie', '2025-02-24 17:46:19', '127.0.0.1'),
(151, 32, 'connexion', 'Connexion réussie', '2025-02-25 06:40:04', '127.0.0.1'),
(152, 32, 'deconnexion', 'Déconnexion utilisateur', '2025-02-25 06:44:42', '127.0.0.1'),
(153, 29, 'connexion', 'Connexion réussie', '2025-02-25 06:44:56', '127.0.0.1'),
(154, 29, 'deconnexion', 'Déconnexion utilisateur', '2025-02-25 06:45:25', '127.0.0.1'),
(155, 32, 'connexion', 'Connexion réussie', '2025-02-25 06:46:19', '127.0.0.1'),
(156, 32, 'deconnexion', 'Déconnexion utilisateur', '2025-02-25 07:47:34', '127.0.0.1'),
(157, 29, 'connexion', 'Connexion réussie', '2025-02-25 07:47:49', '127.0.0.1'),
(158, 29, 'modification', 'Modification de l\'utilisateur #32', '2025-02-25 07:48:11', '127.0.0.1'),
(159, 29, 'deconnexion', 'Déconnexion utilisateur', '2025-02-25 07:48:40', '127.0.0.1'),
(160, 32, 'connexion', 'Connexion réussie', '2025-02-25 07:53:00', '127.0.0.1'),
(161, 32, 'deconnexion', 'Déconnexion utilisateur', '2025-02-25 07:56:19', '127.0.0.1'),
(162, 29, 'connexion', 'Connexion réussie', '2025-02-25 07:56:36', '127.0.0.1'),
(163, 29, 'modification', 'Modification de l\'utilisateur #32', '2025-02-25 07:56:50', '127.0.0.1'),
(164, 29, 'deconnexion', 'Déconnexion utilisateur', '2025-02-25 07:56:55', '127.0.0.1'),
(165, 32, 'connexion', 'Connexion réussie', '2025-02-25 07:57:12', '127.0.0.1'),
(166, 32, 'deconnexion', 'Déconnexion utilisateur', '2025-02-25 07:59:36', '127.0.0.1'),
(167, 29, 'connexion', 'Connexion réussie', '2025-02-25 08:00:03', '127.0.0.1'),
(168, 29, 'modification', 'Modification de l\'utilisateur #32', '2025-02-25 08:14:08', '127.0.0.1'),
(169, 29, 'deconnexion', 'Déconnexion utilisateur', '2025-02-25 08:24:17', '127.0.0.1'),
(170, 29, 'connexion', 'Connexion réussie', '2025-02-25 08:24:36', '127.0.0.1'),
(171, 29, 'modification', 'Modification de l\'utilisateur #32', '2025-02-25 08:25:18', '127.0.0.1'),
(172, 29, 'deconnexion', 'Déconnexion utilisateur', '2025-02-25 08:25:35', '127.0.0.1'),
(173, 32, 'connexion', 'Connexion réussie', '2025-02-25 08:26:19', '127.0.0.1'),
(174, 32, 'deconnexion', 'Déconnexion utilisateur', '2025-02-25 08:56:58', '127.0.0.1'),
(175, 29, 'connexion', 'Connexion réussie', '2025-02-25 08:57:13', '127.0.0.1'),
(176, 29, 'modification', 'Modification de l\'utilisateur #32', '2025-02-25 08:57:31', '127.0.0.1'),
(177, 29, 'deconnexion', 'Déconnexion utilisateur', '2025-02-25 08:57:36', '127.0.0.1'),
(178, 32, 'connexion', 'Connexion réussie', '2025-02-25 08:57:52', '127.0.0.1'),
(179, 32, 'deconnexion', 'Déconnexion utilisateur', '2025-02-25 09:05:14', '127.0.0.1'),
(180, 29, 'connexion', 'Connexion réussie', '2025-02-25 09:23:59', '127.0.0.1'),
(181, 29, 'deconnexion', 'Déconnexion utilisateur', '2025-02-25 09:36:17', '127.0.0.1'),
(182, 29, 'connexion', 'Connexion réussie', '2025-02-25 09:36:50', '127.0.0.1'),
(183, 29, 'modification', 'Modification de l\'utilisateur #32', '2025-02-25 09:37:07', '127.0.0.1'),
(184, 29, 'deconnexion', 'Déconnexion utilisateur', '2025-02-25 09:37:12', '127.0.0.1'),
(185, 32, 'connexion', 'Connexion réussie', '2025-02-25 09:37:28', '127.0.0.1'),
(186, 32, 'deconnexion', 'Déconnexion utilisateur', '2025-02-25 10:35:57', '127.0.0.1'),
(187, 29, 'connexion', 'Connexion réussie', '2025-02-25 10:36:23', '127.0.0.1'),
(188, 29, 'ajout_vehicule', 'Ajout d\'un nouveau véhicule : Ford Ford602 (Immatriculation: FORD602CI001)', '2025-02-25 10:47:08', '127.0.0.1'),
(189, 29, 'maintenance', 'Ajout d\'une maintenance preventive pour le véhicule ID:17', '2025-02-25 10:47:44', '127.0.0.1'),
(190, 29, 'maintenance', 'Fin de maintenance ID:22 pour le véhicule ID:17 - Coût final: 8000 FCFA', '2025-02-25 10:48:01', '127.0.0.1'),
(191, 29, 'approvisionnement_carburant', 'Approvisionnement de 11.43 litres pour le véhicule Ford Ford602 (FORD602CI001)', '2025-02-25 10:49:16', '127.0.0.1'),
(192, 29, 'delete_document', 'Suppression du document #9 - Carte grise pour le véhicule Ford Ford602 (FORD602CI001)', '2025-02-25 11:04:54', '127.0.0.1'),
(193, 29, 'ajout_document', 'Ajout d\'un document : carte_transport pour le véhicule #17', '2025-02-25 11:05:47', '127.0.0.1'),
(194, 29, 'creation_reservation', 'Nouvelle réservation créée #1 pour Bahi kipre', '2025-02-25 12:06:11', NULL),
(195, 29, 'creation_reservation', 'Nouvelle réservation créée #2 pour Bahi kipre', '2025-02-25 14:35:53', NULL),
(196, 29, 'reservation_validation', 'Validation de la réservation #1', '2025-02-25 14:37:07', '127.0.0.1'),
(197, 29, 'reservation_validation', 'Validation de la réservation #2', '2025-02-25 15:03:17', '127.0.0.1'),
(198, 29, 'creation_reservation', 'Nouvelle réservation créée #3 pour Bahi kipre', '2025-02-25 15:14:19', NULL),
(199, 29, 'reservation_validation', 'Validation de la réservation #3', '2025-02-25 15:16:08', '127.0.0.1'),
(200, 29, 'annulation_course', 'Annulation de la réservation #1 - Motif: autre - Détails: Véhicule en maintenance', '2025-02-25 15:20:29', '127.0.0.1'),
(201, 29, 'creation_reservation', 'Nouvelle réservation créée #4 pour Bahi kipre', '2025-02-25 16:53:18', NULL),
(202, 29, 'debut_course', 'Début de la course #3 - Kilométrage de départ: 75 km', '2025-02-25 16:59:23', '127.0.0.1'),
(203, 29, 'debut_course', 'Début de la course #2 - Kilométrage de départ: 85 km', '2025-02-25 17:10:06', '127.0.0.1'),
(204, 29, 'fin_course', 'Fin de la course #3 - Kilométrage de départ: 75 km, Kilométrage de retour: 85 km, Distance parcourue: 10 km', '2025-02-25 17:10:49', '127.0.0.1'),
(205, 29, 'deconnexion', 'Déconnexion utilisateur', '2025-02-25 17:22:42', '127.0.0.1'),
(206, 29, 'connexion', 'Connexion réussie', '2025-02-25 17:23:58', '127.0.0.1'),
(207, 29, 'modification', 'Modification de l\'utilisateur #32', '2025-02-25 17:24:12', '127.0.0.1'),
(208, 29, 'deconnexion', 'Déconnexion utilisateur', '2025-02-25 17:24:17', '127.0.0.1'),
(209, 32, 'connexion', 'Connexion réussie', '2025-02-25 17:24:37', '127.0.0.1'),
(210, 32, 'creation_reservation', 'Nouvelle réservation créée #5 pour Bahi kipre', '2025-02-25 17:39:29', NULL),
(211, 32, 'deconnexion', 'Déconnexion utilisateur', '2025-02-25 17:39:44', '127.0.0.1'),
(212, 29, 'connexion', 'Connexion réussie', '2025-02-25 17:40:00', '127.0.0.1'),
(213, 29, 'modification', 'Modification de l\'utilisateur #32', '2025-02-25 17:40:11', '127.0.0.1'),
(214, 29, 'deconnexion', 'Déconnexion utilisateur', '2025-02-25 17:40:16', '127.0.0.1'),
(215, 32, 'connexion', 'Connexion réussie', '2025-02-25 17:40:37', '127.0.0.1'),
(216, 32, 'fin_course', 'Fin de la course #2 - Kilométrage de départ: 85 km, Kilométrage de retour: 90 km, Distance parcourue: 5 km', '2025-02-25 17:45:39', '127.0.0.1'),
(217, 32, 'deconnexion', 'Déconnexion utilisateur', '2025-02-25 17:46:03', '127.0.0.1'),
(218, 29, 'connexion', 'Connexion réussie', '2025-02-25 17:46:16', '127.0.0.1'),
(219, 29, 'modification', 'Modification de l\'utilisateur #32', '2025-02-25 17:46:35', '127.0.0.1'),
(220, 29, 'deconnexion', 'Déconnexion utilisateur', '2025-02-25 17:46:40', '127.0.0.1'),
(221, 32, 'connexion', 'Connexion réussie', '2025-02-25 17:46:56', '127.0.0.1'),
(222, 32, 'creation_reservation', 'Nouvelle réservation créée #6 pour Bahi kipre', '2025-02-25 17:48:31', NULL),
(223, 32, 'deconnexion', 'Déconnexion utilisateur', '2025-02-25 17:48:43', '127.0.0.1'),
(224, 29, 'connexion', 'Connexion réussie', '2025-02-25 17:48:54', '127.0.0.1'),
(225, 29, 'modification', 'Modification de l\'utilisateur #32', '2025-02-25 17:49:04', '127.0.0.1'),
(226, 29, 'deconnexion', 'Déconnexion utilisateur', '2025-02-25 17:49:07', '127.0.0.1'),
(227, 32, 'connexion', 'Connexion réussie', '2025-02-25 17:49:25', '127.0.0.1'),
(228, 32, 'deconnexion', 'Déconnexion utilisateur', '2025-02-25 17:50:50', '127.0.0.1'),
(229, 29, 'connexion', 'Connexion réussie', '2025-02-25 17:51:08', '127.0.0.1'),
(230, 29, 'création', 'Création de l\'utilisateur koffi koffi', '2025-02-25 17:52:50', '127.0.0.1'),
(231, 29, 'deconnexion', 'Déconnexion utilisateur', '2025-02-25 17:53:03', '127.0.0.1'),
(232, 33, 'connexion', 'Connexion réussie', '2025-02-25 17:53:18', '127.0.0.1'),
(233, 33, 'creation_reservation', 'Nouvelle réservation créée #7 pour Bahi kipre', '2025-02-25 17:54:19', NULL),
(234, 33, 'deconnexion', 'Déconnexion utilisateur', '2025-02-25 17:54:53', '127.0.0.1'),
(235, 32, 'connexion', 'Connexion réussie', '2025-02-25 17:55:04', '127.0.0.1'),
(236, 32, 'deconnexion', 'Déconnexion utilisateur', '2025-02-25 18:12:34', '127.0.0.1'),
(237, 33, 'connexion', 'Connexion réussie', '2025-02-25 18:12:54', '127.0.0.1'),
(238, 33, 'creation_reservation', 'Nouvelle réservation créée #8 pour Bahi kipre', '2025-02-25 18:13:59', NULL),
(239, 33, 'deconnexion', 'Déconnexion utilisateur', '2025-02-25 18:14:13', '127.0.0.1'),
(240, 32, 'connexion', 'Connexion réussie', '2025-02-25 18:14:28', '127.0.0.1'),
(241, 32, 'deconnexion', 'Déconnexion utilisateur', '2025-02-25 18:15:21', '127.0.0.1'),
(242, 29, 'connexion', 'Connexion réussie', '2025-02-25 18:15:41', '127.0.0.1'),
(243, 29, 'modification', 'Modification de l\'utilisateur #33', '2025-02-25 18:15:59', '127.0.0.1'),
(244, 29, 'deconnexion', 'Déconnexion utilisateur', '2025-02-25 18:16:02', '127.0.0.1'),
(245, 33, 'connexion', 'Connexion réussie', '2025-02-25 18:16:24', '127.0.0.1'),
(246, 33, 'reservation_validation', 'Validation de la réservation #8', '2025-02-25 18:20:11', '127.0.0.1'),
(247, 33, 'reservation_validation', 'Validation de la réservation #7', '2025-02-25 18:20:33', '127.0.0.1'),
(248, 33, 'debut_course', 'Début de la course #7 - Kilométrage de départ: 90 km', '2025-02-25 18:20:47', '127.0.0.1'),
(249, 33, 'deconnexion', 'Déconnexion utilisateur', '2025-02-25 18:21:27', '127.0.0.1'),
(250, 32, 'connexion', 'Connexion réussie', '2025-02-25 18:21:47', '127.0.0.1'),
(251, 32, 'debut_course', 'Début de la course #8 - Kilométrage de départ: 65 km', '2025-02-25 18:22:48', '127.0.0.1'),
(252, 32, 'fin_course', 'Fin de la course #7 - Kilométrage de départ: 90 km, Kilométrage de retour: 100 km, Distance parcourue: 10 km', '2025-02-25 18:23:14', '127.0.0.1'),
(253, 32, 'fin_course', 'Fin de la course #8 - Kilométrage de départ: 65 km, Kilométrage de retour: 85 km, Distance parcourue: 20 km', '2025-02-25 19:01:44', '127.0.0.1'),
(254, 32, 'deconnexion', 'Déconnexion utilisateur', '2025-02-25 19:02:17', '127.0.0.1'),
(255, 34, 'inscription', 'Nouvel utilisateur inscrit', '2025-02-25 19:03:18', '127.0.0.1'),
(256, 34, 'connexion', 'Connexion réussie', '2025-02-25 19:03:33', '127.0.0.1'),
(257, 34, 'creation_reservation', 'Nouvelle réservation créée #9 pour Traore Nouveau', '2025-02-25 19:05:14', NULL),
(258, 34, 'deconnexion', 'Déconnexion utilisateur', '2025-02-25 19:05:24', '127.0.0.1'),
(259, 33, 'connexion', 'Connexion réussie', '2025-02-25 19:05:47', '127.0.0.1'),
(260, 33, 'reservation_validation', 'Validation de la réservation #9', '2025-02-25 19:06:05', '127.0.0.1'),
(261, 33, 'reservation_validation', 'Validation de la réservation #6', '2025-02-25 19:06:14', '127.0.0.1'),
(262, 33, 'deconnexion', 'Déconnexion utilisateur', '2025-02-25 19:06:47', '127.0.0.1'),
(263, 32, 'connexion', 'Connexion réussie', '2025-02-25 19:07:16', '127.0.0.1'),
(264, 32, 'debut_course', 'Début de la course #6 - Kilométrage de départ: 100 km', '2025-02-25 19:07:32', '127.0.0.1'),
(265, 32, 'fin_course', 'Fin de la course #6 - Kilométrage de départ: 100 km, Kilométrage de retour: 200 km, Distance parcourue: 100 km', '2025-02-25 19:07:50', '127.0.0.1'),
(266, 32, 'debut_course', 'Début de la course #9 - Kilométrage de départ: 85 km', '2025-02-25 19:08:10', '127.0.0.1'),
(267, 32, 'fin_course', 'Fin de la course #9 - Kilométrage de départ: 85 km, Kilométrage de retour: 100 km, Distance parcourue: 15 km', '2025-02-25 19:08:41', '127.0.0.1'),
(268, 32, 'deconnexion', 'Déconnexion utilisateur', '2025-02-25 19:08:48', '127.0.0.1'),
(269, 29, 'connexion', 'Connexion réussie', '2025-02-25 19:09:07', '127.0.0.1'),
(270, 29, 'connexion', 'Connexion réussie', '2025-02-26 07:16:18', '127.0.0.1'),
(271, 29, 'deconnexion', 'Déconnexion utilisateur', '2025-02-26 08:08:05', '127.0.0.1'),
(272, 34, 'connexion', 'Connexion réussie', '2025-02-26 08:08:50', '127.0.0.1'),
(273, 34, 'creation_reservation', 'Nouvelle réservation créée #10 pour Bahi kipre', '2025-02-26 08:10:35', NULL),
(274, 34, 'deconnexion', 'Déconnexion utilisateur', '2025-02-26 08:10:58', '127.0.0.1'),
(275, 33, 'connexion', 'Connexion réussie', '2025-02-26 08:11:16', '127.0.0.1'),
(276, 33, 'reservation_validation', 'Validation de la réservation #10', '2025-02-26 08:12:04', '127.0.0.1'),
(277, 33, 'reservation_validation', 'Validation de la réservation #5', '2025-02-26 08:12:31', '127.0.0.1'),
(278, 33, 'deconnexion', 'Déconnexion utilisateur', '2025-02-26 08:12:46', '127.0.0.1'),
(279, 32, 'connexion', 'Connexion réussie', '2025-02-26 08:13:00', '127.0.0.1'),
(280, 32, 'debut_course', 'Début de la course #10 - Kilométrage de départ: 85 km', '2025-02-26 08:14:29', '127.0.0.1'),
(281, 32, 'debut_course', 'Début de la course #5 - Kilométrage de départ: 100 km', '2025-02-26 08:14:42', '127.0.0.1'),
(282, 32, 'fin_course', 'Fin de la course #10 - Kilométrage de départ: 85 km, Kilométrage de retour: 150 km, Distance parcourue: 65 km', '2025-02-26 08:15:07', '127.0.0.1'),
(283, 32, 'fin_course', 'Fin de la course #5 - Kilométrage de départ: 100 km, Kilométrage de retour: 250 km, Distance parcourue: 150 km', '2025-02-26 08:15:29', '127.0.0.1'),
(284, 32, 'deconnexion', 'Déconnexion utilisateur', '2025-02-26 08:15:54', '127.0.0.1'),
(285, 29, 'connexion', 'Connexion réussie', '2025-02-26 08:16:06', '127.0.0.1'),
(286, 29, 'approvisionnement_carburant', 'Approvisionnement de 9.14 litres pour le véhicule Peugeot 308 (2345CD01)', '2025-02-26 08:19:39', '127.0.0.1'),
(287, 29, 'approvisionnement_carburant', 'Approvisionnement de 11.43 litres pour le véhicule Peugeot 308 (2345CD01)', '2025-02-26 08:19:53', '127.0.0.1');

-- --------------------------------------------------------

--
-- Structure de la table `maintenances`
--

CREATE TABLE `maintenances` (
  `id_maintenance` bigint(20) UNSIGNED NOT NULL,
  `id_vehicule` bigint(20) UNSIGNED DEFAULT NULL,
  `type_maintenance` enum('preventive','corrective','revision') NOT NULL,
  `description` text NOT NULL,
  `date_debut` date NOT NULL,
  `date_demarrage` timestamp NULL DEFAULT NULL,
  `date_fin_prevue` date NOT NULL,
  `date_fin_effective` date DEFAULT NULL,
  `cout` decimal(15,2) DEFAULT NULL,
  `kilometrage` int(11) DEFAULT NULL,
  `prestataire` varchar(100) DEFAULT NULL,
  `statut` enum('planifiee','en_cours','terminee','annulee') DEFAULT 'planifiee',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `maintenances`
--

INSERT INTO `maintenances` (`id_maintenance`, `id_vehicule`, `type_maintenance`, `description`, `date_debut`, `date_demarrage`, `date_fin_prevue`, `date_fin_effective`, `cout`, `kilometrage`, `prestataire`, `statut`, `created_at`, `updated_at`) VALUES
(19, 14, 'preventive', 'Nettoyage du moteur\n\nNotes finales (20/02/2025): Bien 10/10', '2025-02-20', '2025-02-20 09:44:15', '2025-02-21', '2025-02-20', 15000.00, 60, 'Mécanicien Touré', 'terminee', '2025-02-20 09:44:09', '2025-02-20 09:44:36'),
(20, 9, 'corrective', 'Visite \n\nNotes finales (20/02/2025): Mauvais travail', '2025-02-20', '2025-02-20 09:45:31', '2025-02-27', '2025-02-20', 8000.00, 65, 'Mécanicien Touré', 'terminee', '2025-02-20 09:45:26', '2025-02-20 09:45:46'),
(21, 14, 'preventive', 'Visite garage', '2025-02-21', '2025-02-21 17:34:45', '2025-02-28', NULL, NULL, 60, 'Mécanicien Touré', 'en_cours', '2025-02-21 17:34:07', '2025-02-21 17:34:45'),
(22, 17, 'preventive', 'lorem\n\nNotes finales (25/02/2025): Bien fait 10/10', '2025-02-25', '2025-02-25 10:47:48', '2025-03-04', '2025-02-25', 8000.00, 150, 'Mécanicien Touré', 'terminee', '2025-02-25 10:47:44', '2025-02-25 10:48:01');

-- --------------------------------------------------------

--
-- Structure de la table `notifications_lues`
--

CREATE TABLE `notifications_lues` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `id_utilisateur` bigint(20) UNSIGNED NOT NULL,
  `type_notification` varchar(50) NOT NULL,
  `id_reference` bigint(20) UNSIGNED NOT NULL,
  `date_lecture` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `parametres_systeme`
--

CREATE TABLE `parametres_systeme` (
  `id_parametre` bigint(20) UNSIGNED NOT NULL,
  `cle` varchar(50) NOT NULL,
  `valeur` text NOT NULL,
  `description` text DEFAULT NULL,
  `date_modification` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `parametres_systeme`
--

INSERT INTO `parametres_systeme` (`id_parametre`, `cle`, `valeur`, `description`, `date_modification`) VALUES
(1, 'delai_alerte_document_1', '60', 'Délai d\'alerte pour les documents (en jours) - 2 mois', '2025-02-17 07:49:41'),
(2, 'delai_alerte_document_2', '30', 'Délai d\'alerte pour les documents (en jours) - 1 mois', '2025-02-17 07:49:41'),
(3, 'delai_alerte_document_3', '7', 'Délai d\'alerte pour les documents (en jours) - 1 semaine', '2025-02-17 07:49:41');

-- --------------------------------------------------------

--
-- Structure de la table `reservations_vehicules`
--

CREATE TABLE `reservations_vehicules` (
  `id_reservation` bigint(20) UNSIGNED NOT NULL,
  `id_utilisateur` bigint(20) UNSIGNED DEFAULT NULL,
  `id_vehicule` bigint(20) UNSIGNED DEFAULT NULL,
  `id_chauffeur` bigint(20) UNSIGNED DEFAULT NULL,
  `demandeur` varchar(255) NOT NULL,
  `date_demande` datetime DEFAULT current_timestamp(),
  `date_depart` datetime NOT NULL,
  `date_retour_prevue` datetime NOT NULL,
  `date_retour_effective` datetime DEFAULT NULL,
  `nombre_passagers` int(11) NOT NULL,
  `type_chargement` text DEFAULT NULL,
  `km_depart` int(11) DEFAULT NULL,
  `km_retour` int(11) DEFAULT NULL,
  `statut` enum('en_attente','validee','en_cours','terminee','annulee') DEFAULT 'en_attente',
  `priorite` int(11) DEFAULT 0,
  `note` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `reservations_vehicules`
--

INSERT INTO `reservations_vehicules` (`id_reservation`, `id_utilisateur`, `id_vehicule`, `id_chauffeur`, `demandeur`, `date_demande`, `date_depart`, `date_retour_prevue`, `date_retour_effective`, `nombre_passagers`, `type_chargement`, `km_depart`, `km_retour`, `statut`, `priorite`, `note`) VALUES
(1, 29, 9, 6, 'Bahi kipre', '2025-02-25 12:06:11', '2025-02-25 12:07:00', '2025-02-25 17:09:00', NULL, 5, NULL, NULL, NULL, 'annulee', 1, 'Annulation le 2025-02-25 15:20:29\nMotif: autre\nDétails: Véhicule en maintenance'),
(2, 29, 12, 6, 'Bahi kipre', '2025-02-25 14:35:53', '2025-02-26 14:35:00', '2025-02-26 15:33:00', NULL, 5, NULL, 85, 90, 'terminee', 1, ''),
(3, 29, 8, 6, 'Bahi kipre', '2025-02-25 15:14:19', '2025-02-26 07:14:00', '2025-02-26 12:18:00', NULL, 5, NULL, 75, 85, 'terminee', 1, 'bien'),
(4, 29, 13, NULL, 'Bahi kipre', '2025-02-25 16:53:18', '2025-02-25 18:53:00', '2025-02-25 19:54:00', NULL, 5, NULL, NULL, NULL, 'en_attente', 0, 'Visite du chantier Famille Bahi'),
(5, 32, 9, 6, 'Bahi kipre', '2025-02-25 17:39:29', '2025-02-26 17:36:00', '2025-02-26 21:40:00', NULL, 5, NULL, 100, 250, 'terminee', 2, ''),
(6, 32, 12, 5, 'Bahi kipre', '2025-02-25 17:48:31', '2025-02-26 07:03:00', '2025-02-26 17:47:00', NULL, 5, NULL, 100, 200, 'terminee', 1, ''),
(7, 33, 12, 6, 'Bahi kipre', '2025-02-25 17:54:19', '2025-02-25 19:55:00', '2025-02-25 22:58:00', NULL, 5, NULL, 90, 100, 'terminee', 1, ''),
(8, 33, 9, 6, 'Bahi kipre', '2025-02-25 18:13:59', '2025-02-26 08:14:00', '2025-02-26 17:17:00', NULL, 5, NULL, 65, 85, 'terminee', 1, ''),
(9, 34, 9, 6, 'Traore Nouveau', '2025-02-25 19:05:14', '2025-02-26 08:09:00', '2025-02-26 17:00:00', NULL, 5, NULL, 85, 100, 'terminee', 1, ''),
(10, 34, 8, 5, 'Bahi kipre', '2025-02-26 08:10:35', '2025-02-26 08:11:00', '2025-02-26 12:09:00', NULL, 5, NULL, 85, 150, 'terminee', 1, 'Bien');

-- --------------------------------------------------------

--
-- Structure de la table `utilisateurs`
--

CREATE TABLE `utilisateurs` (
  `id_utilisateur` bigint(20) UNSIGNED NOT NULL,
  `nom` varchar(50) NOT NULL,
  `prenom` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `mot_de_passe` varchar(255) NOT NULL,
  `telephone` varchar(20) DEFAULT NULL,
  `role` enum('administrateur','gestionnaire','validateur','utilisateur') NOT NULL,
  `date_creation` datetime DEFAULT current_timestamp(),
  `actif` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `utilisateurs`
--

INSERT INTO `utilisateurs` (`id_utilisateur`, `nom`, `prenom`, `email`, `mot_de_passe`, `telephone`, `role`, `date_creation`, `actif`) VALUES
(29, 'Bahi', 'Kipre', 'bahii02.example@gmail.com', '$2y$10$W4U.9T700c1VlUVJQjDcnuLLfBdca/CmXW.QXqMfgolvDVMp/eu8W', '07 67 37 69 20', 'administrateur', '2025-02-24 14:49:01', 1),
(32, 'Konan', 'Cédric', 'konan@gmail.com', '$2y$10$/gsQb6.EEf0g2xGMR5duhObHI/THRY6unovRlgS96DBUjBSWYElEW', '07 67 37 69 20', 'validateur', '2025-02-24 15:41:23', 1),
(33, 'koffi', 'koffi', 'koffi@exemple.ci', '$2y$10$iWzKC9dBFiA5JjmPHYesm.ultxUuLXoHi7BHlh0pLcDRwkLGhDiZu', '07 67 37 69 20', 'gestionnaire', '2025-02-25 17:52:50', 1),
(34, 'Malick', 'Malick', 'malick@gmail.com', '$2y$10$CizYHZj6P4QTYUpLO6VFCuipXvEDmQNsvSEub9rTPe.bZ.UX7goP2', '07 89 65 47 85', 'utilisateur', '2025-02-25 19:03:18', 1);

-- --------------------------------------------------------

--
-- Structure de la table `vehicules`
--

CREATE TABLE `vehicules` (
  `id_vehicule` bigint(20) UNSIGNED NOT NULL,
  `id_zone` bigint(20) UNSIGNED NOT NULL,
  `immatriculation` varchar(20) NOT NULL,
  `marque` varchar(50) NOT NULL,
  `modele` varchar(50) NOT NULL,
  `logo_marque_vehicule` varchar(255) NOT NULL,
  `annee_mise_en_service` int(11) DEFAULT NULL,
  `type_vehicule` enum('utilitaire','berline','camion','bus') NOT NULL,
  `capacite_passagers` int(11) NOT NULL,
  `capacite_charge_kg` decimal(10,2) DEFAULT NULL,
  `type_carburant` enum('Super','Gasoil') NOT NULL,
  `kilometrage_actuel` int(11) DEFAULT 0,
  `statut` enum('disponible','en_course','maintenance','hors_service') DEFAULT 'disponible',
  `date_acquisition` date DEFAULT NULL,
  `prix_acquisition` decimal(15,2) DEFAULT NULL,
  `note` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `vehicules`
--

INSERT INTO `vehicules` (`id_vehicule`, `id_zone`, `immatriculation`, `marque`, `modele`, `logo_marque_vehicule`, `annee_mise_en_service`, `type_vehicule`, `capacite_passagers`, `capacite_charge_kg`, `type_carburant`, `kilometrage_actuel`, `statut`, `date_acquisition`, `prix_acquisition`, `note`, `created_at`, `updated_at`) VALUES
(8, 2, '1234AB01', 'Renault', 'Clio IV', 'logo_67b60131a9312.png', NULL, 'utilitaire', 5, NULL, 'Super', 150, 'disponible', NULL, NULL, NULL, '2025-02-19 16:05:05', '2025-02-20 09:35:51'),
(9, 1, '2345CD01', 'Peugeot', '308', 'logo_67b602573c8e1.png', NULL, 'berline', 5, NULL, 'Super', 250, 'disponible', NULL, NULL, NULL, '2025-02-19 16:09:59', '2025-02-26 08:19:53'),
(10, 4, '3456EF01', 'Citroën', 'C3', 'logo_67b602dfa09c1.jpg', NULL, 'camion', 10, NULL, 'Gasoil', 50, 'disponible', NULL, NULL, NULL, '2025-02-19 16:12:15', '2025-02-20 10:03:26'),
(11, 5, '4567GH01', 'Ford', 'Focus', 'logo_67b60333b742c.png', NULL, 'bus', 30, NULL, 'Gasoil', 90, 'disponible', NULL, NULL, NULL, '2025-02-19 16:13:39', '2025-02-19 16:13:39'),
(12, 6, '5678IJ01', 'Volkswagen', 'Golf', 'logo_67b603beb9c96.jpg', NULL, 'berline', 5, NULL, 'Gasoil', 200, 'disponible', NULL, NULL, NULL, '2025-02-19 16:15:58', '2025-02-19 16:15:58'),
(13, 7, '6789KL01', 'Mercedes', 'Classe A', 'logo_67b60419a3922.jpeg', NULL, 'utilitaire', 5, NULL, 'Super', 45, 'disponible', NULL, NULL, NULL, '2025-02-19 16:17:29', '2025-02-19 16:17:29'),
(14, 8, '7890MN01', 'BMW', 'Série 1', 'logo_67b6049522217.jpg', NULL, 'berline', 5, NULL, 'Gasoil', 60, 'maintenance', NULL, NULL, NULL, '2025-02-19 16:19:33', '2025-02-21 17:35:21'),
(16, 2, '12547', 'Kia', 'Kia01', 'logo_67b8bb853110f.png', NULL, 'utilitaire', 6, NULL, 'Super', 120, 'disponible', NULL, NULL, NULL, '2025-02-21 17:44:37', '2025-02-22 12:10:11'),
(17, 2, 'FORD602CI001', 'Ford', 'Ford602', 'logo_67bd9facec949.png', NULL, 'utilitaire', 5, NULL, 'Super', 150, 'disponible', NULL, NULL, NULL, '2025-02-25 10:47:08', '2025-02-25 10:49:16');

-- --------------------------------------------------------

--
-- Structure de la table `zone_vehicules`
--

CREATE TABLE `zone_vehicules` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nom_zone` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `zone_vehicules`
--

INSERT INTO `zone_vehicules` (`id`, `nom_zone`, `description`, `created_at`, `updated_at`) VALUES
(1, 'Abobo', NULL, '2025-02-17 15:29:34', '2025-02-17 15:29:34'),
(2, 'Dym CHU Angré', NULL, '2025-02-18 07:01:15', '2025-02-18 07:01:15'),
(3, 'Cocody', NULL, '2025-02-18 10:50:51', '2025-02-18 10:50:51'),
(4, 'Plateau', NULL, '2025-02-18 11:13:10', '2025-02-18 11:13:10'),
(5, 'Cocody Faya', NULL, '2025-02-19 16:13:36', '2025-02-19 16:13:36'),
(6, 'Yopougon', NULL, '2025-02-19 16:15:55', '2025-02-19 16:15:55'),
(7, 'Plateau Dodui', NULL, '2025-02-19 16:17:26', '2025-02-19 16:17:26'),
(8, 'San-Pédro', NULL, '2025-02-19 16:19:30', '2025-02-19 16:19:30'),
(9, 'Oume', NULL, '2025-02-20 16:22:13', '2025-02-20 16:22:13'),
(10, 'ananeraie', NULL, '2025-02-20 16:26:03', '2025-02-20 16:26:03');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `alertes_documents`
--
ALTER TABLE `alertes_documents`
  ADD PRIMARY KEY (`id_alerte`),
  ADD KEY `alertes_documents_ibfk_1` (`id_document`),
  ADD KEY `idx_alertes_statut` (`statut`),
  ADD KEY `idx_alertes_date` (`date_alerte`);

--
-- Index pour la table `approvisionnements_carburant`
--
ALTER TABLE `approvisionnements_carburant`
  ADD PRIMARY KEY (`id_approvisionnement`),
  ADD KEY `approvisionnements_carburant_ibfk_1` (`id_chauffeur`),
  ADD KEY `approvisionnements_carburant_ibfk_2` (`id_vehicule`);

--
-- Index pour la table `chauffeurs`
--
ALTER TABLE `chauffeurs`
  ADD PRIMARY KEY (`id_chauffeur`),
  ADD UNIQUE KEY `numero_permis` (`numero_permis`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_chauffeurs_statut` (`statut`),
  ADD KEY `id_utilisateur` (`id_utilisateur`);

--
-- Index pour la table `documents_administratifs`
--
ALTER TABLE `documents_administratifs`
  ADD PRIMARY KEY (`id_document`),
  ADD KEY `idx_documents_expiration` (`date_expiration`),
  ADD KEY `documents_administratifs_ibfk_1` (`id_chauffeur`),
  ADD KEY `documents_administratifs_ibfk_3` (`id_vehicule`),
  ADD KEY `id_utilisateur` (`id_utilisateur`);

--
-- Index pour la table `itineraires`
--
ALTER TABLE `itineraires`
  ADD PRIMARY KEY (`id_itineraire`),
  ADD KEY `id_reservation` (`id_reservation`);

--
-- Index pour la table `journal_activites`
--
ALTER TABLE `journal_activites`
  ADD PRIMARY KEY (`id_activite`),
  ADD KEY `id_utilisateur` (`id_utilisateur`);

--
-- Index pour la table `maintenances`
--
ALTER TABLE `maintenances`
  ADD PRIMARY KEY (`id_maintenance`),
  ADD KEY `maintenances_ibfk_1` (`id_vehicule`);

--
-- Index pour la table `notifications_lues`
--
ALTER TABLE `notifications_lues`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `utilisateur_notification` (`id_utilisateur`,`type_notification`,`id_reference`),
  ADD KEY `id_utilisateur` (`id_utilisateur`);

--
-- Index pour la table `parametres_systeme`
--
ALTER TABLE `parametres_systeme`
  ADD PRIMARY KEY (`id_parametre`),
  ADD UNIQUE KEY `cle` (`cle`);

--
-- Index pour la table `reservations_vehicules`
--
ALTER TABLE `reservations_vehicules`
  ADD PRIMARY KEY (`id_reservation`),
  ADD KEY `idx_reservations_dates` (`date_depart`,`date_retour_prevue`),
  ADD KEY `reservations_ibfk_2` (`id_utilisateur`),
  ADD KEY `reservations_ibfk_3` (`id_vehicule`),
  ADD KEY `reservations_ibfk_1` (`id_chauffeur`);

--
-- Index pour la table `utilisateurs`
--
ALTER TABLE `utilisateurs`
  ADD PRIMARY KEY (`id_utilisateur`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Index pour la table `vehicules`
--
ALTER TABLE `vehicules`
  ADD PRIMARY KEY (`id_vehicule`),
  ADD UNIQUE KEY `immatriculation` (`immatriculation`),
  ADD KEY `idx_vehicules_statut` (`statut`),
  ADD KEY `id_zone` (`id_zone`) USING BTREE;

--
-- Index pour la table `zone_vehicules`
--
ALTER TABLE `zone_vehicules`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `alertes_documents`
--
ALTER TABLE `alertes_documents`
  MODIFY `id_alerte` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT pour la table `approvisionnements_carburant`
--
ALTER TABLE `approvisionnements_carburant`
  MODIFY `id_approvisionnement` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT pour la table `chauffeurs`
--
ALTER TABLE `chauffeurs`
  MODIFY `id_chauffeur` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT pour la table `documents_administratifs`
--
ALTER TABLE `documents_administratifs`
  MODIFY `id_document` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT pour la table `itineraires`
--
ALTER TABLE `itineraires`
  MODIFY `id_itineraire` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT pour la table `journal_activites`
--
ALTER TABLE `journal_activites`
  MODIFY `id_activite` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=288;

--
-- AUTO_INCREMENT pour la table `maintenances`
--
ALTER TABLE `maintenances`
  MODIFY `id_maintenance` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT pour la table `notifications_lues`
--
ALTER TABLE `notifications_lues`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `parametres_systeme`
--
ALTER TABLE `parametres_systeme`
  MODIFY `id_parametre` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pour la table `reservations_vehicules`
--
ALTER TABLE `reservations_vehicules`
  MODIFY `id_reservation` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT pour la table `utilisateurs`
--
ALTER TABLE `utilisateurs`
  MODIFY `id_utilisateur` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT pour la table `vehicules`
--
ALTER TABLE `vehicules`
  MODIFY `id_vehicule` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT pour la table `zone_vehicules`
--
ALTER TABLE `zone_vehicules`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `alertes_documents`
--
ALTER TABLE `alertes_documents`
  ADD CONSTRAINT `alertes_documents_ibfk_1` FOREIGN KEY (`id_document`) REFERENCES `documents_administratifs` (`id_document`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `approvisionnements_carburant`
--
ALTER TABLE `approvisionnements_carburant`
  ADD CONSTRAINT `approvisionnements_carburant_ibfk_1` FOREIGN KEY (`id_chauffeur`) REFERENCES `chauffeurs` (`id_chauffeur`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `approvisionnements_carburant_ibfk_2` FOREIGN KEY (`id_vehicule`) REFERENCES `vehicules` (`id_vehicule`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `chauffeurs`
--
ALTER TABLE `chauffeurs`
  ADD CONSTRAINT `chauffeurs_ibfk_1` FOREIGN KEY (`id_utilisateur`) REFERENCES `utilisateurs` (`id_utilisateur`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Contraintes pour la table `documents_administratifs`
--
ALTER TABLE `documents_administratifs`
  ADD CONSTRAINT `documents_administratifs_ibfk_1` FOREIGN KEY (`id_chauffeur`) REFERENCES `chauffeurs` (`id_chauffeur`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `documents_administratifs_ibfk_2` FOREIGN KEY (`id_utilisateur`) REFERENCES `utilisateurs` (`id_utilisateur`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `documents_administratifs_ibfk_3` FOREIGN KEY (`id_vehicule`) REFERENCES `vehicules` (`id_vehicule`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `itineraires`
--
ALTER TABLE `itineraires`
  ADD CONSTRAINT `itineraires_ibfk_1` FOREIGN KEY (`id_reservation`) REFERENCES `reservations_vehicules` (`id_reservation`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `journal_activites`
--
ALTER TABLE `journal_activites`
  ADD CONSTRAINT `journal_activites_ibfk_1` FOREIGN KEY (`id_utilisateur`) REFERENCES `utilisateurs` (`id_utilisateur`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `maintenances`
--
ALTER TABLE `maintenances`
  ADD CONSTRAINT `maintenances_ibfk_1` FOREIGN KEY (`id_vehicule`) REFERENCES `vehicules` (`id_vehicule`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `notifications_lues`
--
ALTER TABLE `notifications_lues`
  ADD CONSTRAINT `notifications_lues_ibfk_1` FOREIGN KEY (`id_utilisateur`) REFERENCES `utilisateurs` (`id_utilisateur`) ON DELETE CASCADE;

--
-- Contraintes pour la table `reservations_vehicules`
--
ALTER TABLE `reservations_vehicules`
  ADD CONSTRAINT `reservations_vehicules_ibfk_1` FOREIGN KEY (`id_chauffeur`) REFERENCES `chauffeurs` (`id_chauffeur`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `reservations_vehicules_ibfk_2` FOREIGN KEY (`id_utilisateur`) REFERENCES `utilisateurs` (`id_utilisateur`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `reservations_vehicules_ibfk_3` FOREIGN KEY (`id_vehicule`) REFERENCES `vehicules` (`id_vehicule`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `vehicules`
--
ALTER TABLE `vehicules`
  ADD CONSTRAINT `vehicules_ibfk_1` FOREIGN KEY (`id_zone`) REFERENCES `zone_vehicules` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
