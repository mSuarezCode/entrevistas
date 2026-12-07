-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 08-12-2026 a las 00:12:32
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `sice_db`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_groups_users`
--

CREATE TABLE `auth_groups_users` (
  `id` int(11) UNSIGNED NOT NULL,
  `user_id` int(11) UNSIGNED NOT NULL,
  `group` varchar(255) NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `auth_groups_users`
--

INSERT INTO `auth_groups_users` (`id`, `user_id`, `group`, `created_at`) VALUES
(1, 1, 'admin', '2026-12-04 23:51:05'),
(2, 2, 'guia', '2026-12-04 23:51:06'),
(3, 3, 'entrevistador', '2026-12-04 23:51:06'),
(4, 4, 'entrevistador', '2026-12-04 23:51:07'),
(5, 5, 'entrevistador', '2026-12-04 23:51:07'),
(6, 6, 'entrevistador', '2026-12-04 23:51:08'),
(7, 7, 'entrevistador', '2026-12-04 23:51:08'),
(8, 8, 'entrevistador', '2026-12-04 23:51:09'),
(9, 9, 'entrevistador', '2026-12-04 23:51:09'),
(10, 10, 'entrevistador', '2026-12-04 23:51:10'),
(11, 11, 'entrevistador', '2026-12-04 23:51:10'),
(12, 12, 'entrevistador', '2026-12-04 23:51:11'),
(13, 13, 'entrevistador', '2026-12-04 23:51:11'),
(14, 14, 'entrevistador', '2026-12-04 23:51:12');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_identities`
--

CREATE TABLE `auth_identities` (
  `id` int(11) UNSIGNED NOT NULL,
  `user_id` int(11) UNSIGNED NOT NULL,
  `type` varchar(255) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `secret` varchar(255) NOT NULL,
  `secret2` varchar(255) DEFAULT NULL,
  `expires` datetime DEFAULT NULL,
  `extra` text DEFAULT NULL,
  `force_reset` tinyint(1) NOT NULL DEFAULT 0,
  `last_used_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `auth_identities`
--

INSERT INTO `auth_identities` (`id`, `user_id`, `type`, `name`, `secret`, `secret2`, `expires`, `extra`, `force_reset`, `last_used_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'email_password', NULL, 'admin@sice.local', '$2y$12$VnJLDebIpkpGHc9yRh7CjOVyQX.wJiDwQvhWHWO7348WQF5tHfVYi', NULL, NULL, 0, '2026-12-07 22:27:41', '2026-12-04 23:51:05', '2026-12-07 22:27:41'),
(2, 2, 'email_password', NULL, 'guia@sice.local', '$2y$12$pPLY704fMENNViBX235DTORPLu1VgHUrYbPVOqil/BAZcm1UbEPLm', NULL, NULL, 0, NULL, '2026-12-04 23:51:05', '2026-12-04 23:51:06'),
(3, 3, 'email_password', NULL, 'christian.landis@sice.local', '$2y$12$QlaLbqtU3MpJ7FpIPWYQMe3zDNzBdKp46vTaYEoNClbJnew7QDDDq', NULL, NULL, 0, NULL, '2026-12-04 23:51:06', '2026-12-04 23:51:06'),
(4, 4, 'email_password', NULL, 'edith.molgado@sice.local', '$2y$12$ZZnAA/zN3xcrYuoodiKmCueB/8FOLS9q8BkT/fUf.5Rm5b3rXaV4C', NULL, NULL, 0, NULL, '2026-12-04 23:51:06', '2026-12-04 23:51:07'),
(5, 5, 'email_password', NULL, 'nelson.chable@sice.local', '$2y$12$dyOZpnH/l1beh.19uj2qBOcFVlo6V3LN3mlG632gGITqG1YYEL3W2', NULL, NULL, 0, NULL, '2026-12-04 23:51:07', '2026-12-04 23:51:07'),
(6, 6, 'email_password', NULL, 'jenner.mendoza@sice.local', '$2y$12$VVys5UUorWnOXMNx033sZuEQXk59/beGi8fdYfr2X7794Pt2lA8.S', NULL, NULL, 0, NULL, '2026-12-04 23:51:07', '2026-12-04 23:51:08'),
(7, 7, 'email_password', NULL, 'karla.pascacio@sice.local', '$2y$12$UoEsZ1feZqFf9ThwzujzpemaKNlMl4dEbI5lV45OBmE5Nt4wDndoC', NULL, NULL, 0, NULL, '2026-12-04 23:51:08', '2026-12-04 23:51:08'),
(8, 8, 'email_password', NULL, 'rosario.hernandez@sice.local', '$2y$12$YDnSc4nncK55eGYvr0OvQuFmDGvVPPmnG5K02Sbg4QziQSwfTqUQW', NULL, NULL, 0, NULL, '2026-12-04 23:51:08', '2026-12-04 23:51:09'),
(9, 9, 'email_password', NULL, 'beatriz.rivera@sice.local', '$2y$12$.s2Vm8wqrwUO/hvOI94qDOPKsbB6lPvssqLttWD.9AnD5aoARO4uG', NULL, NULL, 0, NULL, '2026-12-04 23:51:09', '2026-12-04 23:51:09'),
(10, 10, 'email_password', NULL, 'carolina.hernandez@sice.local', '$2y$12$zU/lhmpnF1wpyZQ8gI.KOOMpH7jz7rrlBYHUXxzKOwd80Gwvf31xu', NULL, NULL, 0, NULL, '2026-12-04 23:51:09', '2026-12-04 23:51:10'),
(11, 11, 'email_password', NULL, 'karla.cuervo@sice.local', '$2y$12$7mJ9AOxW3bG28PbyMsYdI.eRyPzRp/dAtpIFVlExFmlLEF5XAk32a', NULL, NULL, 0, NULL, '2026-12-04 23:51:10', '2026-12-04 23:51:10'),
(12, 12, 'email_password', NULL, 'jose.rodriguez@sice.local', '$2y$12$.oBAd8xle6v7rp2Q5rmfo.nOtFWh0zNNrACguvxTdVeL7miJyLHxm', NULL, NULL, 0, NULL, '2026-12-04 23:51:10', '2026-12-04 23:51:11'),
(13, 13, 'email_password', NULL, 'victor.hernandez@sice.local', '$2y$12$AM6Y.YLcBFBKs1xbqS85/.P56ChQuqeYipGgshAB3jmh4hdywFMby', NULL, NULL, 0, NULL, '2026-12-04 23:51:11', '2026-12-04 23:51:11'),
(14, 14, 'email_password', NULL, 'edgar.diaz@sice.local', '$2y$12$tP3DS7aw0rLVdkwqZcPdLu6HgQZYbNn9RDhwwu0xaKmIyh97VYRM2', NULL, NULL, 0, NULL, '2026-12-04 23:51:12', '2026-12-04 23:51:12');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_logins`
--

CREATE TABLE `auth_logins` (
  `id` int(11) UNSIGNED NOT NULL,
  `ip_address` varchar(255) NOT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `id_type` varchar(255) NOT NULL,
  `identifier` varchar(255) NOT NULL,
  `user_id` int(11) UNSIGNED DEFAULT NULL,
  `date` datetime NOT NULL,
  `success` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `auth_logins`
--

INSERT INTO `auth_logins` (`id`, `ip_address`, `user_agent`, `id_type`, `identifier`, `user_id`, `date`, `success`) VALUES
(1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'email_password', 'admin@sice.local', NULL, '2026-12-04 23:32:11', 0),
(2, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'email_password', 'admin@sice.local', NULL, '2026-12-04 23:32:41', 0),
(3, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'email_password', 'guia@sice.local', NULL, '2026-12-04 23:33:25', 0),
(4, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'email_password', 'admin@sice.local', NULL, '2026-12-04 23:40:46', 0),
(5, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'email_password', 'admin@sice.local', 1, '2026-12-04 23:51:50', 1),
(6, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'email_password', 'admin@sice.local', 1, '2026-12-04 23:56:16', 1),
(7, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'email_password', 'admin@sice.local', 1, '2026-12-05 15:02:20', 1),
(8, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'email_password', 'admin@sice.local', 1, '2026-12-07 15:16:58', 1),
(9, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'email_password', 'admin@sice.local', 1, '2026-12-07 17:36:10', 1),
(10, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'email_password', 'admin@sice.local', 1, '2026-12-07 22:27:41', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_permissions_users`
--

