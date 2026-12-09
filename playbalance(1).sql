-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1:3308
-- Généré le : mer. 09 déc. 2026 à 14:30
-- Version du serveur : 9.1.0
-- Version de PHP : 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `playbalance`
--

-- --------------------------------------------------------

--
-- Structure de la table `comptes_plateformes`
--

DROP TABLE IF EXISTS `comptes_plateformes`;
CREATE TABLE IF NOT EXISTS `comptes_plateformes` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `profil_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `plateforme_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `identifiant_externe` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `actif` tinyint(1) NOT NULL DEFAULT '1',
  `derniere_synchro_le` datetime(3) DEFAULT NULL,
  `cree_le` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  PRIMARY KEY (`id`),
  UNIQUE KEY `compte_unique` (`profil_id`,`plateforme_id`,`identifiant_externe`),
  KEY `fk_cp_plateforme` (`plateforme_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `conseils`
--

DROP TABLE IF EXISTS `conseils`;
CREATE TABLE IF NOT EXISTS `conseils` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `profil_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `texte` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `categorie` enum('pause','objectif','horaire') COLLATE utf8mb4_unicode_ci NOT NULL,
  `version_consignes` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `statut` enum('nouveau','suivi','ignoré') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'nouveau',
  `note` tinyint DEFAULT NULL,
  `note_le` datetime(3) DEFAULT NULL,
  `cree_le` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  PRIMARY KEY (`id`),
  KEY `profil_id` (`profil_id`)
) ;

-- --------------------------------------------------------

--
-- Structure de la table `jetons_plateformes`
--