CREATE TABLE `auth_permissions_users` (
  `id` int(11) UNSIGNED NOT NULL,
  `user_id` int(11) UNSIGNED NOT NULL,
  `permission` varchar(255) NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_remember_tokens`
--

CREATE TABLE `auth_remember_tokens` (
  `id` int(11) UNSIGNED NOT NULL,
  `selector` varchar(255) NOT NULL,
  `hashedValidator` varchar(255) NOT NULL,
  `user_id` int(11) UNSIGNED NOT NULL,
  `expires` datetime NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_token_logins`
--

CREATE TABLE `auth_token_logins` (
  `id` int(11) UNSIGNED NOT NULL,
  `ip_address` varchar(255) NOT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `id_type` varchar(255) NOT NULL,
  `identifier` varchar(255) NOT NULL,
  `user_id` int(11) UNSIGNED DEFAULT NULL,
  `date` datetime NOT NULL,
  `success` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `candidates`
--

CREATE TABLE `candidates` (
  `id` int(10) UNSIGNED NOT NULL,
  `folio` varchar(30) NOT NULL COMMENT 'Formato 02-0001',
  `clave_id` varchar(50) NOT NULL COMMENT 'Clave de elector o matrícula SIAP',
  `tipo_clave` enum('Clave de Elector','SIAP') NOT NULL DEFAULT 'Clave de Elector',
  `full_name` varchar(180) NOT NULL,
  `figura` enum('Ambas','SE','CAE') NOT NULL DEFAULT 'Ambas',
  `estatus_padron` varchar(100) NOT NULL,
  `interview_date` date NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `pair_id` int(10) UNSIGNED NOT NULL,
  `status` enum('pendiente','en_espera','en_entrevista','concluido') NOT NULL DEFAULT 'pendiente',
  `arrival_time` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `candidates`
--

INSERT INTO `candidates` (`id`, `folio`, `clave_id`, `tipo_clave`, `full_name`, `figura`, `estatus_padron`, `interview_date`, `start_time`, `end_time`, `pair_id`, `status`, `arrival_time`, `created_at`, `updated_at`) VALUES
(61, '02-0898', 'AGGROS75100727H000', 'Clave de Elector', 'OSVALDO AGUILAR GERÓNIMO', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '09:00:00', '09:30:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(62, '02-0333', 'ALJMEN94102027M000', 'Clave de Elector', 'ENIX YANARYS ALEJANDRO JIMENEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '09:00:00', '09:30:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(63, '02-0209', 'ALSLJS01092327M700', 'Clave de Elector', 'JESSICA GUADALUPE ALPUCHE SALAYA', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '09:00:00', '09:30:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(64, '02-0413', 'ALSNET02112527H300', 'Clave de Elector', 'ETNI HEMAN ALEJANDRO SANCHEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '09:00:00', '09:30:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(65, '02-0093', 'ARLPLT83102630M200', 'Clave de Elector', 'LETICIA ADRIANA ARROYO LOPEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '09:00:00', '09:30:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(66, '02-0167', 'BROSKP78032727M700', 'Clave de Elector', 'KIPZIA GUADALUPE BARROSA OSORIO', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '09:00:00', '09:30:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(67, '02-0144', 'BRRDNS88080727H100', 'Clave de Elector', 'NESTOR ENRIQUE BROCA RUEDA', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '09:30:00', '10:00:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(68, '02-0260', 'BRSSGD74100727M300', 'Clave de Elector', 'GUADALUPE BRITO SASTRE', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '09:30:00', '10:00:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(69, '02-0640', 'BSOLSL00101027M000', 'Clave de Elector', 'SELENE MILEIBI BUSTAMANTE OLMOS', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '09:30:00', '10:00:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(70, '02-0923', 'CLMNOL91042927M500', 'Clave de Elector', 'OLGA LIDIA COLORADO MONTEJO', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '09:30:00', '10:00:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(71, '02-0820', 'CRAVDM67011527H800', 'Clave de Elector', 'DOMITILO CERINO AVALOS', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '09:30:00', '10:00:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(72, '02-0473', 'CRCRRC99050530H600', 'Clave de Elector', 'RICARDO FRANCISCO CRUZ CARRILLO', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '09:30:00', '10:00:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(73, '02-1002', 'CRFLBN90033127H000', 'Clave de Elector', 'BENJAMIN CRUZ FLORES', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '10:00:00', '10:30:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(74, '02-0486', 'CRGNCR71091530M300', 'Clave de Elector', 'MARIA DEL CARMEN CARBALLO GONZAGA', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '10:00:00', '10:30:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(75, '02-0566', 'CRHREL87031727H500', 'Clave de Elector', 'ELMER DANIEL CARRILLO HERNÁNDEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '10:00:00', '10:30:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(76, '02-0385', 'CRLPJN82071027H400', 'Clave de Elector', 'JUAN LUIS DE LA CRUZ LÓPEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '10:00:00', '10:30:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(77, '02-0707', 'CRLYCC01042927M500', 'Clave de Elector', 'CECILIA DE LA CRUZ LEYVA', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '10:00:00', '10:30:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(78, '02-0540', 'CRMRGL06041527M200', 'Clave de Elector', 'GLORIA ITZEL CRUZ MARQUEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '10:00:00', '10:30:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(79, '02-0815', 'CRMRJN03062327M700', 'Clave de Elector', 'JUANA DE L CRUZ MARQUEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '10:30:00', '11:00:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(80, '02-0233', 'CRMRLR97021127M300', 'Clave de Elector', 'MARIA DE LOURDES CORDOVA MORALES', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '10:30:00', '11:00:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(81, '02-0644', 'CRMZAN93111027H700', 'Clave de Elector', 'ANDRES CORDOVA MUÑOZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '10:30:00', '11:00:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(82, '02-0161', 'CRPLCR91081927H700', 'Clave de Elector', 'CARLOS DE JESUS CRUZ PALMA', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '10:30:00', '11:00:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(83, '02-0572', 'CRVSES01012927H000', 'Clave de Elector', 'ESAU CRUZ VASCONCELOS', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '10:30:00', '11:00:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(84, '02-0203', 'CSBLRB05030714H400', 'Clave de Elector', 'RUBICRL CUSTODIO BELLO', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '10:30:00', '11:00:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(85, '02-0906', 'DMRDGB94062527M700', 'Clave de Elector', 'GABRIELA BRILLITH DOMINGUEZ RODRIGUEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '11:00:00', '11:30:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(86, '02-0599', 'DSCRDN86090227M200', 'Clave de Elector', 'DANIELA DE DIOS CARAVEO', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '11:00:00', '11:30:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(87, '02-0790', 'ECMRJL98101627M900', 'Clave de Elector', 'JULIETA ECHAZARRETA MORALES', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '11:00:00', '11:30:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(88, '02-0494', 'GALPDV78021927H700', 'Clave de Elector', 'DAVID GARCIA LOPEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '11:00:00', '11:30:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(89, '02-0083', 'GLESMR84103027M300', 'Clave de Elector', 'MARCELA DOMITILA GIL ESCOBAR', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '11:00:00', '11:30:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(90, '02-0010', 'GMGMPT86072727M300', 'Clave de Elector', 'PATRICIA GOMEZ GOMEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '11:00:00', '11:30:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(91, '02-0217', 'GMGNRG95012027H600', 'Clave de Elector', 'RIGOBERTO GÓMEZ GÓNGORA', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '11:30:00', '12:00:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(92, '02-0527', 'GMGRAD84090227M600', 'Clave de Elector', 'ADA LIZBETH GÓMEZ GARCIA', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '11:30:00', '12:00:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(93, '02-0440', 'GMJMMG72051127H400', 'Clave de Elector', 'MIGUEL ANGEL GAMAS JIMENEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '11:30:00', '12:00:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(94, '02-0301', 'GNCRKR99010927M200', 'Clave de Elector', 'KAREN GUADALUPE GONGORA CRUZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '11:30:00', '12:00:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(95, '02-0315', 'GNESVR91030427H300', 'Clave de Elector', 'VERSEDI OLIVIER GONZALEZ ESTRADA', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '11:30:00', '12:00:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(96, '02-0791', 'GNFJFR03060527H600', 'Clave de Elector', 'FRANCISCO JAVIER GONZALEZ FAJARDO', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '11:30:00', '12:00:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(97, '02-0195', 'GNGRIR93010127M400', 'Clave de Elector', 'IRMA DEL SOCORRO GONZALEZ GERONIMO', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '12:00:00', '12:30:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(98, '02-0306', 'GNGRTM99110327H700', 'Clave de Elector', 'TOMAS IGNACIO GONZALEZ GERONIMO', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '12:00:00', '12:30:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(99, '02-0031', 'GNMLZL89112027M800', 'Clave de Elector', 'ZULEIMA GONZÁLEZ MALDONADO', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '12:00:00', '12:30:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(100, '02-0038', 'GNSNDN03010727M400', 'Clave de Elector', 'DENISSE ISABEL GONZÁLEZ SÁNCHEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '12:00:00', '12:30:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(101, '02-0056', 'GRCRER75022627H400', 'Clave de Elector', 'ERIVERTO GARCIA CARRILLO', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '12:00:00', '12:30:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(102, '02-0070', 'GRGRJN98010327M200', 'Clave de Elector', 'JENNIFER NIKKORI GARCIA GARCIA', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '12:00:00', '12:30:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(103, '02-0529', 'GRLPRG64012727H900', 'Clave de Elector', 'REGULO GERONIMO LOPEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '12:30:00', '13:00:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(104, '02-0180', 'GRMDSH03010727M100', 'Clave de Elector', 'SHEYLA GERONIMO MADRIGAL', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '12:30:00', '13:00:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(105, '02-0807', 'GRPREL02052227H600', 'Clave de Elector', 'ELIEZER GARDUZA PRESENDA', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '12:30:00', '13:00:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(106, '02-0850', 'GRTRJS90062227H000', 'Clave de Elector', 'TORRES JESUS GARCÍA', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '12:30:00', '13:00:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(107, '02-0012', 'HDGRSL79071427H100', 'Clave de Elector', 'SALOMON HIDALGO GARCIA', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '12:30:00', '13:00:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(108, '02-0718', 'HRALAN88100627H200', 'Clave de Elector', 'JOSE ANGEL HERNANDEZ ALVAREZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '12:30:00', '13:00:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(109, '02-0155', 'HRGMBL04072927H700', 'Clave de Elector', 'BELISARIO HERNANDEZ GOMEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '13:00:00', '13:30:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(110, '02-0201', 'HRMYES95040927M000', 'Clave de Elector', 'MARIA ESTHER HERNANDEZ MAYO', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '13:00:00', '13:30:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(111, '02-0308', 'JMALMN67010127H900', 'Clave de Elector', 'MANUEL JIMENEZ ALPUCHE', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '13:00:00', '13:30:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(112, '02-0051', 'JMGMLS97121827H100', 'Clave de Elector', 'LUIS ANTONIO JIMENEZ GAMAS', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '13:00:00', '13:30:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(113, '02-0576', 'JMLPAB94021627H500', 'Clave de Elector', 'ABNER JIMENEZ LOPEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '13:00:00', '13:30:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(114, '02-0272', 'JMLRCR86050527H100', 'Clave de Elector', 'JOSE CRUZ JIMENEZ LARA', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '13:00:00', '13:30:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(115, '02-0800', 'LGZPLN08021927H000', 'Clave de Elector', 'LEONARDO LAGUNES ZAPATA', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '13:30:00', '14:00:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(116, '02-0666', 'LPCRCL96030530M000', 'Clave de Elector', 'CLAUDIA IVETH LOPEZ CRUZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '13:30:00', '14:00:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(117, '02-0132', 'LPFJAN76102927H300', 'Clave de Elector', 'ANTONIO LOPEZ FAJARDO', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '13:30:00', '14:00:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(118, '02-0452', 'LPGLVN90092727M300', 'Clave de Elector', 'VANESSA STEFHANI LÓPEZ GALLEGOS', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '13:30:00', '14:00:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(119, '02-0052', 'LPGMEL71111727M600', 'Clave de Elector', 'ELVIRA LOPEZ GOMEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '13:30:00', '14:00:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(120, '02-0375', 'LPGRLC04040227H300', 'Clave de Elector', 'LUCIO GUADALUPE LOPEZ GARCIA', 'Ambas', 'Aprobado, con cápsula', '2026-12-15', '13:30:00', '14:00:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(121, '02-0482', 'MLMTYL96112927M600', 'Clave de Elector', 'YULIA MOLINA MATA', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '09:00:00', '09:30:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(122, '02-0179', 'MLORRS97111427M700', 'Clave de Elector', 'ROSA MARIA MOLINA ORTIZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '09:00:00', '09:30:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(123, '02-0905', 'MLSGMN99030827H200', 'Clave de Elector', 'MONICO HIRAM MELGAR SEGURA', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '09:00:00', '09:30:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(124, '02-0601', 'MNCRMR02042327M900', 'Clave de Elector', 'MARI JOSE MENDEZ DE LA CRUZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '09:00:00', '09:30:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(125, '02-0792', 'MNMNLC99022227M000', 'Clave de Elector', 'LUCERO DE JESUS MENDEZ MENESES', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '09:00:00', '09:30:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(126, '02-0638', 'MNMNMG04092927H300', 'Clave de Elector', 'MIGUEL MENDEZ MENESES', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '09:00:00', '09:30:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(127, '02-0731', 'MNMRAD75102027M700', 'Clave de Elector', 'ADELA MENA MARTINEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '09:30:00', '10:00:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(128, '02-0164', 'MNMRCC83110827M200', 'Clave de Elector', 'CECILIA MONTEJO MERIDA', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '09:30:00', '10:00:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(129, '02-0007', 'MRARAN93030527M600', 'Clave de Elector', 'ANA LAURA MURILLO AREBALO', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '09:30:00', '10:00:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(130, '02-0189', 'MRLPGN08052427H800', 'Clave de Elector', 'GENARO ALBERTO MIRANDA LOPEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '09:30:00', '10:00:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(131, '02-0448', 'MRSNNS81101827H700', 'Clave de Elector', 'NÉSTOR MANUEL MARCHENA SÁNCHEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '09:30:00', '10:00:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(132, '02-0420', 'MTCBVR67071227M800', 'Clave de Elector', 'VIRGINIA MATA CABALLERO', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '09:30:00', '10:00:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(133, '02-0091', 'MTLPGD77080827M701', 'Clave de Elector', 'GUADALUPE MOTA LOPEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '10:00:00', '10:30:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(134, '02-0449', 'MZGMLS80080927H000', 'Clave de Elector', 'LUIS ALBERTO MUÑOZ GOMEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '10:00:00', '10:30:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(135, '02-0199', 'OLBRPM00100627M000', 'Clave de Elector', 'PAMELA GISELLE OLAN BRITO', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '10:00:00', '10:30:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(136, '02-0890', 'OLPRLS81053027H800', 'Clave de Elector', 'JOSE LUIS OLVERA PEREZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '10:00:00', '10:30:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(137, '02-0767', 'PBGMCC79112127H400', 'Clave de Elector', 'CECILIO PABLO GAMAS', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '10:00:00', '10:30:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(138, '02-0945', 'PLJMJH97040727M300', 'Clave de Elector', 'JHOSY CELESTE PALMA JIMENEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '10:00:00', '10:30:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(139, '02-0148', 'PNGRAB76102520H700', 'Clave de Elector', 'ABIEL PINEDA GARCIA', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '10:30:00', '11:00:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(140, '02-0108', 'PRHRKR94083027M200', 'Clave de Elector', 'KAREN YASBED PEREZ HERNANDEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '10:30:00', '11:00:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(141, '02-0067', 'PRHRPB87061327H000', 'Clave de Elector', 'PABLO PEREZ HERNANDEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '10:30:00', '11:00:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(142, '02-0539', 'PRIZMR83053027M800', 'Clave de Elector', 'MARTHA MARÍA PÉREZ IZQUIERDO', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '10:30:00', '11:00:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(143, '02-0284', 'PRLPBR03022227H600', 'Clave de Elector', 'BRAYAN PERERA LOPEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '10:30:00', '11:00:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(144, '02-0131', 'PRRMVC91092927H300', 'Clave de Elector', 'VICTOR MIGUEL PEREZ RAMIREZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '10:30:00', '11:00:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(145, '02-0684', 'QRGRFR04081427H200', 'Clave de Elector', 'JOSE FRANK QUIROGA GARCIA', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '11:00:00', '11:30:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(146, '02-0470', 'RDLZIV92080727H800', 'Clave de Elector', 'IVAN JOSE RODRIGUEZ LAZARO', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '11:00:00', '11:30:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(147, '02-0709', 'RDMRYZ83111127M600', 'Clave de Elector', 'MARIA YAZMIN RODRIGUEZ MARTINEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '11:00:00', '11:30:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(148, '02-0632', 'RMALLN01090227H500', 'Clave de Elector', 'LEONARDO ROMERO ALMEIDA', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '11:00:00', '11:30:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(149, '02-0252', 'RMGMCR92072327H600', 'Clave de Elector', 'CARLOS MARIO RMIREZ GAMAS', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '11:00:00', '11:30:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(150, '02-0368', 'RMGNPT74111427H300', 'Clave de Elector', 'JOSE PATRICIO RAMIREZ GONZALEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '11:00:00', '11:30:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(151, '02-0434', 'RMHRRY85010427M700', 'Clave de Elector', 'MARIA REYNA RAMOS HERNANDEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '11:30:00', '12:00:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(152, '02-0128', 'RMMNLD88061527M900', 'Clave de Elector', 'LEIDY KARINA RAMÍREZ MÉNDEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '11:30:00', '12:00:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(153, '02-0139', 'RMMZMR03081527H900', 'Clave de Elector', 'MAURILIO MISAEL RAMOS MEZA', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '11:30:00', '12:00:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(154, '02-0337', 'RMPRSL96122127M600', 'Clave de Elector', 'SILVIA CRISTELL RAMOS PÉREZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '11:30:00', '12:00:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(155, '02-0036', 'RMRDMR72020627M201', 'Clave de Elector', 'MARLENE RAMIREZ RODRIGUEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '11:30:00', '12:00:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(156, '02-0170', 'RMSNKR97041327M800', 'Clave de Elector', 'KAREN ALEJANDRA ROMERO SANCHEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '11:30:00', '12:00:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(157, '02-0066', 'RMSNVC91080927H500', 'Clave de Elector', 'VICTOR MANUEL RAMIREZ SANCHEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '12:00:00', '12:30:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(158, '02-0387', 'RQDZSN79091330H800', 'Clave de Elector', 'JOSE SANTIAGO RIQUER DIAZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '12:00:00', '12:30:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(159, '02-0694', 'RSOSKN04092827M600', 'Clave de Elector', 'KENIA IMAR RIOS OSORIO', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '12:00:00', '12:30:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(160, '02-0500', 'RVOLEV94103127M500', 'Clave de Elector', 'MARIA EVA RIVERA OLAN', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '12:00:00', '12:30:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(161, '02-0033', 'RYJLIS88091527M100', 'Clave de Elector', 'ISABEL REYNAGO JULIÁN', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '12:00:00', '12:30:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(162, '02-0967', 'RZDMES98111407M000', 'Clave de Elector', 'ESMERALDA RUIZ DOMINGUEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '12:00:00', '12:30:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(163, '02-0554', 'SLHRCR96011427M200', 'Clave de Elector', 'MARIA DEL CARMEN SOLIS HERNANDEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '12:30:00', '13:00:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(164, '02-0679', 'SNCREM07082927M500', 'Clave de Elector', 'EMILY YOSELIN SANTIAGO CRUZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '12:30:00', '13:00:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(165, '02-0552', 'SNDSCR93092527M800', 'Clave de Elector', 'CRISTEL MARIELA SANCHEZ DE DIOS', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '12:30:00', '13:00:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(166, '02-0212', 'SNRCAL03110227M300', 'Clave de Elector', 'ALEJANDRA SANCHEZ RICARDEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '12:30:00', '13:00:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(167, '02-0125', 'SNRCOR97072027H300', 'Clave de Elector', 'JOSE ORLANDO SANCHEZ RICARDEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '12:30:00', '13:00:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(168, '02-0526', 'SNRDGL97012127H700', 'Clave de Elector', 'GUILLERMO SANCHEZ RUEDA', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '12:30:00', '13:00:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(169, '02-0571', 'SRGMMY03011623M100', 'Clave de Elector', 'MAYTE SUAREZ GOMEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '13:00:00', '13:30:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(170, '02-0882', 'TRHRPR85120527M400', 'Clave de Elector', 'PERLA GUADALUPE TRUJILLO HERNANDEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '13:00:00', '13:30:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(171, '02-0133', 'VDBNMN84102527M400', 'Clave de Elector', 'MONICA IVETTE VIDAL BONOLA', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '13:00:00', '13:30:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(172, '02-0630', 'VDOSRL94091127H700', 'Clave de Elector', 'RAUL VIDAL OSORIO', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '13:00:00', '13:30:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(173, '02-0909', 'VDSRMG80092827H101', 'Clave de Elector', 'MIGUEL VIDAL SUAREZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '13:00:00', '13:30:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(174, '02-0281', 'VLSNAL65111627H500', 'Clave de Elector', 'JOSE ALFREDO VELAZQUEZ SANCHEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '13:00:00', '13:30:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(175, '02-0968', 'VRLPVN82062230M700', 'Clave de Elector', 'VIANEY DEL CARMEN BRIONES LÓPEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '13:30:00', '14:00:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(176, '02-0089', 'VZLPRS79052407H501', 'Clave de Elector', 'ROSEMBERG VAZQUEZ LOPEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '13:30:00', '14:00:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(177, '02-0445', '2627025128227', 'SIAP', 'GEOVANNI VIDAL GONZALEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '13:30:00', '14:00:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(178, '02-0140', 'AGSNAL72101430H800', 'Clave de Elector', 'ALEJANDRO AGUILAR SANCHEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '13:30:00', '14:00:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(179, '02-0856', 'ALDZAL06073027M700', 'Clave de Elector', 'ALONDRA ALFONSO DIAZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '13:30:00', '14:00:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(180, '02-0425', 'APOSGS86022427H400', 'Clave de Elector', 'GUSTAVO APARICIO OSORIO', 'Ambas', 'Aprobado, con cápsula', '2026-12-16', '13:30:00', '14:00:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(181, '02-0534', 'AQFRJH00052927M900', 'Clave de Elector', 'JOHANA AQUINO FERNÁNDEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '09:00:00', '09:30:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(182, '02-0220', 'ARSNKR02081027M900', 'Clave de Elector', 'KARLA PAOLA ARIAS SÁNCHEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '09:00:00', '09:30:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(183, '02-0047', 'BLFNMG70071527M300', 'Clave de Elector', 'MAGNOLIA DEL CARMEN BELTRAN DE LA FUENTE', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '09:00:00', '09:30:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(184, '02-0157', 'BRAQSH93071927M500', 'Clave de Elector', 'SHEILA BARVERI AQUINO', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '09:00:00', '09:30:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(185, '02-0821', 'BRCBER91040127H000', 'Clave de Elector', 'ERICK BARRIENTOS COBIÁN', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '09:00:00', '09:30:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(186, '02-0769', 'BRCBLZ82071127M500', 'Clave de Elector', 'LUZMILA BARRIENTOS COBIAN', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '09:00:00', '09:30:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(187, '02-0145', 'BRCRLZ88050527M000', 'Clave de Elector', 'LUZ NANCY BARAHONA CORDOVA', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '09:30:00', '10:00:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(188, '02-0050', 'BTYZLC04120627M800', 'Clave de Elector', 'LUCIA BAUTISTA YAÑEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '09:30:00', '10:00:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(189, '02-0653', 'CHZRED60112407H700', 'Clave de Elector', 'EDGAR CHIU ZARATE', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '09:30:00', '10:00:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(190, '02-0248', 'CNGRKR97010327M800', 'Clave de Elector', 'KARLA JULISSA CANUL CANUL GREEN', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '09:30:00', '10:00:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(191, '02-0458', 'CRBTIS96051627M500', 'Clave de Elector', 'ISAMAR CRUZ BAUTISTA', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '09:30:00', '10:00:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(192, '02-0283', 'CRGLLR92090127M200', 'Clave de Elector', 'LAURA ROCIO CORNELIO GALLEGOS', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '09:30:00', '10:00:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(193, '02-0417', 'CROVES87032427M500', 'Clave de Elector', 'ESTELA DE LA CRUZ OVANDO', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '10:00:00', '10:30:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(194, '02-0416', 'CRPRAG96032327H700', 'Clave de Elector', 'AGUSTIN CORNELIO PRIEGO', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '10:00:00', '10:30:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(195, '02-0110', 'CRPRHD98041227M600', 'Clave de Elector', 'HEIDY CÓRDOVA PÉREZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '10:00:00', '10:30:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(196, '02-0639', 'CRRDLS03082827H000', 'Clave de Elector', 'LUIS ANGEL CORONA RUEDA', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '10:00:00', '10:30:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(197, '02-0370', 'CRRMAN08041627H500', 'Clave de Elector', 'ANGEL IVAN CORNELIO RAMOS', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '10:00:00', '10:30:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(198, '02-0194', 'CRRMJN93110927H600', 'Clave de Elector', 'JUAN CARLOS DE LA CRUZ RAMOS', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '10:00:00', '10:30:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(199, '02-0381', 'CRVZPT88090127M400', 'Clave de Elector', 'PATRICIA CORDOVA VÁZQUEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '10:30:00', '11:00:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(200, '02-0427', 'DMALSN74110127H400', 'Clave de Elector', 'SANTOS DOMINGUEZ ALEJANDRO', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '10:30:00', '11:00:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(201, '02-0947', 'DSSNMG99032427H200', 'Clave de Elector', 'MIGUEL DIAS DE LOS SANTOS', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '10:30:00', '11:00:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(202, '02-1052', 'DZSNIS88102127H000', 'Clave de Elector', 'ISAIAS DIAZ SANCHEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '10:30:00', '11:00:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(203, '02-1001', 'DZSNNN88102127H000', 'Clave de Elector', 'NAIN DIAZ SANCHEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '10:30:00', '11:00:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(204, '02-0581', 'FRULMR79110327M400', 'Clave de Elector', 'MARILU FERNANDEZ ULIN', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '10:30:00', '11:00:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(205, '02-0183', 'GLGRBR74041627H900', 'Clave de Elector', 'BERNARDO GALLEGOS GARCIA', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '11:00:00', '11:30:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(206, '02-0097', 'GMGLPT77081030M700', 'Clave de Elector', 'PATRICIA GOMEZ GALLEGOS', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '11:00:00', '11:30:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(207, '02-0495', 'GRCRYV00052327H200', 'Clave de Elector', 'YOVANI ALEJANDRO GERONIMO CORDOVA', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '11:00:00', '11:30:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(208, '02-0926', 'GRDMSH89080327M800', 'Clave de Elector', 'SHANIA LIZBETH GARCIA DOMINGUEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '11:00:00', '11:30:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(209, '02-0235', 'GRMNHG86041727H200', 'Clave de Elector', 'HUGO ENRIQUE GARCÍA MÉNDEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '11:00:00', '11:30:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(210, '02-0282', 'GRPEAN95102827H700', 'Clave de Elector', 'ANGEL DANIEL GARCIA PEÑA', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '11:00:00', '11:30:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(211, '02-0477', 'HDSNIT00060727M000', 'Clave de Elector', 'ITZEL KARELY HIDALGO SANTIAGO', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '11:30:00', '12:00:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(212, '02-0523', 'HRCLAN90101327M700', 'Clave de Elector', 'ANA MARIA HERNANDEZ CALDERON', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '11:30:00', '12:00:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(213, '02-0715', 'HRCLJS04071827H300', 'Clave de Elector', 'JESÚS MANUEL HERNÁNDEZ CALDERÓN', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '11:30:00', '12:00:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(214, '02-0949', 'HRCRAL99011027M300', 'Clave de Elector', 'ALEJANDRA GUADALUPE HERNANDEZ DE LA CRUZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '11:30:00', '12:00:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(215, '02-0686', 'HRCRKR00052027M000', 'Clave de Elector', 'KARINA DEL CARMEN HERNÁNDEZ DE LA CRUZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '11:30:00', '12:00:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(216, '02-0005', 'HRCRWL92022827H000', 'Clave de Elector', 'WILBERTH HERNANDEZ CARRILLO', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '11:30:00', '12:00:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(217, '02-0192', 'HRGMAH74010327H700', 'Clave de Elector', 'AHARON HERNANDEZ GOMEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '12:00:00', '12:30:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(218, '02-0090', 'HRHDNR89021127M400', 'Clave de Elector', 'NURIDIA ELENA HERNÁNDEZ HIDALGO', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '12:00:00', '12:30:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(219, '02-0106', 'HRIZAR73040827M100', 'Clave de Elector', 'ARACELI HERNANDEZ IZQUIERDO', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '12:00:00', '12:30:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(220, '02-0086', 'HRLMMR04022827H900', 'Clave de Elector', 'MARIO ALBERTO HERNÁNDEZ LIMÓN', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '12:00:00', '12:30:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(221, '02-0541', 'JMCNAL78120627M400', 'Clave de Elector', 'ALMA ROSA JIMÉNEZ CANUL', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '12:00:00', '12:30:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(222, '02-0579', 'JMCNMY84080827M900', 'Clave de Elector', 'MAYRA CRISTAL JIMÉNEZ CANUL', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '12:00:00', '12:30:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(223, '02-0032', 'JMMNLD98022027M000', 'Clave de Elector', 'LEIDY DIANA JIMENEZ MENA', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '12:30:00', '13:00:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(224, '02-0952', 'LNALRS68090427M200', 'Clave de Elector', 'ROSA LILI LEON ALVAREZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '12:30:00', '13:00:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(225, '02-0136', 'LNBRJN92082827M200', 'Clave de Elector', 'JANET DEL CARMEN LEON BRITO', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '12:30:00', '13:00:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(226, '02-0713', 'LPISED96033127H800', 'Clave de Elector', 'JOSE EDUARDO LOPEZ ISIDRO', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '12:30:00', '13:00:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(227, '02-0476', 'LPSNBL68020127H700', 'Clave de Elector', 'BALDEMAR LOPEZ SANCHEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '12:30:00', '13:00:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(228, '02-0312', 'LPVLNR95071227M100', 'Clave de Elector', 'NURI ESTEFANIA LOPEZ VELAZQUEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '12:30:00', '13:00:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(229, '02-0095', 'LRRMAD76103027M200', 'Clave de Elector', 'ADRIANA  LARA RAMIREZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '13:00:00', '13:30:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(230, '02-0609', 'LRRMTL91103127H100', 'Clave de Elector', 'TILO FRANCISCO LARA ROMERO', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '13:00:00', '13:30:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(231, '02-0819', 'MNAGAN90073127H300', 'Clave de Elector', 'JOSE ANGEL MENDOZA AGUILAR', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '13:00:00', '13:30:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(232, '02-0072', 'MNCRGD91121127M300', 'Clave de Elector', 'GUADALUPE MENA DE LA CRUZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '13:00:00', '13:30:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(233, '02-0374', 'MNCRWL87092227H400', 'Clave de Elector', 'WILLIAM MONTIEL DE LA CRUZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '13:00:00', '13:30:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(234, '02-0379', 'MNPRCR68110427M700', 'Clave de Elector', 'CARLOTA MONTEJO PRIEGO', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '13:00:00', '13:30:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(235, '02-0165', 'MNRMGD93120727H000', 'Clave de Elector', 'JOSE GUADALUPE MENDEZ RAMOS', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '13:30:00', '14:00:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(236, '02-0414', 'MRGNKR82112027M800', 'Clave de Elector', 'KARINA MORALES GONZALEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '13:30:00', '14:00:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(237, '02-0208', 'MRGRJL84042330H800', 'Clave de Elector', 'JOEL MIRANDA GARCIA', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '13:30:00', '14:00:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(238, '02-0094', 'MRHDCR93032127M100', 'Clave de Elector', 'CARMELINA EDITH MARTINEZ HIDALGO', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '13:30:00', '14:00:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(239, '02-0505', 'MRMNLS98011027H100', 'Clave de Elector', 'LUIS BERNARDO MARTINEZ MONTEJO', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '13:30:00', '14:00:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(240, '02-0652', 'MRPRFB78062730M600', 'Clave de Elector', 'FABIOLA MORALES PÉREZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-17', '13:30:00', '14:00:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(241, '02-0832', 'MRUSLC89111427M900', 'Clave de Elector', 'LUCERITO MARTINEZ USCANGA', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '09:00:00', '09:30:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(242, '02-0009', 'MRVZIS03091021H700', 'Clave de Elector', 'ISAIAS MARTINEZ VAZQUEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '09:00:00', '09:30:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(243, '02-0782', 'OVPLJL96012827M200', 'Clave de Elector', 'JULIA JANETH OVANDO PALMA', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '09:00:00', '09:30:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(244, '02-0874', 'PDHRAL85072927H500', 'Clave de Elector', 'ALVARO PADRON HERNANDEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '09:00:00', '09:30:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(245, '02-0551', 'PRCNIV83021607H501', 'Clave de Elector', 'IVAN HUMBERTO PEREZ CONSTANTINO', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '09:00:00', '09:30:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(246, '02-0481', 'PRCNLD74062127M600', 'Clave de Elector', 'LIDIA MERCEDES PEREZ CONTRERAS', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '09:00:00', '09:30:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(247, '02-0299', 'PRCSCR76010927M100', 'Clave de Elector', 'MARIA DEL CARMEN PEREZ CASTELLANOS', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '09:30:00', '10:00:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(248, '02-0447', 'PRNRJN83062327M100', 'Clave de Elector', 'JUANA MARÍA PEREZ NARANJO', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '09:30:00', '10:00:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(249, '02-0743', 'PRPCFR82060727H900', 'Clave de Elector', 'FERNANDO PEREZ PACHECO', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '09:30:00', '10:00:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(250, '02-0888', 'QRTRMR76060227M800', 'Clave de Elector', 'MARILU QUIROGA TORRES', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '09:30:00', '10:00:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(251, '02-0643', 'RBMRRY97040927M600', 'Clave de Elector', 'REYNA YAZMIN RABELO MARTINEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '09:30:00', '10:00:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(252, '02-1042', 'RCCRLS01120427H400', 'Clave de Elector', 'LUIS FERNANDO RECINOS CRUZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '09:30:00', '10:00:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(253, '02-0027', 'RDCRRC96090527H600', 'Clave de Elector', 'RICARDO RODRÍGUEZ CARRILLO', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '10:00:00', '10:30:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(254, '02-1047', 'RDHRMR03102321M900', 'Clave de Elector', 'MARIA JOSE RODRIGUEZ HERNÁNDEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '10:00:00', '10:30:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(255, '02-0400', 'RDRDMT87051027H100', 'Clave de Elector', 'MATEO RODRIGUEZ RODRIGUEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '10:00:00', '10:30:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(256, '02-0786', 'RDSLAL97021627M000', 'Clave de Elector', 'ALEJANDRA RODRIGUEZ SILVAN', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '10:00:00', '10:30:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(257, '02-0292', 'RDVZAD01082327H400', 'Clave de Elector', 'ADRIAN EUGENIO RUEDA VAZQUEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '10:00:00', '10:30:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(258, '02-0504', 'RMADMR83051327M000', 'Clave de Elector', 'MARIELA RAMOS ADORNO', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '10:00:00', '10:30:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(259, '02-0178', 'RMGMAN85012327M400', 'Clave de Elector', 'ANA MARIA RAMIREZ GAMAS', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '10:30:00', '11:00:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(260, '02-0608', 'RMGMDN00101627M000', 'Clave de Elector', 'DIANA LAURA ROMERO GAMAS', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '10:30:00', '11:00:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(261, '02-0818', 'RSCLCH04080727H700', 'Clave de Elector', 'CHRISTIAN JARED ROSIQUE COLLADO', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '10:30:00', '11:00:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(262, '02-0943', 'RSJMCR01041227H000', 'Clave de Elector', 'JOSE CARLOS ROSIQUE JIMENEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '10:30:00', '11:00:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(263, '02-0804', 'RSMYJL92120227H800', 'Clave de Elector', 'JOEL DE LA ROSA MAY', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '10:30:00', '11:00:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(264, '02-0256', 'RVLPAN00080227H800', 'Clave de Elector', 'ANGEL ANTONIO RIVERA LOPEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '10:30:00', '11:00:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(265, '02-0060', 'RVMNRL77040227H000', 'Clave de Elector', 'RAUL RIVERA MONTEJO', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '11:00:00', '11:30:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(266, '02-0065', 'SNALLS96021927M500', 'Clave de Elector', 'LISSET SANCHEZ ALOR', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '11:00:00', '11:30:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(267, '02-0041', 'SNALMR04121427M200', 'Clave de Elector', 'MARTHA GUADALUPE SANCHEZ ALVAREZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '11:00:00', '11:30:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(268, '02-0120', 'SNBRGB72090327H400', 'Clave de Elector', 'JOSE GABRIEL SANCHEZ BURELOS', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '11:00:00', '11:30:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(269, '02-0512', 'SNBTMR84022327M601', 'Clave de Elector', 'MIRNA SANCHEZ BAUTISTA', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '11:00:00', '11:30:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(270, '02-0021', 'SNDMRM78101507H000', 'Clave de Elector', 'ROMAN SANCHEZ DOMINGUEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '11:00:00', '11:30:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(271, '02-0525', 'SNGRTN96110627M400', 'Clave de Elector', 'TANIA GUADALUPE DE LOS SANTOS GREEEN', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '11:30:00', '12:00:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(272, '02-0852', 'SNLPIB96041027M100', 'Clave de Elector', 'IBIRIDIANA SANCHEZ LOPEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '11:30:00', '12:00:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(273, '02-0522', 'SNSDLN00101727H600', 'Clave de Elector', 'LEONARDO ENRIQUE SANCHEZ SEDANO', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '11:30:00', '12:00:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(274, '02-0453', 'SRCRJN84030627M400', 'Clave de Elector', 'JEANETTE SUAREZ CRUZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '11:30:00', '12:00:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(275, '02-0593', 'TRJLOM90082927H700', 'Clave de Elector', 'OMAR TRONCO JULIAN', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '11:30:00', '12:00:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(276, '02-0403', 'ULRMEM07102827H300', 'Clave de Elector', 'EMILIO ENRIQUE ULIN RAMOS', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '11:30:00', '12:00:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(277, '02-0412', 'VLANYS01050627M200', 'Clave de Elector', 'YOSELINE DEL CARMEN VELUETA ANGLES', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '12:00:00', '12:30:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(278, '02-0701', 'VLCRDN08020327M900', 'Clave de Elector', 'DANIELA VELÁZQUEZ CURIEL', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '12:00:00', '12:30:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(279, '02-0683', 'VLRDGR87051427M700', 'Clave de Elector', 'GEORGINA DEL CARMEN VELAZQUEZ RODRIGUEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '12:00:00', '12:30:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33');
INSERT INTO `candidates` (`id`, `folio`, `clave_id`, `tipo_clave`, `full_name`, `figura`, `estatus_padron`, `interview_date`, `start_time`, `end_time`, `pair_id`, `status`, `arrival_time`, `created_at`, `updated_at`) VALUES
(280, '02-0693', 'VRRDAR96051327M400', 'Clave de Elector', 'ARIDALY VARGAS RODRIGUEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '12:00:00', '12:30:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(281, '02-0501', 'VZCLAD04120827M200', 'Clave de Elector', 'ADRIANA VÁZQUEZ CALDERÓN', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '12:00:00', '12:30:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(282, '02-0421', 'VZJMRS88082327M600', 'Clave de Elector', 'ROSA MARGARITA VAZQUEZ JIMÉNEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '12:00:00', '12:30:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(283, '02-0286', 'VZMRAD78083027M900', 'Clave de Elector', 'ADRIANA VAZQUEZ MARTINEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '12:30:00', '13:00:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(284, '02-0846', 'ZPFLMN68032927H200', 'Clave de Elector', 'JOSE MANUEL ZAPATA FLORES', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '12:30:00', '13:00:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(285, '02-1051', 'ACGRFR00081627H900', 'Clave de Elector', 'FRANCISCO RENE ACOSTA GARCIA', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '12:30:00', '13:00:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(286, '02-0371', 'ACPRRS98021827M400', 'Clave de Elector', 'ROSA AMADA ACUÑA PEREZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '12:30:00', '13:00:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(287, '02-0084', 'AGGMIS99111727M900', 'Clave de Elector', 'ISIS MARAY AGUIRRE GOMEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '12:30:00', '13:00:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(288, '02-0855', 'ALBRMS87092027H200', 'Clave de Elector', 'MOISES HUMBERTO ALEJANDRO BROCA', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '12:30:00', '13:00:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(289, '02-0258', 'ALJMMR98040127M400', 'Clave de Elector', 'MARISELA ALAMILLA JIMENEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '13:00:00', '13:30:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(290, '02-0499', 'ALRMCR02121627H200', 'Clave de Elector', 'CARLOS YAHIR ALMEIDA RAMIREZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '13:00:00', '13:30:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(291, '02-0380', 'ALRMLS02101727H500', 'Clave de Elector', 'LUIS ALAN ALMEIDA RAMIREZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '13:00:00', '13:30:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(292, '02-0884', 'ALVRCR93052727M300', 'Clave de Elector', 'CAROLINA ALVARADO VERONICO', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '13:00:00', '13:30:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(293, '02-0200', 'ALVRPS85053127M500', 'Clave de Elector', 'PASTORA ALVARADO VERONICO', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '13:00:00', '13:30:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(294, '02-0293', 'ARLPAD85011327M700', 'Clave de Elector', 'AIDDE ARIAS LOPEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '13:00:00', '13:30:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(295, '02-0143', 'ARORMG91011727M400', 'Clave de Elector', 'MARIA MAGDALENA AREVALO ORTIZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '13:30:00', '14:00:00', 1, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(296, '02-0809', 'AVBRJS99081827H800', 'Clave de Elector', 'JESUS EDUARDO AVALOS BRITO', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '13:30:00', '14:00:00', 2, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(297, '02-0641', 'AVGNAN92062630M300', 'Clave de Elector', 'ANAHI AVALOS GONZALEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '13:30:00', '14:00:00', 3, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(298, '02-0001', 'AVVZAN99082530H800', 'Clave de Elector', 'ANDY ZUKEY AVALOS VAZQUEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '13:30:00', '14:00:00', 4, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(299, '02-0783', 'BHMRYR92100117M900', 'Clave de Elector', 'YARELI BAHENA MARTÍNEZ', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '13:30:00', '14:00:00', 5, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33'),
(300, '02-0214', 'BLRVLS04112127H700', 'Clave de Elector', 'LUIS MIGUEL BALCAZAR RAVANALES', 'Ambas', 'Aprobado, con cápsula', '2026-12-18', '13:30:00', '14:00:00', 6, 'pendiente', NULL, '2026-12-07 19:44:33', '2026-12-07 19:44:33');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `evaluations`
--

CREATE TABLE `evaluations` (
  `id` int(10) UNSIGNED NOT NULL,
  `candidate_id` int(10) UNSIGNED NOT NULL,
  `interviewer_id` int(10) UNSIGNED NOT NULL,
  `role_slot` tinyint(1) NOT NULL COMMENT '1 = E1, 2 = E2',
  `downloaded_at` datetime DEFAULT NULL,
  `uploaded_at` datetime DEFAULT NULL,
  `score_se` decimal(6,3) DEFAULT NULL,
  `score_cae` decimal(6,3) DEFAULT NULL,
  `file_name` varchar(150) DEFAULT NULL COMMENT 'Ej. TAB_JDE02_02-0001_E1.xlsx',
  `file_path` varchar(255) DEFAULT NULL COMMENT 'Ruta en writable/uploads/evaluaciones/',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `evaluation_pairs`
--

CREATE TABLE `evaluation_pairs` (
  `id` int(10) UNSIGNED NOT NULL,
  `pair_name` varchar(100) NOT NULL COMMENT 'Ej. Pareja A - Sala 1',
  `interviewer_1_id` int(10) UNSIGNED NOT NULL,
  `interviewer_2_id` int(10) UNSIGNED NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `evaluation_pairs`
--

INSERT INTO `evaluation_pairs` (`id`, `pair_name`, `interviewer_1_id`, `interviewer_2_id`, `active`, `created_at`, `updated_at`) VALUES
(1, 'Pareja A · Sala 1', 1, 7, 1, '2026-12-04 23:51:12', NULL),
(2, 'Pareja B · Sala 2', 2, 8, 1, '2026-12-04 23:51:12', NULL),
(3, 'Pareja C · Sala 3', 3, 9, 1, '2026-12-04 23:51:12', NULL),
(4, 'Pareja D · Sala 4', 4, 10, 1, '2026-12-04 23:51:12', NULL),
(5, 'Pareja E · Sala 5', 5, 11, 1, '2026-12-04 23:51:12', NULL),
(6, 'Pareja F · Sala 6', 6, 12, 1, '2026-12-04 23:51:12', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `interviewers`
--

CREATE TABLE `interviewers` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL COMMENT 'FK a users.id de Shield',
  `full_name` varchar(150) NOT NULL,
  `job_title` varchar(120) NOT NULL COMMENT 'Puesto o cargo institucional',
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `interviewers`
--

INSERT INTO `interviewers` (`id`, `user_id`, `full_name`, `job_title`, `active`, `created_at`, `updated_at`) VALUES
(1, 3, 'Lic. Christian Landis Rito', 'Vocal Secretario de Junta Distrital', 1, '2026-12-04 23:51:06', NULL),
(2, 4, 'Lic. Edith Molgado Olivares', 'Vocal Ejecutiva de Junta Distrital', 1, '2026-12-04 23:51:07', NULL),
(3, 5, 'Lic. Nelson Emmanuel Chable Castillo', 'Vocal de Capacitación Electoral y Educación Cívica', 1, '2026-12-04 23:51:07', NULL),
(4, 6, 'Lic. Jenner Mendoza García', 'E.D. Vocal de Organización Electoral', 1, '2026-12-04 23:51:08', NULL),
(5, 7, 'Lic. Karla Leticia Pascacio Moreno', 'Vocal del Registro Federal de Electores', 1, '2026-12-04 23:51:08', NULL),
(6, 8, 'Lic. Rosario Hernández Agundes', 'Jefe de Proyectos', 1, '2026-12-04 23:51:09', NULL),
(7, 9, 'C. Beatriz Rivera Hernández', 'Consejero/a Tab02-01', 1, '2026-12-04 23:51:09', NULL),
(8, 10, 'C. Carolina Hernández Jiménez', 'Consejero/a Tab02-02', 1, '2026-12-04 23:51:10', NULL),
(9, 11, 'C. Karla Elena Cuervo Salinas', 'Consejero/a Tab02-03', 1, '2026-12-04 23:51:10', NULL),
(10, 12, 'C. José Manuel Rodríguez Ramos', 'Consejero/a Tab02-04', 1, '2026-12-04 23:51:11', NULL),
(11, 13, 'C. Víctor Antonio Hernández Ovando', 'Consejero/a Tab02-05', 1, '2026-12-04 23:51:11', NULL),
(12, 14, 'C. Edgar Díaz Olán', 'Consejero/a Tab02-06', 1, '2026-12-04 23:51:12', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `journey_configs`
--

CREATE TABLE `journey_configs` (
  `id` int(10) UNSIGNED NOT NULL,
  `entidad` varchar(10) NOT NULL DEFAULT 'TAB',
  `junta` varchar(20) NOT NULL DEFAULT 'JDE02',
  `distrito` varchar(10) NOT NULL DEFAULT '02',
  `template_path` varchar(255) DEFAULT NULL COMMENT 'Ruta en writable/uploads/plantillas/',
  `template_original_name` varchar(150) DEFAULT NULL,
  `template_password_enc` text DEFAULT NULL COMMENT 'Cifrada con CI4 Encrypter',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `journey_configs`
--

INSERT INTO `journey_configs` (`id`, `entidad`, `junta`, `distrito`, `template_path`, `template_original_name`, `template_password_enc`, `created_at`, `updated_at`) VALUES
(1, 'TAB', 'JDE02', '02', NULL, NULL, NULL, '2026-12-04 23:51:12', '2026-12-07 19:44:33');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `migrations`
--

CREATE TABLE `migrations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `version` varchar(255) NOT NULL,
  `class` varchar(255) NOT NULL,
  `group` varchar(255) NOT NULL,
  `namespace` varchar(255) NOT NULL,
  `time` int(11) NOT NULL,
  `batch` int(11) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `migrations`
--

INSERT INTO `migrations` (`id`, `version`, `class`, `group`, `namespace`, `time`, `batch`) VALUES
(1, '2020-12-28-223112', 'CodeIgniter\\Shield\\Database\\Migrations\\CreateAuthTables', 'default', 'CodeIgniter\\Shield', 1796417821, 1),
(2, '2021-07-04-041948', 'CodeIgniter\\Settings\\Database\\Migrations\\CreateSettingsTable', 'default', 'CodeIgniter\\Settings', 1796417821, 1),
(3, '2021-11-14-143905', 'CodeIgniter\\Settings\\Database\\Migrations\\AddContextColumn', 'default', 'CodeIgniter\\Settings', 1796417821, 1),
(4, '2026-07-20-181246', 'CodeIgniter\\Settings\\Database\\Migrations\\ConvertSqlsrvValueColumn', 'default', 'CodeIgniter\\Settings', 1796417821, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `settings`
--

CREATE TABLE `settings` (
  `id` int(9) NOT NULL,
  `class` varchar(255) NOT NULL,
  `key` varchar(255) NOT NULL,
  `value` text DEFAULT NULL,
  `type` varchar(31) NOT NULL DEFAULT 'string',
  `context` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `users`
--

CREATE TABLE `users` (
  `id` int(11) UNSIGNED NOT NULL,
  `username` varchar(30) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `status_message` varchar(255) DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 0,
  `last_active` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `users`
--

INSERT INTO `users` (`id`, `username`, `status`, `status_message`, `active`, `last_active`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'admin', NULL, NULL, 1, '2026-12-07 19:30:37', '2026-12-04 23:51:04', '2026-12-04 23:51:04', NULL),
(2, 'guia', NULL, NULL, 1, NULL, '2026-12-04 23:51:05', '2026-12-04 23:51:05', NULL),
(3, 'christian.landis', NULL, NULL, 1, NULL, '2026-12-04 23:51:06', '2026-12-04 23:51:06', NULL),
(4, 'edith.molgado', NULL, NULL, 1, NULL, '2026-12-04 23:51:06', '2026-12-04 23:51:06', NULL),
(5, 'nelson.chable', NULL, NULL, 1, NULL, '2026-12-04 23:51:07', '2026-12-04 23:51:07', NULL),
(6, 'jenner.mendoza', NULL, NULL, 1, NULL, '2026-12-04 23:51:07', '2026-12-04 23:51:07', NULL),
(7, 'karla.pascacio', NULL, NULL, 1, NULL, '2026-12-04 23:51:08', '2026-12-04 23:51:08', NULL),
(8, 'rosario.hernandez', NULL, NULL, 1, NULL, '2026-12-04 23:51:08', '2026-12-04 23:51:08', NULL),
(9, 'beatriz.rivera', NULL, NULL, 1, NULL, '2026-12-04 23:51:09', '2026-12-04 23:51:09', NULL),
(10, 'carolina.hernandez', NULL, NULL, 1, NULL, '2026-12-04 23:51:09', '2026-12-04 23:51:09', NULL),
(11, 'karla.cuervo', NULL, NULL, 1, NULL, '2026-12-04 23:51:10', '2026-12-04 23:51:10', NULL),
(12, 'jose.rodriguez', NULL, NULL, 1, NULL, '2026-12-04 23:51:10', '2026-12-04 23:51:10', NULL),
(13, 'victor.hernandez', NULL, NULL, 1, NULL, '2026-12-04 23:51:11', '2026-12-04 23:51:11', NULL),
(14, 'edgar.diaz', NULL, NULL, 1, NULL, '2026-12-04 23:51:11', '2026-12-04 23:51:11', NULL);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `auth_groups_users`
--
ALTER TABLE `auth_groups_users`
  ADD PRIMARY KEY (`id`),
  ADD KEY `auth_groups_users_user_id_foreign` (`user_id`);

--
-- Indices de la tabla `auth_identities`
--
ALTER TABLE `auth_identities`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `type_secret` (`type`,`secret`),
  ADD KEY `user_id` (`user_id`);

--
-- Indices de la tabla `auth_logins`
--
ALTER TABLE `auth_logins`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_type_identifier` (`id_type`,`identifier`),
  ADD KEY `user_id` (`user_id`);

--
-- Indices de la tabla `auth_permissions_users`
--
ALTER TABLE `auth_permissions_users`
  ADD PRIMARY KEY (`id`),
  ADD KEY `auth_permissions_users_user_id_foreign` (`user_id`);

--
-- Indices de la tabla `auth_remember_tokens`
--
ALTER TABLE `auth_remember_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `selector` (`selector`),
  ADD KEY `auth_remember_tokens_user_id_foreign` (`user_id`);

--
-- Indices de la tabla `auth_token_logins`
--
ALTER TABLE `auth_token_logins`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_type_identifier` (`id_type`,`identifier`),
  ADD KEY `user_id` (`user_id`);

--
-- Indices de la tabla `candidates`
--
ALTER TABLE `candidates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `folio` (`folio`),
  ADD KEY `idx_date_pair` (`interview_date`,`pair_id`),
  ADD KEY `fk_cand_pair` (`pair_id`);

--
-- Indices de la tabla `evaluations`
--
ALTER TABLE `evaluations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_cand_slot` (`candidate_id`,`role_slot`),
  ADD KEY `fk_eval_int` (`interviewer_id`);

--
-- Indices de la tabla `evaluation_pairs`
--
ALTER TABLE `evaluation_pairs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_pair_e1` (`interviewer_1_id`),
  ADD KEY `fk_pair_e2` (`interviewer_2_id`);

--
-- Indices de la tabla `interviewers`
--
ALTER TABLE `interviewers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- Indices de la tabla `journey_configs`
--
ALTER TABLE `journey_configs`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `auth_groups_users`
--
ALTER TABLE `auth_groups_users`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `auth_identities`
--
ALTER TABLE `auth_identities`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `auth_logins`
--
ALTER TABLE `auth_logins`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `auth_permissions_users`
--
ALTER TABLE `auth_permissions_users`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `auth_remember_tokens`
--
ALTER TABLE `auth_remember_tokens`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `auth_token_logins`
--
ALTER TABLE `auth_token_logins`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `candidates`
--
ALTER TABLE `candidates`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=301;

--
-- AUTO_INCREMENT de la tabla `evaluations`
--
ALTER TABLE `evaluations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `evaluation_pairs`
--
ALTER TABLE `evaluation_pairs`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `interviewers`
--
ALTER TABLE `interviewers`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de la tabla `journey_configs`
--
ALTER TABLE `journey_configs`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `settings`
--
ALTER TABLE `settings`
  MODIFY `id` int(9) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `auth_groups_users`
--
ALTER TABLE `auth_groups_users`
  ADD CONSTRAINT `auth_groups_users_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `auth_identities`
--
ALTER TABLE `auth_identities`
  ADD CONSTRAINT `auth_identities_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `auth_permissions_users`
--
ALTER TABLE `auth_permissions_users`
  ADD CONSTRAINT `auth_permissions_users_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `auth_remember_tokens`
--
ALTER TABLE `auth_remember_tokens`
  ADD CONSTRAINT `auth_remember_tokens_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `candidates`
--
ALTER TABLE `candidates`
  ADD CONSTRAINT `fk_cand_pair` FOREIGN KEY (`pair_id`) REFERENCES `evaluation_pairs` (`id`);

--
-- Filtros para la tabla `evaluations`
--
ALTER TABLE `evaluations`
  ADD CONSTRAINT `fk_eval_cand` FOREIGN KEY (`candidate_id`) REFERENCES `candidates` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_eval_int` FOREIGN KEY (`interviewer_id`) REFERENCES `interviewers` (`id`);

--
-- Filtros para la tabla `evaluation_pairs`
--
ALTER TABLE `evaluation_pairs`
  ADD CONSTRAINT `fk_pair_e1` FOREIGN KEY (`interviewer_1_id`) REFERENCES `interviewers` (`id`),
  ADD CONSTRAINT `fk_pair_e2` FOREIGN KEY (`interviewer_2_id`) REFERENCES `interviewers` (`id`);

--
-- Filtros para la tabla `interviewers`
--
ALTER TABLE `interviewers`
  ADD CONSTRAINT `fk_interviewer_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