DROP TABLE IF EXISTS `jetons_plateformes`;
CREATE TABLE IF NOT EXISTS `jetons_plateformes` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `compte_plateforme_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jeton_acces` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `expire_le` datetime(3) DEFAULT NULL,
  `cree_le` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  PRIMARY KEY (`id`),
  UNIQUE KEY `compte_plateforme_id` (`compte_plateforme_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `jeux`
--

DROP TABLE IF EXISTS `jeux`;
CREATE TABLE IF NOT EXISTS `jeux` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nom` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `genre` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image_url` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cree_le` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  PRIMARY KEY (`id`),
  UNIQUE KEY `nom` (`nom`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `jeux`
--

INSERT INTO `jeux` (`id`, `nom`, `genre`, `image_url`, `cree_le`) VALUES
('435e1e06-f3db-11f1-a3aa-9f23d1adefa7', 'Fortnite', 'Battle royale', NULL, '2026-12-09 15:17:27.881'),
('435e2144-f3db-11f1-a3aa-9f23d1adefa7', 'Minecraft', 'Bac à sable', NULL, '2026-12-09 15:17:27.881'),
('435e225a-f3db-11f1-a3aa-9f23d1adefa7', 'Counter-Strike 2', 'Tir tactique', NULL, '2026-12-09 15:17:27.881'),
('435e22bc-f3db-11f1-a3aa-9f23d1adefa7', 'Dota 2', 'MOBA', NULL, '2026-12-09 15:17:27.881'),
('435e2311-f3db-11f1-a3aa-9f23d1adefa7', 'Apex Legends', 'Battle royale', NULL, '2026-12-09 15:17:27.881'),
('435e2362-f3db-11f1-a3aa-9f23d1adefa7', 'Rocket League', 'Sport', NULL, '2026-12-09 15:17:27.881'),
('435e23b1-f3db-11f1-a3aa-9f23d1adefa7', 'Elden Ring', 'Action-RPG', NULL, '2026-12-09 15:17:27.881'),
('435e23fe-f3db-11f1-a3aa-9f23d1adefa7', 'Baldur\'s Gate 3', 'RPG', NULL, '2026-12-09 15:17:27.881'),
('435e244f-f3db-11f1-a3aa-9f23d1adefa7', 'Stardew Valley', 'Simulation', NULL, '2026-12-09 15:17:27.881'),
('435e249d-f3db-11f1-a3aa-9f23d1adefa7', 'Grand Theft Auto V', 'Action-aventure', NULL, '2026-12-09 15:17:27.881'),
('435e24e6-f3db-11f1-a3aa-9f23d1adefa7', 'Cyberpunk 2077', 'Action-RPG', NULL, '2026-12-09 15:17:27.881'),
('435e2532-f3db-11f1-a3aa-9f23d1adefa7', 'Hades', 'Rogue-like', NULL, '2026-12-09 15:17:27.881'),
('435e257c-f3db-11f1-a3aa-9f23d1adefa7', 'The Witcher 3', 'RPG', NULL, '2026-12-09 15:17:27.881'),
('435e25c6-f3db-11f1-a3aa-9f23d1adefa7', 'EA Sports FC', 'Sport', NULL, '2026-12-09 15:17:27.881'),
('435e260d-f3db-11f1-a3aa-9f23d1adefa7', 'Mario Kart 8 Deluxe', 'Course', NULL, '2026-12-09 15:17:27.881'),
('435e2656-f3db-11f1-a3aa-9f23d1adefa7', 'Animal Crossing: New Horizons', 'Simulation', NULL, '2026-12-09 15:17:27.881'),
('435e269e-f3db-11f1-a3aa-9f23d1adefa7', 'Genshin Impact', 'Action-RPG', NULL, '2026-12-09 15:17:27.881'),
('435e2723-f3db-11f1-a3aa-9f23d1adefa7', 'Clash Royale', 'Stratégie', NULL, '2026-12-09 15:17:27.881'),
('435e2772-f3db-11f1-a3aa-9f23d1adefa7', 'Brawl Stars', 'Action', NULL, '2026-12-09 15:17:27.881'),
('435e27be-f3db-11f1-a3aa-9f23d1adefa7', 'Candy Crush Saga', 'Puzzle', NULL, '2026-12-09 15:17:27.881');

-- --------------------------------------------------------

--
-- Structure de la table `jeux_plateformes`
--

DROP TABLE IF EXISTS `jeux_plateformes`;
CREATE TABLE IF NOT EXISTS `jeux_plateformes` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jeu_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `plateforme_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `identifiant_externe` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cree_le` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  PRIMARY KEY (`id`),
  UNIQUE KEY `jeu_plateforme` (`jeu_id`,`plateforme_id`),
  KEY `plateforme_id` (`plateforme_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `jeux_plateformes`
--

INSERT INTO `jeux_plateformes` (`id`, `jeu_id`, `plateforme_id`, `identifiant_externe`, `cree_le`) VALUES
('4385bb24-f3db-11f1-a3aa-9f23d1adefa7', '435e1e06-f3db-11f1-a3aa-9f23d1adefa7', '4357491d-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385bf7d-f3db-11f1-a3aa-9f23d1adefa7', '435e1e06-f3db-11f1-a3aa-9f23d1adefa7', '43574b90-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385c0dc-f3db-11f1-a3aa-9f23d1adefa7', '435e1e06-f3db-11f1-a3aa-9f23d1adefa7', '43574c25-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385c18b-f3db-11f1-a3aa-9f23d1adefa7', '435e1e06-f3db-11f1-a3aa-9f23d1adefa7', '43574ca2-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385c26c-f3db-11f1-a3aa-9f23d1adefa7', '435e2144-f3db-11f1-a3aa-9f23d1adefa7', '4357491d-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385c313-f3db-11f1-a3aa-9f23d1adefa7', '435e2144-f3db-11f1-a3aa-9f23d1adefa7', '43574b90-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385c3b7-f3db-11f1-a3aa-9f23d1adefa7', '435e2144-f3db-11f1-a3aa-9f23d1adefa7', '43574c25-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385c459-f3db-11f1-a3aa-9f23d1adefa7', '435e2144-f3db-11f1-a3aa-9f23d1adefa7', '43574ca2-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385c51b-f3db-11f1-a3aa-9f23d1adefa7', '435e2144-f3db-11f1-a3aa-9f23d1adefa7', '43574d20-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385c5f3-f3db-11f1-a3aa-9f23d1adefa7', '435e225a-f3db-11f1-a3aa-9f23d1adefa7', '43573f94-f3db-11f1-a3aa-9f23d1adefa7', '730', '2026-12-09 15:17:28.139'),
('4385c6c1-f3db-11f1-a3aa-9f23d1adefa7', '435e22bc-f3db-11f1-a3aa-9f23d1adefa7', '43573f94-f3db-11f1-a3aa-9f23d1adefa7', '570', '2026-12-09 15:17:28.139'),
('4385c7ab-f3db-11f1-a3aa-9f23d1adefa7', '435e2311-f3db-11f1-a3aa-9f23d1adefa7', '43573f94-f3db-11f1-a3aa-9f23d1adefa7', '1172470', '2026-12-09 15:17:28.139'),
('4385c8a6-f3db-11f1-a3aa-9f23d1adefa7', '435e2311-f3db-11f1-a3aa-9f23d1adefa7', '4357491d-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385cac8-f3db-11f1-a3aa-9f23d1adefa7', '435e2311-f3db-11f1-a3aa-9f23d1adefa7', '43574b90-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385cc85-f3db-11f1-a3aa-9f23d1adefa7', '435e2362-f3db-11f1-a3aa-9f23d1adefa7', '43573f94-f3db-11f1-a3aa-9f23d1adefa7', '252950', '2026-12-09 15:17:28.139'),
('4385cd46-f3db-11f1-a3aa-9f23d1adefa7', '435e2362-f3db-11f1-a3aa-9f23d1adefa7', '4357491d-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385cdf6-f3db-11f1-a3aa-9f23d1adefa7', '435e2362-f3db-11f1-a3aa-9f23d1adefa7', '43574b90-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385cea9-f3db-11f1-a3aa-9f23d1adefa7', '435e2362-f3db-11f1-a3aa-9f23d1adefa7', '43574c25-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385cfd3-f3db-11f1-a3aa-9f23d1adefa7', '435e23b1-f3db-11f1-a3aa-9f23d1adefa7', '43573f94-f3db-11f1-a3aa-9f23d1adefa7', '1245620', '2026-12-09 15:17:28.139'),
('4385d077-f3db-11f1-a3aa-9f23d1adefa7', '435e23b1-f3db-11f1-a3aa-9f23d1adefa7', '4357491d-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385d135-f3db-11f1-a3aa-9f23d1adefa7', '435e23b1-f3db-11f1-a3aa-9f23d1adefa7', '43574b90-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385d206-f3db-11f1-a3aa-9f23d1adefa7', '435e23fe-f3db-11f1-a3aa-9f23d1adefa7', '43573f94-f3db-11f1-a3aa-9f23d1adefa7', '1086940', '2026-12-09 15:17:28.139'),
('4385d2ab-f3db-11f1-a3aa-9f23d1adefa7', '435e23fe-f3db-11f1-a3aa-9f23d1adefa7', '4357491d-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385d37b-f3db-11f1-a3aa-9f23d1adefa7', '435e23fe-f3db-11f1-a3aa-9f23d1adefa7', '43574b90-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385d44b-f3db-11f1-a3aa-9f23d1adefa7', '435e244f-f3db-11f1-a3aa-9f23d1adefa7', '43573f94-f3db-11f1-a3aa-9f23d1adefa7', '413150', '2026-12-09 15:17:28.139'),
('4385d4f1-f3db-11f1-a3aa-9f23d1adefa7', '435e244f-f3db-11f1-a3aa-9f23d1adefa7', '4357491d-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385d5a1-f3db-11f1-a3aa-9f23d1adefa7', '435e244f-f3db-11f1-a3aa-9f23d1adefa7', '43574b90-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385d659-f3db-11f1-a3aa-9f23d1adefa7', '435e244f-f3db-11f1-a3aa-9f23d1adefa7', '43574c25-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385d704-f3db-11f1-a3aa-9f23d1adefa7', '435e244f-f3db-11f1-a3aa-9f23d1adefa7', '43574ca2-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385d7b2-f3db-11f1-a3aa-9f23d1adefa7', '435e244f-f3db-11f1-a3aa-9f23d1adefa7', '43574d20-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385d8a3-f3db-11f1-a3aa-9f23d1adefa7', '435e249d-f3db-11f1-a3aa-9f23d1adefa7', '43573f94-f3db-11f1-a3aa-9f23d1adefa7', '271590', '2026-12-09 15:17:28.139'),
('4385d955-f3db-11f1-a3aa-9f23d1adefa7', '435e249d-f3db-11f1-a3aa-9f23d1adefa7', '4357491d-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385da13-f3db-11f1-a3aa-9f23d1adefa7', '435e249d-f3db-11f1-a3aa-9f23d1adefa7', '43574b90-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385daf0-f3db-11f1-a3aa-9f23d1adefa7', '435e24e6-f3db-11f1-a3aa-9f23d1adefa7', '43573f94-f3db-11f1-a3aa-9f23d1adefa7', '1091500', '2026-12-09 15:17:28.139'),
('4385dbb2-f3db-11f1-a3aa-9f23d1adefa7', '435e24e6-f3db-11f1-a3aa-9f23d1adefa7', '4357491d-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385dc70-f3db-11f1-a3aa-9f23d1adefa7', '435e24e6-f3db-11f1-a3aa-9f23d1adefa7', '43574b90-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385dd67-f3db-11f1-a3aa-9f23d1adefa7', '435e2532-f3db-11f1-a3aa-9f23d1adefa7', '43573f94-f3db-11f1-a3aa-9f23d1adefa7', '1145360', '2026-12-09 15:17:28.139'),
('4385de20-f3db-11f1-a3aa-9f23d1adefa7', '435e2532-f3db-11f1-a3aa-9f23d1adefa7', '4357491d-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385decc-f3db-11f1-a3aa-9f23d1adefa7', '435e2532-f3db-11f1-a3aa-9f23d1adefa7', '43574b90-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385df76-f3db-11f1-a3aa-9f23d1adefa7', '435e2532-f3db-11f1-a3aa-9f23d1adefa7', '43574c25-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385e03a-f3db-11f1-a3aa-9f23d1adefa7', '435e257c-f3db-11f1-a3aa-9f23d1adefa7', '43573f94-f3db-11f1-a3aa-9f23d1adefa7', '292030', '2026-12-09 15:17:28.139'),
('4385e0f2-f3db-11f1-a3aa-9f23d1adefa7', '435e257c-f3db-11f1-a3aa-9f23d1adefa7', '4357491d-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385e19d-f3db-11f1-a3aa-9f23d1adefa7', '435e257c-f3db-11f1-a3aa-9f23d1adefa7', '43574b90-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385e24c-f3db-11f1-a3aa-9f23d1adefa7', '435e257c-f3db-11f1-a3aa-9f23d1adefa7', '43574c25-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385e317-f3db-11f1-a3aa-9f23d1adefa7', '435e25c6-f3db-11f1-a3aa-9f23d1adefa7', '43573f94-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385e41d-f3db-11f1-a3aa-9f23d1adefa7', '435e25c6-f3db-11f1-a3aa-9f23d1adefa7', '4357491d-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385e4d0-f3db-11f1-a3aa-9f23d1adefa7', '435e25c6-f3db-11f1-a3aa-9f23d1adefa7', '43574b90-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385e584-f3db-11f1-a3aa-9f23d1adefa7', '435e25c6-f3db-11f1-a3aa-9f23d1adefa7', '43574c25-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385e653-f3db-11f1-a3aa-9f23d1adefa7', '435e260d-f3db-11f1-a3aa-9f23d1adefa7', '43574c25-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385e726-f3db-11f1-a3aa-9f23d1adefa7', '435e2656-f3db-11f1-a3aa-9f23d1adefa7', '43574c25-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385e7fa-f3db-11f1-a3aa-9f23d1adefa7', '435e269e-f3db-11f1-a3aa-9f23d1adefa7', '4357491d-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385e8b2-f3db-11f1-a3aa-9f23d1adefa7', '435e269e-f3db-11f1-a3aa-9f23d1adefa7', '43574ca2-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385e95d-f3db-11f1-a3aa-9f23d1adefa7', '435e269e-f3db-11f1-a3aa-9f23d1adefa7', '43574d20-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385ea1b-f3db-11f1-a3aa-9f23d1adefa7', '435e2723-f3db-11f1-a3aa-9f23d1adefa7', '43574ca2-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385eade-f3db-11f1-a3aa-9f23d1adefa7', '435e2723-f3db-11f1-a3aa-9f23d1adefa7', '43574d20-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385eba5-f3db-11f1-a3aa-9f23d1adefa7', '435e2772-f3db-11f1-a3aa-9f23d1adefa7', '43574ca2-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385ec4a-f3db-11f1-a3aa-9f23d1adefa7', '435e2772-f3db-11f1-a3aa-9f23d1adefa7', '43574d20-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385ed14-f3db-11f1-a3aa-9f23d1adefa7', '435e27be-f3db-11f1-a3aa-9f23d1adefa7', '43574ca2-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139'),
('4385edbc-f3db-11f1-a3aa-9f23d1adefa7', '435e27be-f3db-11f1-a3aa-9f23d1adefa7', '43574d20-f3db-11f1-a3aa-9f23d1adefa7', NULL, '2026-12-09 15:17:28.139');

-- --------------------------------------------------------

--
-- Structure de la table `objectifs`
--

DROP TABLE IF EXISTS `objectifs`;
CREATE TABLE IF NOT EXISTS `objectifs` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `profil_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `conseil_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` enum('max_par_semaine','pas_apres_heure','pause_toutes_les') COLLATE utf8mb4_unicode_ci NOT NULL,
  `valeur_minutes` int NOT NULL,
  `date_debut` date NOT NULL,
  `date_fin` date DEFAULT NULL,
  `actif` tinyint(1) NOT NULL DEFAULT '1',
  `cree_le` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  PRIMARY KEY (`id`),
  KEY `fk_objectif_conseil` (`conseil_id`),
  KEY `profil_id` (`profil_id`)
) ;

-- --------------------------------------------------------

--
-- Structure de la table `plateformes`
--

DROP TABLE IF EXISTS `plateformes`;
CREATE TABLE IF NOT EXISTS `plateformes` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nom` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `detection_auto_disponible` tinyint(1) NOT NULL DEFAULT '0',
  `cree_le` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  PRIMARY KEY (`id`),
  UNIQUE KEY `nom` (`nom`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `plateformes`
--

INSERT INTO `plateformes` (`id`, `nom`, `detection_auto_disponible`, `cree_le`) VALUES
('43573f94-f3db-11f1-a3aa-9f23d1adefa7', 'Steam (PC)', 0, '2026-12-09 15:17:27.817'),
('4357491d-f3db-11f1-a3aa-9f23d1adefa7', 'PlayStation', 0, '2026-12-09 15:17:27.817'),
('43574b90-f3db-11f1-a3aa-9f23d1adefa7', 'Xbox', 0, '2026-12-09 15:17:27.817'),
('43574c25-f3db-11f1-a3aa-9f23d1adefa7', 'Nintendo Switch', 0, '2026-12-09 15:17:27.817'),
('43574ca2-f3db-11f1-a3aa-9f23d1adefa7', 'Android', 0, '2026-12-09 15:17:27.817'),
('43574d20-f3db-11f1-a3aa-9f23d1adefa7', 'iOS', 0, '2026-12-09 15:17:27.817');

-- --------------------------------------------------------

--
-- Structure de la table `profils`
--

DROP TABLE IF EXISTS `profils`;
CREATE TABLE IF NOT EXISTS `profils` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pseudo` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fuseau_horaire` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Europe/Paris',
  `consentement_suivi` tinyint(1) NOT NULL DEFAULT '0',
  `consentement_le` datetime(3) DEFAULT NULL,
  `cree_le` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `rappels`
--

DROP TABLE IF EXISTS `rappels`;
CREATE TABLE IF NOT EXISTS `rappels` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `profil_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `conseil_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `message` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `heure` char(5) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jours` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `actif` tinyint(1) NOT NULL DEFAULT '1',
  `cree_le` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  PRIMARY KEY (`id`),
  KEY `fk_rappel_conseil` (`conseil_id`),
  KEY `profil_id` (`profil_id`)
) ;

-- --------------------------------------------------------

--
-- Structure de la table `releves_temps`
--

DROP TABLE IF EXISTS `releves_temps`;
CREATE TABLE IF NOT EXISTS `releves_temps` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `compte_plateforme_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jeu_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nom_jeu_brut` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `temps_total_minutes` int NOT NULL,
  `releve_le` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `cree_le` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  PRIMARY KEY (`id`),
  KEY `fk_rt_jeu` (`jeu_id`),
  KEY `compte_plateforme_id` (`compte_plateforme_id`,`releve_le`)
) ;

-- --------------------------------------------------------

--
-- Structure de la table `sessions_jeu`
--

DROP TABLE IF EXISTS `sessions_jeu`;
CREATE TABLE IF NOT EXISTS `sessions_jeu` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `profil_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jeu_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nom_jeu_brut` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `plateforme_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `compte_plateforme_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `debut` datetime(3) NOT NULL,
  `fin` datetime(3) NOT NULL,
  `source` enum('auto','manuel') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'manuel',
  `identifiant_externe` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cree_le` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  PRIMARY KEY (`id`),
  UNIQUE KEY `session_externe_unique` (`compte_plateforme_id`,`identifiant_externe`),
  KEY `fk_sj_jeu` (`jeu_id`),
  KEY `fk_sj_plateforme` (`plateforme_id`),
  KEY `profil_id` (`profil_id`,`debut`)
) ;

-- --------------------------------------------------------

--
-- Structure de la table `utilisateurs`
--

DROP TABLE IF EXISTS `utilisateurs`;
CREATE TABLE IF NOT EXISTS `utilisateurs` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mot_de_passe_hash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cree_le` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `comptes_plateformes`
--
ALTER TABLE `comptes_plateformes`
  ADD CONSTRAINT `fk_cp_plateforme` FOREIGN KEY (`plateforme_id`) REFERENCES `plateformes` (`id`),
  ADD CONSTRAINT `fk_cp_profil` FOREIGN KEY (`profil_id`) REFERENCES `profils` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `conseils`
--
ALTER TABLE `conseils`
  ADD CONSTRAINT `fk_conseil_profil` FOREIGN KEY (`profil_id`) REFERENCES `profils` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `jetons_plateformes`
--
ALTER TABLE `jetons_plateformes`
  ADD CONSTRAINT `fk_jeton_compte` FOREIGN KEY (`compte_plateforme_id`) REFERENCES `comptes_plateformes` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `jeux_plateformes`
--
ALTER TABLE `jeux_plateformes`
  ADD CONSTRAINT `fk_jp_jeu` FOREIGN KEY (`jeu_id`) REFERENCES `jeux` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_jp_plateforme` FOREIGN KEY (`plateforme_id`) REFERENCES `plateformes` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `objectifs`
--
ALTER TABLE `objectifs`
  ADD CONSTRAINT `fk_objectif_conseil` FOREIGN KEY (`conseil_id`) REFERENCES `conseils` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_objectif_profil` FOREIGN KEY (`profil_id`) REFERENCES `profils` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `profils`
--
ALTER TABLE `profils`
  ADD CONSTRAINT `fk_profil_utilisateur` FOREIGN KEY (`id`) REFERENCES `utilisateurs` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `rappels`
--
ALTER TABLE `rappels`
  ADD CONSTRAINT `fk_rappel_conseil` FOREIGN KEY (`conseil_id`) REFERENCES `conseils` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_rappel_profil` FOREIGN KEY (`profil_id`) REFERENCES `profils` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `releves_temps`
--
ALTER TABLE `releves_temps`
  ADD CONSTRAINT `fk_rt_compte` FOREIGN KEY (`compte_plateforme_id`) REFERENCES `comptes_plateformes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_rt_jeu` FOREIGN KEY (`jeu_id`) REFERENCES `jeux` (`id`);

--
-- Contraintes pour la table `sessions_jeu`
--
ALTER TABLE `sessions_jeu`
  ADD CONSTRAINT `fk_sj_compte` FOREIGN KEY (`compte_plateforme_id`) REFERENCES `comptes_plateformes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_sj_jeu` FOREIGN KEY (`jeu_id`) REFERENCES `jeux` (`id`),
  ADD CONSTRAINT `fk_sj_plateforme` FOREIGN KEY (`plateforme_id`) REFERENCES `plateformes` (`id`),
  ADD CONSTRAINT `fk_sj_profil` FOREIGN KEY (`profil_id`) REFERENCES `profils` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
