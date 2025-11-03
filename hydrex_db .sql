-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 30, 2024 at 06:15 PM
-- Server version: 10.11.10-MariaDB-cll-lve
-- PHP Version: 8.3.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `hydrexid1_movies`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `title` varchar(100) NOT NULL,
  `description` varchar(255) NOT NULL,
  `status` int(11) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `position` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `title`, `description`, `status`, `slug`, `position`) VALUES
(3, 'PHIM LẺ', 'Là những phim mới cập nhật', 1, 'phim-le', 2),
(5, 'PHIM MỚI', 'Phim mới cập nhật............................................................................................................................................................................', 1, 'phim-moi', 3),
(6, 'PHIM BỘ', 'là phim nhiều tập', 1, 'phim-bo', 1),
(8, 'Anime', 'là hoạt hình của Nhật Bản', 1, 'anime', 0);

-- --------------------------------------------------------

--
-- Table structure for table `countries`
--

CREATE TABLE `countries` (
  `id` int(11) NOT NULL,
  `title` varchar(100) NOT NULL,
  `description` varchar(255) NOT NULL,
  `status` int(11) NOT NULL,
  `slug` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `countries`
--

INSERT INTO `countries` (`id`, `title`, `description`, `status`, `slug`) VALUES
(1, 'Việt Nam', 'Phim đến từ đất nước quê nhà Việt nam', 1, 'viet-nam'),
(3, 'Trung Quốc', 'Phim đến từ Trung Hoa', 1, 'trung-quoc'),
(4, 'Thái Lan', 'Thái Lan', 1, 'thai-lan'),
(5, 'Âu Mỹ', 'là phim đến từ Âu Mỹ', 1, 'au-my'),
(6, 'Nhật Bản', 'là vùng đất mặt trời mọc', 1, 'nhat-ban'),
(7, 'Hoa Kỳ', 'phim đến từ Hoa Kỳ', 1, 'hoa-ky'),
(8, 'Hàn Quốc', 'phim đến từ Hàn.......................................................................................................................................................................', 1, 'han-quoc');

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `password` varchar(100) NOT NULL,
  `date_created` varchar(50) NOT NULL,
  `status` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`id`, `name`, `email`, `password`, `date_created`, `status`) VALUES
(1, 'admin', 'admin@gmail.com', '8d20efb20608275970622d9b43188a15', '2023-06-07 19:24:39', 1),
(3, 'huy123', 'huy123@gmail.com', 'c751a5d5f64572eca349b293b048c12b', '2023-06-07 20:59:10', 1),
(4, 'huysieuvip2005@gmail.com', 'huysieuvip2005@gmail.com', 'f743b53c2aca867b03f37939c04e7c37', '2024-11-08 01:26:42', 1),
(5, 'Lê Nhật Huy', 'hydrex.129@gmail.com', 'f743b53c2aca867b03f37939c04e7c37', '2024-11-14 15:10:41', 1),
(6, 'webnhushit', 'kiennx.23ai@vku.udn.vn', '00031858cd4f371151c3faf087c036c2', '2024-11-15 07:39:56', 1),
(7, 'ROOT', 'nguyenmanhtoan456@gmai.com', 'ff9830c42660c1dd1942844f8069b74a', '2024-11-15 10:28:02', 1),
(8, 'root', 'nguyenmanhtoan456@gmai.com', 'a5a27a20da3a3b9d23808ef1571c588d', '2024-11-15 10:29:34', 1),
(9, 'hoàng97', 'mikewacom20@gmail.com', '96e79218965eb72c92a549dd5a330112', '2024-11-15 11:02:47', 1),
(10, 'Lâm', 'lam290681291981@gmail.com', '4a285e5a7dcd239439ef1d42943ab85d', '2024-11-15 17:31:03', 1),
(11, 'Hào Nguyễn', 'Haochau5896@gmail.com', '7d95e70c5779aa6e87dc8e12a249a4fe', '2024-11-15 21:14:05', 1),
(12, 'Linh trúc', 'linhnguyen30052010@gmail.com', 'e91eaceea06774ffb50f0c0ad6da8051', '2024-11-15 21:21:29', 1),
(13, 'Linh', 'linhnguye30052010@gmail.com', 'b76b87fd098cf01ac9d74864b8a39600', '2024-11-15 21:22:44', 1),
(14, 'Admin', 'd9fJpT5q2v3U7kW8xA@gmail.com', 'b20e53a2d6e6b40f87b4d11bd8d98d61', '2024-11-15 23:26:34', 1),
(15, 'hung', 'hung111222m@gmail.com', '5407cdb7621bf4688e069f627fc3a496', '2024-11-16 15:48:00', 1),
(16, 'hung', 'an123@gmail.com', 'e10adc3949ba59abbe56e057f20f883e', '2024-11-18 10:17:57', 1),
(17, 'Song Ngân', 'nganbps.23el@vku.udn.vn', 'c05b85cadf9a18e214d9aafec2da969b', '2024-11-19 22:26:40', 1),
(18, 'Đinh Trần Tiến Minh', 'tienminhdinhtranmk146@gmail.com', 'e10adc3949ba59abbe56e057f20f883e', '2024-11-19 23:21:28', 1),
(19, 'Hưng nè....!!!', 'hungdang.220405@gmail.com', 'dfa7757433954f04b960ff22dc03891f', '2024-11-19 23:39:28', 1),
(20, 'Hưng nè....', 'hungdang.220405@gmail.com', 'f6d9fdfccd23901cb9f26cc9e957434f', '2024-11-19 23:40:27', 1),
(21, 'Thủ khoa đầu ra', 'lelananhlonglanhthuymi@gmail.com', '00a1f187721c63501356bf791e69382c', '2024-11-21 12:51:42', 1),
(22, 'Hacker', 'hacker@hotmail.com', 'cf787ad3ebe79129ba3a149b6b287bf7', '2024-11-21 22:35:38', 1),
(23, 'toanSRC', 'toan@gmail.com', 'e10adc3949ba59abbe56e057f20f883e', '2024-11-22 11:09:22', 1),
(24, 'Châu', 'chau.lee009@gmail.com', '9d1f171f7f0ef0bf2d6dbc080d76fd7c', '2024-11-22 18:34:11', 1),
(25, 'BzuKwak', 'chau.lee009@gmail.com', 'bbf050d59415b239e3194e9e98db0359', '2024-11-23 09:45:18', 1),
(26, 'dino', 'dino@gmail.com', '827ccb0eea8a706c4c34a16891f84e7b', '2024-11-24 15:06:06', 1);

-- --------------------------------------------------------

--
-- Table structure for table `customer_balance`
--

CREATE TABLE `customer_balance` (
  `id` int(11) NOT NULL,
  `balance` varchar(20) NOT NULL,
  `date_created` varchar(50) NOT NULL,
  `customer_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer_balance`
--

INSERT INTO `customer_balance` (`id`, `balance`, `date_created`, `customer_id`) VALUES
(1, '225700', '2023-06-07 19:24:39', 1),
(3, '20000', '', 3),
(4, '900000', '2024-11-08 01:26:42', 4),
(5, '0', '2024-11-14 15:10:41', 5),
(6, '250000', '2024-11-15 07:39:56', 6),
(7, '0', '2024-11-15 10:28:02', 7),
(8, '0', '2024-11-15 10:29:34', 8),
(9, '0', '2024-11-15 11:02:47', 9),
(10, '0', '2024-11-15 17:31:03', 10),
(11, '200000', '2024-11-15 21:14:05', 11),
(12, '0', '2024-11-15 21:21:29', 12),
(13, '0', '2024-11-15 21:22:44', 13),
(14, '150000', '2024-11-15 23:26:34', 14),
(15, '0', '2024-11-16 15:48:00', 15),
(16, '0', '2024-11-18 10:17:57', 16),
(17, '0', '2024-11-19 22:26:40', 17),
(18, '0', '2024-11-19 23:21:28', 18),
(19, '250000', '2024-11-19 23:39:28', 19),
(20, '200000', '2024-11-19 23:40:27', 20),
(21, '0', '2024-11-21 12:51:42', 21),
(22, '0', '2024-11-21 22:35:38', 22),
(23, '0', '2024-11-22 11:09:22', 23),
(24, '200000', '2024-11-22 18:34:11', 24),
(25, '150000', '2024-11-23 09:45:18', 25),
(26, '262345', '2024-11-24 15:06:06', 26);

-- --------------------------------------------------------

--
-- Table structure for table `customer_buys`
--

CREATE TABLE `customer_buys` (
  `id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `package_id` int(11) NOT NULL,
  `date_created` varchar(50) NOT NULL,
  `date_expired` varchar(50) NOT NULL,
  `status` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer_buys`
--

INSERT INTO `customer_buys` (`id`, `customer_id`, `package_id`, `date_created`, `date_expired`, `status`) VALUES
(9, 1, 2, '2023-06-10 12:17:26', '2023-07-10 12:17:26', 1),
(11, 4, 2, '2024-11-08 01:26:49', '2024-12-08 01:26:49', 1),
(12, 3, 0, '2024-11-09 23:09:35', '2024-12-09 23:09:35', 1),
(13, 5, 0, '2024-11-14 15:11:03', '2024-12-14 15:11:03', 1),
(14, 6, 2, '2024-11-15 07:40:09', '2024-12-15 07:40:09', 1),
(15, 8, 0, '2024-11-15 10:29:49', '2024-12-15 10:29:49', 1),
(16, 9, 0, '2024-11-15 11:03:58', '2024-12-15 11:03:58', 1),
(17, 10, 0, '2024-11-15 17:31:12', '2024-12-15 17:31:12', 1),
(18, 11, 0, '2024-11-15 21:14:31', '2024-12-15 21:14:31', 1),
(19, 13, 0, '2024-11-15 21:23:01', '2024-12-15 21:23:01', 1),
(20, 14, 2, '2024-11-15 23:26:42', '2024-12-15 23:26:42', 1),
(21, 15, 0, '2024-11-16 15:48:19', '2024-12-16 15:48:19', 1),
(22, 16, 0, '2024-11-18 10:18:05', '2024-12-18 10:18:05', 1),
(23, 17, 0, '2024-11-19 22:26:49', '2024-12-19 22:26:49', 1),
(24, 18, 0, '2024-11-19 23:21:52', '2024-12-19 23:21:52', 1),
(25, 20, 0, '2024-11-19 23:41:05', '2024-12-19 23:41:05', 1),
(26, 21, 0, '2024-11-21 12:51:57', '2024-12-21 12:51:57', 1),
(27, 22, 0, '2024-11-21 22:36:00', '2024-12-21 22:36:00', 1),
(28, 23, 0, '2024-11-22 11:09:42', '2024-12-22 11:09:42', 1),
(29, 24, 0, '2024-11-22 18:34:18', '2024-12-22 18:34:18', 1),
(30, 25, 2, '2024-11-23 09:45:26', '2024-12-23 09:45:26', 1),
(31, 26, 2, '2024-11-24 15:06:17', '2024-12-24 15:06:17', 1);

-- --------------------------------------------------------

--
-- Table structure for table `customer_packages`
--

CREATE TABLE `customer_packages` (
  `id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` varchar(255) NOT NULL,
  `status` int(11) NOT NULL,
  `price` varchar(50) NOT NULL,
  `date_package` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer_packages`
--

INSERT INTO `customer_packages` (`id`, `title`, `description`, `status`, `price`, `date_package`) VALUES
(0, 'Gói Mặc Định', 'Gói mặc định tất cả tài khoảng, chỉ xem được các phim miễn phí trên web', 1, '0', '2024-11-20 11:39:23'),
(1, 'Gói Thường', 'Gói Thường xem được tất cả các phim được trừ các phim được gắn mác Vip', 1, '20000', '2024-11-20 11:39:07'),
(2, 'Gói Vip', 'Gói Vip xem được tât cả các phim trong web, và sẽ không bị hiện quảng cáo trong lúc lướt web phim', 1, '50000', '2024-11-25 23:56:20');

-- --------------------------------------------------------

--
-- Table structure for table `episodes`
--

CREATE TABLE `episodes` (
  `id` int(11) NOT NULL,
  `movie_id` int(11) NOT NULL,
  `linkphim` varchar(500) NOT NULL,
  `episode` varchar(11) NOT NULL,
  `updated_at` varchar(50) NOT NULL,
  `created_at` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `episodes`
--

INSERT INTO `episodes` (`id`, `movie_id`, `linkphim`, `episode`, `updated_at`, `created_at`) VALUES
(10, 16, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream11.com/share/cd3aa67a5247fc2bb69b52a516b2ffa7\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '1', '2024-11-11 00:10:31', '2024-11-11 00:10:31'),
(11, 16, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream11.com/share/58693efea87719a7cf0fa557a168be91\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '2', '2024-11-10 23:42:59', '2024-11-10 23:42:59'),
(12, 16, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/PO__3c0eqmM\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '3', '2024-11-11 00:12:15', '2024-11-11 00:12:15'),
(13, 16, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream11.com/share/10d00dfe9fbb579bc105d807556fed73\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '4', '2024-11-10 23:43:43', '2024-11-10 23:43:43'),
(14, 16, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream11.com/share/a572b78603a301e85627812e54777032\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '5', '2024-11-10 23:44:02', '2024-11-10 23:44:02'),
(15, 16, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream11.com/share/cb1a501c37de95822e795d41a34de812\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '6', '2024-11-10 23:44:58', '2024-11-10 23:44:58'),
(16, 16, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/PO__3c0eqmM\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '3', '2024-11-11 00:11:35', '2024-11-11 00:11:35'),
(22, 15, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream10.com/share/6aadca7bd86c4743e6724f9607256126\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '1', '2024-11-15 00:31:23', '2024-11-15 00:31:23'),
(23, 15, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream10.com/share/5516adb142fcb18a017c72602abbdb6d\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '2', '2024-11-15 00:32:23', '2024-11-15 00:32:23'),
(24, 15, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream10.com/share/37f65c068b7723cd7809ee2d31d7861c\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '3', '2024-11-15 00:32:37', '2024-11-15 00:32:37'),
(25, 15, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream10.com/share/c831e9b5f6c9bab6b23c26c2dab2a29c\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '4', '2024-11-15 00:32:46', '2024-11-15 00:32:46'),
(26, 15, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream10.com/share/c64a9829fa4638ff5de86330dd227e35\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '5', '2024-11-15 00:33:03', '2024-11-15 00:33:03'),
(27, 15, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream10.com/share/cceff8faa855336ad53b3325914caea2\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '6', '2024-11-15 00:42:59', '2024-11-15 00:42:59'),
(29, 15, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream10.com/share/0e79548081b4bd0df3c77c5ba2c23289\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '7', '2024-11-15 00:43:19', '2024-11-15 00:43:19'),
(30, 15, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream10.com/share/69f62956429865909921fa916d61c1f8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '8', '2024-11-15 00:43:34', '2024-11-15 00:43:34'),
(31, 22, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream16.com/share/52130c418d4f02c74f74a5bc1f8020b2\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '1', '2024-11-15 00:58:31', '2024-11-15 00:58:31'),
(32, 22, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream16.com/share/23ef5cf238a3b88085d95adf94c24a25\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '2', '2024-11-15 00:58:43', '2024-11-15 00:58:43'),
(33, 22, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream16.com/share/14b7367a28377d4d513a4d3349861d2f\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '3', '2024-11-15 00:59:15', '2024-11-15 00:59:15'),
(34, 22, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream16.com/share/988f9153ac4fd966ea302dd9ab9bae15\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '4', '2024-11-15 00:59:32', '2024-11-15 00:59:32'),
(35, 22, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream16.com/share/3c51419c5607de9699da15be1274b4a6\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '5', '2024-11-15 00:59:42', '2024-11-15 00:59:42'),
(36, 22, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream16.com/share/16002f7a455a94aa4e91cc34ebdb9f2d\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '6', '2024-11-15 01:00:17', '2024-11-15 01:00:17'),
(37, 22, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream16.com/share/a35d11c2f995c60b0341a9c777f1ae03\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '7', '2024-11-15 01:00:53', '2024-11-15 01:00:53'),
(45, 14, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream16.com/share/653349393b7da41c3c2fc60cb963e36d\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '1', '2024-11-15 01:07:11', '2024-11-15 01:07:11'),
(46, 14, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream16.com/share/1ee9bee2c7227c35ac1ca90f2e4fb172\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '2', '2024-11-15 01:07:23', '2024-11-15 01:07:23'),
(47, 14, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream15.com/share/93fd69b9d722d5eb9924a8e48cad4c32\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '3', '2024-11-15 01:07:37', '2024-11-15 01:07:37'),
(48, 14, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream16.com/share/f950866095596db1d471ffbc7694fb0a \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '4', '2024-11-15 01:07:51', '2024-11-15 01:07:51'),
(49, 14, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream16.com/share/554b410858ac9b6b9b5768601594e5df \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '5', '2024-11-15 01:08:03', '2024-11-15 01:08:03'),
(50, 14, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream15.com/share/31e2504bbc332378592fb32992f57563 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '6', '2024-11-15 01:08:16', '2024-11-15 01:08:16'),
(51, 14, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream15.com/share/d6afc47d9260056bf6ebac5a4c908540\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '7', '2024-11-15 01:10:44', '2024-11-15 01:10:44'),
(52, 14, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream15.com/share/bdf4880433deb05d33cd59e756e3ae6c \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '8', '2024-11-15 01:11:01', '2024-11-15 01:11:01'),
(53, 14, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream11.com/share/f4f0db416cc2e7a1fe919311127e9ece \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '9', '2024-11-15 01:11:19', '2024-11-15 01:11:19'),
(54, 14, '<iframe width=\"560\" height=\"315\" src=\"|https://vip.opstream16.com/share/e7c6bfb3f0f62dd4359bd8a55a09d60b\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '10', '2024-11-15 01:11:29', '2024-11-15 01:11:29'),
(55, 14, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream11.com/share/2096a1e3206c02898f4cb287fbeac1cd \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '11', '2024-11-15 01:11:45', '2024-11-15 01:11:45'),
(56, 14, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream16.com/share/2715c65820c839c31c44eb38bddf613f\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '12', '2024-11-15 01:11:55', '2024-11-15 01:11:55'),
(57, 6, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream10.com/share/c48db0d24d70bc97285fdaf9dc8221c1\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'FullHD', '2024-11-15 01:15:22', '2024-11-15 01:15:22'),
(58, 11, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream15.com/share/82aa20a74dbe3e0e85c23ba8d645d3ce\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'HD', '2024-11-15 01:22:02', '2024-11-15 01:22:02'),
(59, 10, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream15.com/share/e760fbed636849303e3d3556ee05c697\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'HD', '2024-11-15 01:24:46', '2024-11-15 01:24:46'),
(60, 13, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream16.com/share/adb0e2c465ae2a4b7698a8901fdbb177\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '1', '2024-11-15 01:27:46', '2024-11-15 01:27:46'),
(61, 13, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream16.com/share/6ba5bc4fe4c3f704112d0ba94020f4c2 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '2', '2024-11-15 01:28:02', '2024-11-15 01:28:02'),
(62, 13, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream16.com/share/84ca205fe6bc691c41c3bfe5a2820a15\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '3', '2024-11-15 01:28:18', '2024-11-15 01:28:18'),
(63, 13, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream16.com/share/642eaa3479d2eb1130f6e0564f00f751\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '4', '2024-11-15 01:28:30', '2024-11-15 01:28:30'),
(64, 13, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream16.com/share/4990974d150d0de5e6e15a1454fe6b0f\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '5', '2024-11-15 01:28:41', '2024-11-15 01:28:41'),
(65, 13, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream16.com/share/bd6fd20524553da5f0504d31e4134500\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '6', '2024-11-15 01:28:57', '2024-11-15 01:28:57'),
(66, 13, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream16.com/share/8e5e15c4e6d09c8333a17843461041a9\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '7', '2024-11-15 01:29:12', '2024-11-15 01:29:12'),
(67, 13, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream16.com/share/2b16a44bb65751bb0ebe5d8b42644bc4\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '8', '2024-11-15 01:29:25', '2024-11-15 01:29:25'),
(68, 8, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream15.com/share/3648d0f7a719a39f363f6748ecb90918\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'HD', '2024-11-15 01:32:22', '2024-11-15 01:32:22'),
(69, 4, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream14.com/share/a96683574013404fbdc72bcb5f4c80e7\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'FullHD', '2024-11-15 01:52:36', '2024-11-15 01:52:36'),
(71, 22, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream16.com/share/6b1a864b240fc77e3a901e3470b243f9\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '8', '2024-11-15 17:02:38', '2024-11-15 17:02:38'),
(72, 22, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream16.com/share/081be9fdff07f3bc808f935906ef70c0 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '9', '2024-11-15 17:02:59', '2024-11-15 17:02:59'),
(73, 22, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream16.com/share/0fd600c953cde8121262e322ef09f70e\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '10', '2024-11-15 17:03:12', '2024-11-15 17:03:12'),
(74, 22, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream16.com/share/d55eaf8506f9046a88b8730781830194 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '11', '2024-11-15 17:03:26', '2024-11-15 17:03:26'),
(75, 22, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream16.com/share/fa95123aa5f89781ed4e89a55eb2edcc \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '12', '2024-11-15 17:03:41', '2024-11-15 17:03:41'),
(76, 22, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream16.com/share/b8002139cdde66b87638f7f91d169d96 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '13', '2024-11-15 17:03:59', '2024-11-15 17:03:59'),
(77, 22, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream16.com/share/29c08a4baebd25af6a2acf659cf834e8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '14', '2024-11-15 17:04:13', '2024-11-15 17:04:13'),
(78, 22, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream16.com/share/29c08a4baebd25af6a2acf659cf834e8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '15', '2024-11-15 17:04:29', '2024-11-15 17:04:29'),
(79, 22, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream16.com/share/b68c8d589e6268e7283cc8230ae8f908\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '16', '2024-11-15 17:04:45', '2024-11-15 17:04:45'),
(80, 22, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream16.com/share/5c48ff18e0a47baaf81d8b8ea51eec92\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '17', '2024-11-15 17:04:58', '2024-11-15 17:04:58'),
(81, 22, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream16.com/share/1915523773b16865a73a38acc952ccda \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '18', '2024-11-15 17:06:35', '2024-11-15 17:06:35'),
(82, 22, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream16.com/share/48c8c3963853fff20bd9e8bee9bd4c07\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '19', '2024-11-15 17:07:01', '2024-11-15 17:07:01'),
(83, 22, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream16.com/share/fa733611ef13bd333ebfbab7eed14b63\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '20', '2024-11-15 17:07:29', '2024-11-15 17:07:29'),
(84, 22, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream16.com/share/c6663e689b7d1495526d8c7403ccc67f\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '21', '2024-11-15 17:07:48', '2024-11-15 17:07:48'),
(85, 22, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream16.com/share/62d90d223cf3e2239113a4963b191d71\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '22', '2024-11-15 17:09:38', '2024-11-15 17:09:38'),
(86, 22, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream16.com/share/d728587fff2d87201eae0a158507d814\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '23', '2024-11-15 17:09:55', '2024-11-15 17:09:55'),
(87, 22, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream16.com/share/bf4d73f316737b26f1e860da0ea63ec8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '24', '2024-11-15 17:10:14', '2024-11-15 17:10:14'),
(88, 22, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream16.com/share/ab22e28b58c1e3de6bcef48d3f5d8b4a\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '25', '2024-11-15 17:10:31', '2024-11-15 17:10:31'),
(89, 9, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream16.com/share/09604c68bfa72e9930b00c967e64747e \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'HD', '2024-11-20 11:12:51', '2024-11-20 11:12:51'),
(90, 31, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream12.com/share/757b505cfd34c64c85ca5b5690ee5293\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'FullHD', '2024-11-21 12:24:48', '2024-11-21 12:24:48'),
(91, 33, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream14.com/share/fd824b809b7624dbc902a43d589c339c\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'HD', '2024-11-21 12:52:53', '2024-11-21 12:52:53'),
(92, 32, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream10.com/share/8725fb777f25776ffa9076e44fcfd776 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'HD', '2024-11-21 13:06:01', '2024-11-21 13:06:01'),
(93, 34, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream11.com/share/dd77279f7d325eec933f05b1672f6a1f\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'HD', '2024-11-21 13:28:32', '2024-11-21 13:28:32'),
(94, 16, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream11.com/share/328bfab5ab2a83185618ea2693392449\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '7', '2024-11-21 13:32:10', '2024-11-21 13:32:10'),
(95, 35, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream14.com/share/a14ac55a4f27472c5d894ec1c3c743d2\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'HD', '2024-11-22 15:19:51', '2024-11-22 15:19:51'),
(96, 36, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream15.com/share/34ed066df378efacc9b924ec161e7639 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'HD', '2024-11-22 15:23:34', '2024-11-22 15:23:34'),
(97, 38, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream12.com/share/18a010d2a9813e91907ce88cd9143fdf\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'HD', '2024-11-22 15:31:38', '2024-11-22 15:31:38'),
(98, 39, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream15.com/share/e75d0b169ffeb90d4b805790ce68a239\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'HD', '2024-11-22 15:38:42', '2024-11-22 15:38:42'),
(99, 37, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream15.com/share/577bcc914f9e55d5e4e4f82f9f00e7d4\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'HD', '2024-11-22 16:02:12', '2024-11-22 16:02:12'),
(100, 40, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream11.com/share/c5e0299714bda49d29f444c4ac527453\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'HD', '2024-11-22 16:10:26', '2024-11-22 16:10:26'),
(101, 41, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream17.com/share/bc7f621451b4f5df308a8e098112185d \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '1', '2024-11-22 16:20:21', '2024-11-22 16:20:21'),
(102, 41, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream17.com/share/f83630579d055dc5843ae693e7cdafe0\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '2', '2024-11-22 16:20:35', '2024-11-22 16:20:35'),
(103, 41, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream17.com/share/fd4f21f2556dad0ea8b7a5c04eabebda\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '3', '2024-11-22 16:20:46', '2024-11-22 16:20:46'),
(104, 41, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream17.com/share/f3b7e5d3eb074cde5b76e26bc0fb5776 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '4', '2024-11-22 16:20:57', '2024-11-22 16:20:57'),
(105, 41, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream17.com/share/0a5c79b1eaf15445da252ada718857e9\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '5', '2024-11-22 16:21:06', '2024-11-22 16:21:06'),
(106, 41, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream17.com/share/366f0bc7bd1d4bf414073cabbadfdfcd \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '6', '2024-11-22 16:21:22', '2024-11-22 16:21:22'),
(107, 41, '<iframe width=\"560\" height=\"315\" src=\" nhét code dô đây \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '7', '2024-11-22 16:22:08', '2024-11-22 16:22:08'),
(108, 41, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream17.com/share/0d441de75945e5acbc865406fc9a2559\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '8', '2024-11-22 16:23:25', '2024-11-22 16:23:25'),
(109, 41, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream16.com/share/225178b1567029966f5f52fed7fc1179 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '9', '2024-11-22 16:23:38', '2024-11-22 16:23:38'),
(110, 41, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream16.com/share/0dd989c64c054921672af61a0c7a5e95\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '10', '2024-11-22 16:23:50', '2024-11-22 16:23:50'),
(111, 41, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream16.com/share/7602980244b8793fb90d3bfb3bef1639 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '11', '2024-11-22 16:24:01', '2024-11-22 16:24:01'),
(112, 41, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream16.com/share/effd6e9cd3f0b5bce88107b4cbcd4a8b \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '12', '2024-11-22 16:24:11', '2024-11-22 16:24:11'),
(113, 41, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream17.com/share/211b39255232ab59ce78f2e28cd0292b \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '13', '2024-11-22 16:24:24', '2024-11-22 16:24:24'),
(114, 41, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream17.com/share/bd4d08cd70f4be1982372107b3b448ef \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '14', '2024-11-22 16:24:39', '2024-11-22 16:24:39'),
(115, 41, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream11.com/share/f7cd65e256d601b428c917fb5f8dc133 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '15', '2024-11-22 16:24:56', '2024-11-22 16:24:56'),
(116, 41, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream17.com/share/0e1bacf07b14673fcdb553da51b999a5\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '16', '2024-11-22 16:25:11', '2024-11-22 16:25:11'),
(117, 42, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream17.com/share/9f810ebd27f4dbcf1ccc9302e5125f08\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '1', '2024-11-22 16:35:47', '2024-11-22 16:35:47'),
(118, 42, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream17.com/share/4d0b954f0bef437c29dfa73fafdf3fa5 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '2', '2024-11-22 16:35:57', '2024-11-22 16:35:57'),
(119, 43, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream13.com/share/c793b3be8f18731f2a4c627fb3c6c63d\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'HD', '2024-11-22 17:35:02', '2024-11-22 17:35:02'),
(121, 44, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240517/kHTjz9g4/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'FullHD', '2024-11-22 22:10:10', '2024-11-22 22:10:10'),
(122, 45, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s2.phim1280.tv/20240106/P3m9KfOM/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'HD', '2024-11-22 23:00:56', '2024-11-22 23:00:56'),
(123, 46, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s2.phim1280.tv/20230923/z3jgK5cd/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'HD', '2024-11-22 23:01:33', '2024-11-22 23:01:33'),
(124, 47, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/CGzx6JsM/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '1', '2024-11-22 23:31:35', '2024-11-22 23:31:35'),
(125, 47, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream11.com/share/2dbf21633f03afcf882eaf10e4b5caca \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '2', '2024-11-22 23:19:08', '2024-11-22 23:19:08'),
(126, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240827/a3HH24kA/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '1', '2024-11-22 23:30:17', '2024-11-22 23:30:17'),
(127, 49, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240815/AOuGk06c/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '1', '2024-11-22 23:37:30', '2024-11-22 23:37:30'),
(128, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240130/DIInIm5z/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '1', '2024-11-22 23:42:34', '2024-11-22 23:42:34'),
(129, 51, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240425/zc68KvFb/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '1', '2024-11-22 23:47:55', '2024-11-22 23:47:55'),
(130, 52, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240524/znnHM21Z/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '1', '2024-11-22 23:56:52', '2024-11-22 23:56:52'),
(131, 16, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s5.phim1280.tv/20241122/Vszo9cVS/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '8', '2024-11-22 23:58:29', '2024-11-22 23:58:29'),
(132, 56, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream12.com/share/0d1f9ed41c577b9ad97ebe248806ca70\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '1', '2024-11-27 00:22:07', '2024-11-27 00:22:07'),
(133, 55, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240524/27aDrJUt/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '1', '2024-11-23 00:29:02', '2024-11-23 00:29:02'),
(134, 54, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240121/w1OLCYtQ/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '1', '2024-11-23 00:29:31', '2024-11-23 00:29:31'),
(135, 53, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream15.com/share/b81280cd90bc1a6cfbb1183a61abc1d8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '1', '2024-11-23 00:30:18', '2024-11-23 00:30:18'),
(136, 55, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240524/ad9ALXsj/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '2', '2024-11-23 11:08:38', '2024-11-23 11:08:38'),
(137, 55, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240524/NxbQ2SDl/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '3', '2024-11-23 11:08:52', '2024-11-23 11:08:52'),
(138, 55, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240524/WsM88eCA/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '4', '2024-11-23 11:09:06', '2024-11-23 11:09:06'),
(139, 55, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240524/QncFMu4I/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '5', '2024-11-23 11:09:49', '2024-11-23 11:09:49'),
(140, 55, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240524/A3J2benR/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '6', '2024-11-23 11:10:05', '2024-11-23 11:10:05'),
(141, 55, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240524/ZqkDdfQV/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '7', '2024-11-23 11:23:40', '2024-11-23 11:23:40'),
(142, 55, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240529/gxLp35g1/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '8', '2024-11-23 11:23:55', '2024-11-23 11:23:55'),
(143, 55, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240602/5CNo0ovy/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '9', '2024-11-23 11:24:08', '2024-11-23 11:24:08'),
(144, 55, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240608/4WLdaaCy/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '10', '2024-11-23 11:24:22', '2024-11-23 11:24:22'),
(145, 55, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240615/BOpETFUF/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '11', '2024-11-23 11:24:34', '2024-11-23 11:24:34'),
(146, 55, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240622/Luyi4AQy/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '12', '2024-11-23 11:24:59', '2024-11-23 11:24:59'),
(147, 55, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240630/lGtkj4qh/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '13', '2024-11-23 11:25:40', '2024-11-23 11:25:40'),
(148, 55, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240709/iYHeAAF6/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '14', '2024-11-23 11:25:50', '2024-11-23 11:25:50'),
(149, 54, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240121/meBqWDUN/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '2', '2024-11-23 11:27:51', '2024-11-23 11:27:51'),
(150, 54, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240121/nD85a0Ef/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '3', '2024-11-23 11:28:03', '2024-11-23 11:28:03'),
(151, 54, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240121/puhLtRS8/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '4', '2024-11-23 11:28:28', '2024-11-23 11:28:28'),
(152, 54, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240121/2dIOQ8DM/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '5', '2024-11-23 11:28:42', '2024-11-23 11:28:42'),
(153, 54, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240121/5KYDGuSE/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '6', '2024-11-23 11:28:54', '2024-11-23 11:28:54'),
(154, 54, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240121/5KYDGuSE/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '6', '2024-11-23 11:30:06', '2024-11-23 11:30:06'),
(155, 54, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240121/2Fnedc7b/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '7', '2024-11-23 11:30:26', '2024-11-23 11:30:26'),
(156, 54, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240121/Sp46sM1c/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '8', '2024-11-23 11:30:42', '2024-11-23 11:30:42'),
(157, 54, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240121/OQkeTDmk/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '9', '2024-11-23 11:30:55', '2024-11-23 11:30:55'),
(158, 54, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240121/KpsVWxIj/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '10', '2024-11-23 11:31:12', '2024-11-23 11:31:12'),
(159, 54, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240121/UqdfENGW/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '11', '2024-11-23 11:32:04', '2024-11-23 11:32:04'),
(160, 54, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240121/eYQJwJhs/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '12', '2024-11-23 11:32:20', '2024-11-23 11:32:20'),
(161, 54, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240121/Gbu7nrsa/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '13', '2024-11-23 11:32:39', '2024-11-23 11:32:39'),
(162, 54, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240121/u4rKFM2g/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '14', '2024-11-23 11:32:51', '2024-11-23 11:32:51'),
(163, 54, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240121/3BrJFGLA/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '15', '2024-11-23 11:33:06', '2024-11-23 11:33:06'),
(164, 54, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240121/spSNJqe6/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '16', '2024-11-23 11:33:18', '2024-11-23 11:33:18'),
(165, 54, '<iframe width=\"560\" height=\"315\" src=\" nhét code dô đây \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '17', '2024-11-23 11:33:29', '2024-11-23 11:33:29'),
(166, 54, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240121/ZD5BESd2/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '18', '2024-11-23 11:33:45', '2024-11-23 11:33:45'),
(167, 54, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240121/goMiN1rP/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '19', '2024-11-23 11:33:57', '2024-11-23 11:33:57');
INSERT INTO `episodes` (`id`, `movie_id`, `linkphim`, `episode`, `updated_at`, `created_at`) VALUES
(168, 54, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240121/7aPzR12Q/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '20', '2024-11-23 11:34:13', '2024-11-23 11:34:13'),
(169, 54, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240121/GJHtdIVl/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '21', '2024-11-23 11:34:39', '2024-11-23 11:34:39'),
(170, 54, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240121/A37HF1XZ/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '22', '2024-11-23 11:34:57', '2024-11-23 11:34:57'),
(171, 54, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240121/87LJ18AG/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '23', '2024-11-23 11:35:10', '2024-11-23 11:35:10'),
(172, 54, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240121/C85Snb9e/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '24', '2024-11-23 11:35:24', '2024-11-23 11:35:24'),
(173, 54, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240121/pTLMtzSZ/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '25', '2024-11-23 11:35:35', '2024-11-23 11:35:35'),
(174, 54, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240121/X4KVKyxm/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '26', '2024-11-23 11:35:50', '2024-11-23 11:35:50'),
(175, 53, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream15.com/share/c01fde2578043635c831a96524f9b679 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '2', '2024-11-23 12:39:01', '2024-11-23 12:39:01'),
(176, 53, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream15.com/share/10546c16ec9ebc986df26bfb41045e87 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '3', '2024-11-23 12:39:41', '2024-11-23 12:39:41'),
(177, 53, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream15.com/share/3f4ab9445df9b78ef3d6ee752e33a07d\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '4', '2024-11-23 12:40:26', '2024-11-23 12:40:26'),
(178, 53, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream15.com/share/b0545e6b6d8155dbab4bed76d44bf754\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '5', '2024-11-23 13:19:36', '2024-11-23 13:19:36'),
(179, 53, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream15.com/share/7a6785df340f162db61726eb3c1ae467\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '6', '2024-11-23 13:19:52', '2024-11-23 13:19:52'),
(180, 53, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream15.com/share/c17e8738e3ff4451eff7d670d9ab9c63 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '7', '2024-11-23 13:20:05', '2024-11-23 13:20:05'),
(181, 53, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream15.com/share/721cabf17ecdcf8cf90ac51b1676bc54 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '8', '2024-11-23 13:20:17', '2024-11-23 13:20:17'),
(182, 53, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream15.com/share/e2d95a06ee4545b3dcc9c66d92a1efb7\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '9', '2024-11-23 13:20:31', '2024-11-23 13:20:31'),
(183, 53, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream15.com/share/dd8a3f5d0f62b085adecae10a3cde2e8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '10', '2024-11-23 13:20:45', '2024-11-23 13:20:45'),
(184, 53, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream15.com/share/f14b58e9a94401142accfdb75947a361\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '11', '2024-11-23 13:20:59', '2024-11-23 13:20:59'),
(185, 53, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream15.com/share/87be96790ea277c50f980ce4df0b4412\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '12', '2024-11-23 13:21:09', '2024-11-23 13:21:09'),
(186, 53, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream15.com/share/e62f08e80dc2abefd52476b25ca29cee\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '13', '2024-11-23 13:21:20', '2024-11-23 13:21:20'),
(187, 53, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream15.com/share/13ac6fa08d39e7879e9962ffdabe7502 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '14', '2024-11-23 13:21:30', '2024-11-23 13:21:30'),
(188, 53, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream15.com/share/19873725ed76e249281f495eb7d547ac \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '15', '2024-11-23 13:21:44', '2024-11-23 13:21:44'),
(189, 53, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream15.com/share/b84931d049a63cf56e0a47379c26c5cf \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '16', '2024-11-23 13:21:58', '2024-11-23 13:21:58'),
(190, 53, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream15.com/share/9d253ace7cf557b2f1f99d319649e74f \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '17', '2024-11-23 13:22:11', '2024-11-23 13:22:11'),
(191, 53, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream15.com/share/c1a0d1b040dbb9591d60fd82807b5878 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '18', '2024-11-23 13:22:24', '2024-11-23 13:22:24'),
(192, 53, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream15.com/share/d78456fce3bebc84d9320fa2f9cf9e2a \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '19', '2024-11-23 13:22:38', '2024-11-23 13:22:38'),
(193, 53, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream15.com/share/4ffac7efd410b9e916a6a401e4e0c73e\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '20', '2024-11-23 13:22:49', '2024-11-23 13:22:49'),
(194, 53, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream15.com/share/e2eb6eaf5e7fa94597ab62963aac1884\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '21', '2024-11-23 13:23:04', '2024-11-23 13:23:04'),
(195, 53, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream15.com/share/e08f95ac7139a0cce6cb31f578bbf025 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '22', '2024-11-23 13:23:35', '2024-11-23 13:23:35'),
(196, 53, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream15.com/share/b5c71703820ebd7c1e1b7118af88edcb \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '23', '2024-11-23 13:23:45', '2024-11-23 13:23:45'),
(197, 53, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream15.com/share/574ad4a6ef314800954b82fb9e94a3e0\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '24', '2024-11-23 13:23:55', '2024-11-23 13:23:55'),
(198, 56, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream12.com/share/6a62253c673325a7be239b84a9f879d2 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '2', '2024-11-23 13:25:09', '2024-11-23 13:25:09'),
(199, 56, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream12.com/share/616996895f8fbde61cf176ee9e7aecfd \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '3', '2024-11-23 13:26:02', '2024-11-23 13:26:02'),
(200, 56, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream12.com/share/840e533271f836f24bfa8d33ddb87211 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '4', '2024-11-23 13:27:20', '2024-11-23 13:27:20'),
(201, 56, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream12.com/share/2cd2e570d324ece8ff21b15d1fbe3db3 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '5', '2024-11-23 13:27:37', '2024-11-23 13:27:37'),
(202, 56, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream12.com/share/5c9d54bf8c2ade6c7ad0bafd578e5f09 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '6', '2024-11-23 13:28:03', '2024-11-23 13:28:03'),
(203, 56, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream12.com/share/57696f4c6d8a92b1eb18308677a59ca2\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '7', '2024-11-23 13:28:22', '2024-11-23 13:28:22'),
(210, 56, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream12.com/share/60aaa4b2fc3fcf6a41c454149ab76592 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '8', '2024-11-23 13:33:12', '2024-11-23 13:33:12'),
(211, 56, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream12.com/share/b497033de877534e7f783d78c2b78fb6 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '9', '2024-11-23 13:34:22', '2024-11-23 13:34:22'),
(212, 56, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream12.com/share/1789250aaf0335d750de2acf2faa707d \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '10', '2024-11-23 13:35:07', '2024-11-23 13:35:07'),
(213, 56, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream12.com/share/3e33f40836bd425bbdf92b71cc707cee \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '11', '2024-11-23 13:35:18', '2024-11-23 13:35:18'),
(214, 56, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream12.com/share/ac29e4f3b0ca96436d431a0ae7746ce7 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '12', '2024-11-23 13:35:30', '2024-11-23 13:35:30'),
(215, 56, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream12.com/share/ef58947dc33e8fc85af0f246352112f7 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '13', '2024-11-23 13:35:56', '2024-11-23 13:35:56'),
(216, 56, '<iframe width=\"560\" height=\"315\" src=\" nhét code dô đây \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '14', '2024-11-23 13:36:12', '2024-11-23 13:36:12'),
(217, 56, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream12.com/share/8e9122fa7ac8483b423d3c591d9972a1 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '15', '2024-11-23 13:36:34', '2024-11-23 13:36:34'),
(218, 56, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream12.com/share/5460f9517da5575f9b99baca6b56628e \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '16', '2024-11-23 13:36:48', '2024-11-23 13:36:48'),
(219, 56, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream12.com/share/01991b6bec4ceacaf9fd8748b7fa0698\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '17', '2024-11-23 13:37:02', '2024-11-23 13:37:02'),
(220, 56, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream12.com/share/4ab35559cc92240547c18e228f234484 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '18', '2024-11-23 13:37:17', '2024-11-23 13:37:17'),
(221, 56, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream12.com/share/87d2df31d91c857ffb1a3d5caf45f766 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '19', '2024-11-23 13:37:29', '2024-11-23 13:37:29'),
(222, 56, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream12.com/share/06dea2c13dd7f20a509f3d4d411c2591 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '20', '2024-11-23 13:37:55', '2024-11-23 13:37:55'),
(223, 56, '<iframe width=\"560\" height=\"315\" src=\" https://vip.opstream12.com/share/e49d6912cc703f6e84c19a3a58492b9f\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '21', '2024-11-23 13:38:06', '2024-11-23 13:38:06'),
(224, 56, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream12.com/share/21476eebfe7a3e15bee9713c94b8a6c4\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '22', '2024-11-23 13:38:25', '2024-11-23 13:38:25'),
(225, 56, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream12.com/share/0e9f1b15c7f9b9f6a72a4e9a51b35862\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '23', '2024-11-23 13:38:37', '2024-11-23 13:38:37'),
(226, 56, '<iframe width=\"560\" height=\"315\" src=\"https://vip.opstream12.com/share/66b8d6392a59b5ce703c28340d8b3565 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '24', '2024-11-23 13:38:48', '2024-11-23 13:38:48'),
(227, 52, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240524/28cSXhwh/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '2', '2024-11-23 14:05:25', '2024-11-23 14:05:25'),
(228, 52, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240524/vsNcntIv/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '3', '2024-11-23 14:05:36', '2024-11-23 14:05:36'),
(229, 52, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240524/06R3a7k6/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '4', '2024-11-23 14:05:47', '2024-11-23 14:05:47'),
(230, 52, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240524/8aysPBgw/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '5', '2024-11-23 14:06:02', '2024-11-23 14:06:02'),
(231, 52, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240524/rHGLri9m/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '6', '2024-11-23 14:06:15', '2024-11-23 14:06:15'),
(232, 52, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240524/ess9YZ7x/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '7', '2024-11-23 14:06:29', '2024-11-23 14:06:29'),
(233, 52, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240524/riJUEMrO/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '8', '2024-11-23 14:06:41', '2024-11-23 14:06:41'),
(234, 52, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240524/bICUsC3R/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '9', '2024-11-23 14:06:53', '2024-11-23 14:06:53'),
(235, 52, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240524/Qd9MtuLh/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '10', '2024-11-23 14:07:02', '2024-11-23 14:07:02'),
(236, 52, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240524/ewajnZyM/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '11', '2024-11-23 14:07:17', '2024-11-23 14:07:17'),
(237, 52, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240524/tVmqXWus/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '12', '2024-11-23 14:07:35', '2024-11-23 14:07:35'),
(238, 51, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240425/h1h2MjET/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '2', '2024-11-23 14:08:46', '2024-11-23 14:08:46'),
(239, 55, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240425/w8DyQAGW/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '3', '2024-11-23 14:09:00', '2024-11-23 14:09:00'),
(246, 47, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/i1iwZIUJ/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '3', '2024-11-23 14:26:14', '2024-11-23 14:26:14'),
(247, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/3QmykUmV/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '4', '2024-11-23 14:38:36', '2024-11-23 14:38:36'),
(248, 51, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240425/w8DyQAGW/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '3', '2024-11-23 14:35:34', '2024-11-23 14:35:34'),
(249, 51, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240425/aklWUl9g/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '4', '2024-11-23 14:35:48', '2024-11-23 14:35:48'),
(250, 51, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240425/fPtlHGfO/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '5', '2024-11-23 14:36:03', '2024-11-23 14:36:03'),
(251, 51, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240425/Rh8aMXaA/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '6', '2024-11-23 14:40:06', '2024-11-23 14:40:06'),
(252, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/D4NNKKj7/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '5', '2024-11-23 14:40:11', '2024-11-23 14:40:11'),
(253, 51, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240425/ECgZRvnA/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '7', '2024-11-23 14:40:24', '2024-11-23 14:40:24'),
(254, 51, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240425/dNfGYPFk/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '8', '2024-11-23 14:40:35', '2024-11-23 14:40:35'),
(255, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/hRkljk48/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '6', '2024-11-23 14:40:44', '2024-11-23 14:40:44'),
(256, 51, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240425/XMn3C6wR/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '9', '2024-11-23 14:40:47', '2024-11-23 14:40:47'),
(257, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/3hVX9eQ8/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '7', '2024-11-23 14:41:07', '2024-11-23 14:41:07'),
(258, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/IsnwHdtt/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '8', '2024-11-23 14:43:14', '2024-11-23 14:43:14'),
(259, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/WflBb5Aw/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '9', '2024-11-23 14:43:30', '2024-11-23 14:43:30'),
(260, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/cY3UXK56/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '10', '2024-11-23 14:43:45', '2024-11-23 14:43:45'),
(261, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/lN3rCNCD/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '11', '2024-11-23 14:44:01', '2024-11-23 14:44:01'),
(262, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/IQFLzN6U/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '12', '2024-11-23 14:44:26', '2024-11-23 14:44:26'),
(263, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/tENv9fZU/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '13', '2024-11-23 14:44:45', '2024-11-23 14:44:45'),
(264, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/doJHlYCo/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '14', '2024-11-23 14:45:23', '2024-11-23 14:45:23'),
(265, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/DyZ1jng8/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '15', '2024-11-23 14:45:42', '2024-11-23 14:45:42'),
(266, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/IByuDV0L/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '16', '2024-11-23 14:46:02', '2024-11-23 14:46:02'),
(267, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/cmXmSe8h/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '17', '2024-11-23 14:46:23', '2024-11-23 14:46:23'),
(268, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/NKbmwLDg/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '18', '2024-11-23 14:46:39', '2024-11-23 14:46:39'),
(269, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/nhNOLHAf/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '19', '2024-11-23 14:46:59', '2024-11-23 14:46:59'),
(270, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/ml2kME8B/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '20', '2024-11-23 14:47:18', '2024-11-23 14:47:18'),
(271, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/q5S8Tax1/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '21', '2024-11-23 14:47:33', '2024-11-23 14:47:33'),
(272, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/Lp1u5ZUt/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '22', '2024-11-23 14:47:59', '2024-11-23 14:47:59'),
(273, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/qZyljTIw/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '23', '2024-11-23 14:48:21', '2024-11-23 14:48:21'),
(274, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/ONIj9w08/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '24', '2024-11-23 14:48:36', '2024-11-23 14:48:36'),
(275, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/7kECS4Ro/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '25', '2024-11-23 14:49:01', '2024-11-23 14:49:01'),
(276, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/WwdKw1UE/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '26', '2024-11-23 14:49:38', '2024-11-23 14:49:38'),
(277, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/ImbrfzGd/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '27', '2024-11-23 14:49:54', '2024-11-23 14:49:54'),
(278, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/TTyj7axg/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '28', '2024-11-23 14:50:12', '2024-11-23 14:50:12'),
(279, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/GoIonlAo/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '29', '2024-11-23 14:50:33', '2024-11-23 14:50:33'),
(280, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/7UNhJZuz/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '30', '2024-11-23 14:50:49', '2024-11-23 14:50:49'),
(281, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/IPuyUNCp/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '31', '2024-11-23 14:51:01', '2024-11-23 14:51:01'),
(282, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/AlW1zl4t/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '32', '2024-11-23 14:51:30', '2024-11-23 14:51:30'),
(283, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/uhHALSg7/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '33', '2024-11-23 14:51:50', '2024-11-23 14:51:50'),
(284, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/gMHX5aAL/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '34', '2024-11-23 14:52:30', '2024-11-23 14:52:30'),
(285, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/CO57YdgN/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '35', '2024-11-23 14:52:51', '2024-11-23 14:52:51'),
(286, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/nyMvK5z5/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '36', '2024-11-23 14:53:12', '2024-11-23 14:53:12'),
(287, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/kIxvUCop/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '37', '2024-11-23 14:53:32', '2024-11-23 14:53:32'),
(288, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/Wfv5LQnx/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '38', '2024-11-23 14:54:53', '2024-11-23 14:54:53'),
(289, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/EiTEzveN/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '39', '2024-11-23 14:55:11', '2024-11-23 14:55:11'),
(290, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/ggwRxImW/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '40', '2024-11-23 14:55:44', '2024-11-23 14:55:44'),
(291, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/sp9ipKBe/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '41', '2024-11-23 14:56:06', '2024-11-23 14:56:06'),
(292, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/iKeReB6S/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '42', '2024-11-23 14:56:29', '2024-11-23 14:56:29'),
(293, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/hQkf2v59/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '43', '2024-11-23 14:57:00', '2024-11-23 14:57:00'),
(294, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/pZKYCCIq/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '44', '2024-11-23 14:57:17', '2024-11-23 14:57:17'),
(295, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/CQcvhvcQ/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '45', '2024-11-23 14:57:37', '2024-11-23 14:57:37'),
(296, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/hY3oxbew/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '46', '2024-11-23 14:57:51', '2024-11-23 14:57:51'),
(297, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/F2opJqE0/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '47', '2024-11-23 14:58:07', '2024-11-23 14:58:07'),
(298, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/hv4CdBJ2/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '48', '2024-11-23 14:58:25', '2024-11-23 14:58:25'),
(299, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/C5L0oyWA/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '49', '2024-11-23 14:58:45', '2024-11-23 14:58:45'),
(300, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/x0lRs4D1/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '50', '2024-11-23 14:59:01', '2024-11-23 14:59:01'),
(301, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/VeL9JVYz/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '51', '2024-11-23 14:59:19', '2024-11-23 14:59:19'),
(302, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/1bcoSo1t/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '52', '2024-11-23 14:59:32', '2024-11-23 14:59:32'),
(303, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/XbrAFNrB/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '53', '2024-11-23 14:59:59', '2024-11-23 14:59:59'),
(304, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/KcSOaYJp/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '54', '2024-11-23 15:00:26', '2024-11-23 15:00:26'),
(305, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/LwEhVWik/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '55', '2024-11-23 15:01:26', '2024-11-23 15:01:26'),
(306, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/N6Jl40oi/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '56', '2024-11-23 15:01:43', '2024-11-23 15:01:43'),
(307, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/fBLippWh/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '57', '2024-11-23 15:02:00', '2024-11-23 15:02:00'),
(308, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/cdWTVFiy/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '58', '2024-11-23 15:02:17', '2024-11-23 15:02:17'),
(309, 47, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240611/aEiPFcGj/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '59', '2024-11-23 15:02:33', '2024-11-23 15:02:33'),
(310, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240827/xmQWHFcf/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '2', '2024-11-23 15:16:33', '2024-11-23 15:16:33'),
(311, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/XUGE8HHW/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '3', '2024-11-23 15:18:03', '2024-11-23 15:18:03'),
(312, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/INERiZTf/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '4', '2024-11-23 15:18:17', '2024-11-23 15:18:17'),
(313, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240827/1rlyQF9o/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '5', '2024-11-23 15:18:59', '2024-11-23 15:18:59'),
(314, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240827/johE2fMx/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '6', '2024-11-23 15:19:13', '2024-11-23 15:19:13'),
(315, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/8sJ9YNgn/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '7', '2024-11-23 15:19:30', '2024-11-23 15:19:30'),
(316, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/p5poxdpZ/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '8', '2024-11-23 15:19:47', '2024-11-23 15:19:47'),
(317, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/UsyGFg5y/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '9', '2024-11-23 15:20:02', '2024-11-23 15:20:02'),
(318, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/pucxqZkH/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '10', '2024-11-23 15:20:16', '2024-11-23 15:20:16');
INSERT INTO `episodes` (`id`, `movie_id`, `linkphim`, `episode`, `updated_at`, `created_at`) VALUES
(319, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/zyfd8ypR/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '11', '2024-11-23 15:20:30', '2024-11-23 15:20:30'),
(320, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/232wW8qx/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '12', '2024-11-23 15:20:46', '2024-11-23 15:20:46'),
(321, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/B3ebtk62/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '13', '2024-11-23 15:21:00', '2024-11-23 15:21:00'),
(322, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/iecF7uZp/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '14', '2024-11-23 15:21:17', '2024-11-23 15:21:17'),
(323, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/1YT9RniC/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '15', '2024-11-23 15:21:30', '2024-11-23 15:21:30'),
(324, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240130/rOQ9UTL4/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '2', '2024-11-23 15:21:39', '2024-11-23 15:21:39'),
(325, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/R0gFqWJi/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '16', '2024-11-23 15:21:43', '2024-11-23 15:21:43'),
(326, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/jy5UrNiy/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '17', '2024-11-23 15:22:02', '2024-11-23 15:22:02'),
(327, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/vLbw1d5m/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '18', '2024-11-23 15:22:15', '2024-11-23 15:22:15'),
(328, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/TW8kJ2dy/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '19', '2024-11-23 15:22:31', '2024-11-23 15:22:31'),
(329, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/DRWNEYBG/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '20', '2024-11-23 15:22:45', '2024-11-23 15:22:45'),
(330, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240130/iXP1ZbZ0/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '3', '2024-11-23 15:22:49', '2024-11-23 15:22:49'),
(331, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/XYaaHvas/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '21', '2024-11-23 15:22:59', '2024-11-23 15:22:59'),
(332, 48, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/zyCsCkHV/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '22', '2024-11-23 15:23:19', '2024-11-23 15:23:19'),
(333, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240130/38Oh71WW/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '4', '2024-11-23 15:23:32', '2024-11-23 15:23:32'),
(334, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/9SmRGD8r/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '23', '2024-11-23 15:23:37', '2024-11-23 15:23:37'),
(335, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/pE1LsEu7/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '24', '2024-11-23 15:24:07', '2024-11-23 15:24:07'),
(336, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/5R4CuNRo/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '25', '2024-11-23 15:24:22', '2024-11-23 15:24:22'),
(338, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/zohYp1kM/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '26', '2024-11-23 15:24:36', '2024-11-23 15:24:36'),
(339, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/rqezB03Y/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '27', '2024-11-23 15:24:50', '2024-11-23 15:24:50'),
(340, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/5MnX0Hbu/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '28', '2024-11-23 15:25:05', '2024-11-23 15:25:05'),
(341, 48, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/c7mv7pJM/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '29', '2024-11-23 15:25:19', '2024-11-23 15:25:19'),
(342, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/phBnuVKk/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '30', '2024-11-23 15:25:31', '2024-11-23 15:25:31'),
(343, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/Y9FDQiqe/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '31', '2024-11-23 15:25:44', '2024-11-23 15:25:44'),
(344, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240130/LIk5L9ml/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '5', '2024-11-23 15:25:56', '2024-11-23 15:25:56'),
(345, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/3BwanwsN/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '32', '2024-11-23 15:25:57', '2024-11-23 15:25:57'),
(346, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/UU8fHYzp/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '33', '2024-11-23 15:26:13', '2024-11-23 15:26:13'),
(347, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240130/uStSWR15/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '6', '2024-11-23 15:26:29', '2024-11-23 15:26:29'),
(348, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/j8PpexKK/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '34', '2024-11-23 15:26:32', '2024-11-23 15:26:32'),
(349, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240718/cFJgqPIB/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '7', '2024-11-23 15:26:49', '2024-11-23 15:26:49'),
(350, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/C1MtdAgX/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '35', '2024-11-23 15:26:52', '2024-11-23 15:26:52'),
(351, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/NP5nhFKn/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '36', '2024-11-23 15:27:06', '2024-11-23 15:27:06'),
(352, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240130/xzw2ZmKr/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '8', '2024-11-23 15:27:18', '2024-11-23 15:27:18'),
(353, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/a5q3J84o/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '37', '2024-11-23 15:27:20', '2024-11-23 15:27:20'),
(354, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/N6vGLtwH/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '38', '2024-11-23 15:27:36', '2024-11-23 15:27:36'),
(355, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/xAXP5QjA/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '39', '2024-11-23 15:27:52', '2024-11-23 15:27:52'),
(356, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240130/2fou1Jtc/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '9', '2024-11-23 15:28:05', '2024-11-23 15:28:05'),
(357, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/EFqqrhpl/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '40', '2024-11-23 15:28:19', '2024-11-23 15:28:19'),
(358, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240130/SfsqPr2I/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '10', '2024-11-23 15:28:39', '2024-11-23 15:28:39'),
(359, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240130/QHfLRIGZ/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '11', '2024-11-23 15:29:00', '2024-11-23 15:29:00'),
(360, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/j4OyYll0/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '41', '2024-11-23 15:29:07', '2024-11-23 15:29:07'),
(361, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240130/1TUmNfuC/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '12', '2024-11-23 15:29:18', '2024-11-23 15:29:18'),
(362, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/hSVHYyv3/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '42', '2024-11-23 15:29:22', '2024-11-23 15:29:22'),
(363, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240130/TmLrcqnG/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '13', '2024-11-23 15:29:34', '2024-11-23 15:29:34'),
(364, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240130/bRCQCZSv/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '14', '2024-11-23 15:29:55', '2024-11-23 15:29:55'),
(365, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/k5WazWFl/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '43', '2024-11-23 15:29:57', '2024-11-23 15:29:57'),
(366, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/Z4SMeLZ8/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '44', '2024-11-23 15:30:14', '2024-11-23 15:30:14'),
(367, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240130/ic2bNj9e/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '15', '2024-11-23 15:30:28', '2024-11-23 15:30:28'),
(368, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/V1mQKfUH/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '45', '2024-11-23 15:30:29', '2024-11-23 15:30:29'),
(369, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/y6miCpsz/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '46', '2024-11-23 15:30:43', '2024-11-23 15:30:43'),
(370, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240130/462OS47q/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '16', '2024-11-23 15:30:49', '2024-11-23 15:30:49'),
(371, 48, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/s4dIER4t/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '47', '2024-11-23 15:30:58', '2024-11-23 15:30:58'),
(372, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240130/6iJD5Uga/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '17', '2024-11-23 15:31:09', '2024-11-23 15:31:09'),
(373, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/90PS6rzQ/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '48', '2024-11-23 15:31:16', '2024-11-23 15:31:16'),
(374, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240130/iBJOmfRJ/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '18', '2024-11-23 15:31:27', '2024-11-23 15:31:27'),
(375, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/KUiI4Yfo/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '49', '2024-11-23 15:31:32', '2024-11-23 15:31:32'),
(376, 48, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240825/O9eUQqdy/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '50', '2024-11-23 15:31:50', '2024-11-23 15:31:50'),
(377, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240130/xmWJCXDz/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '19', '2024-11-23 15:31:51', '2024-11-23 15:31:51'),
(378, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240130/vjwTnSea/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '20', '2024-11-23 15:32:12', '2024-11-23 15:32:12'),
(379, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240130/1vqO3qTo/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '21', '2024-11-23 15:32:33', '2024-11-23 15:32:33'),
(380, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240130/yHidQrxJ/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '22', '2024-11-23 15:33:18', '2024-11-23 15:33:18'),
(381, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240130/hln1LU5C/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '23', '2024-11-23 15:33:35', '2024-11-23 15:33:35'),
(382, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240130/jZLZUEbx/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '24', '2024-11-23 15:33:54', '2024-11-23 15:33:54'),
(383, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240130/WRUFpPQ9/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '25', '2024-11-23 15:34:22', '2024-11-23 15:34:22'),
(384, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240130/UX5JCmzT/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '26', '2024-11-23 15:35:06', '2024-11-23 15:35:06'),
(385, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240130/4bcT3Lyq/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '27', '2024-11-23 15:35:30', '2024-11-23 15:35:30'),
(386, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240130/GEO8m6FS/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '28', '2024-11-23 15:36:05', '2024-11-23 15:36:05'),
(387, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240131/AUgTHnCD/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '29', '2024-11-23 15:36:27', '2024-11-23 15:36:27'),
(388, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240130/5YS6BF40/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '30', '2024-11-23 15:36:45', '2024-11-23 15:36:45'),
(389, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240130/frZuT8BT/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '31', '2024-11-23 15:37:02', '2024-11-23 15:37:02'),
(390, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240130/5RNVZpNr/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '32', '2024-11-23 15:37:18', '2024-11-23 15:37:18'),
(391, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240130/avQiIYh6/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '33', '2024-11-23 15:37:37', '2024-11-23 15:37:37'),
(392, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240130/GxIr4WjI/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '34', '2024-11-23 15:38:00', '2024-11-23 15:38:00'),
(393, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240130/3XccrwAn/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '35', '2024-11-23 15:38:16', '2024-11-23 15:38:16'),
(394, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240130/OMcVcJOo/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '36', '2024-11-23 15:38:36', '2024-11-23 15:38:36'),
(395, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240131/K39Ee41r/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '37', '2024-11-23 15:38:54', '2024-11-23 15:38:54'),
(396, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240130/6DGlEFDH/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '38', '2024-11-23 15:39:13', '2024-11-23 15:39:13'),
(397, 57, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s5.phim1280.tv/20241011/1X2JbJjB/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'FullHD', '2024-11-23 15:39:21', '2024-11-23 15:39:21'),
(398, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240130/zlQCw22J/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '39', '2024-11-23 15:39:33', '2024-11-23 15:39:33'),
(399, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240718/SPF3f810/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '40', '2024-11-23 15:39:57', '2024-11-23 15:39:57'),
(400, 50, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20240131/I46jIZgq/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '41', '2024-11-23 15:40:20', '2024-11-23 15:40:20'),
(401, 49, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240815/tWJeleop/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '2', '2024-11-23 15:44:40', '2024-11-23 15:44:40'),
(402, 49, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240815/kNIFFA1M/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '3', '2024-11-23 15:44:58', '2024-11-23 15:44:58'),
(403, 49, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240815/feDws8g2/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '4', '2024-11-23 15:45:14', '2024-11-23 15:45:14'),
(404, 49, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240815/ssH92zvy/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '5', '2024-11-23 15:45:42', '2024-11-23 15:45:42'),
(405, 49, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240815/4et1cS9v/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '6', '2024-11-23 15:45:59', '2024-11-23 15:45:59'),
(406, 49, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240815/Iwlahdbx/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '7', '2024-11-23 15:46:17', '2024-11-23 15:46:17'),
(407, 49, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240815/3jLNqF2P/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '8', '2024-11-23 15:46:38', '2024-11-23 15:46:38'),
(408, 49, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240815/tIN6vRQn/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '9', '2024-11-23 15:46:53', '2024-11-23 15:46:53'),
(409, 49, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240815/wswfu77N/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '10', '2024-11-23 15:47:13', '2024-11-23 15:47:13'),
(410, 49, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240815/2aeIgdGw/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '11', '2024-11-23 15:47:52', '2024-11-23 15:47:52'),
(411, 49, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240815/ZPav5LV0/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '12', '2024-11-23 15:48:10', '2024-11-23 15:48:10'),
(412, 49, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240815/wn1xFhOB/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '13', '2024-11-23 15:48:25', '2024-11-23 15:48:25'),
(413, 49, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240815/r8RD1DzO/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '14', '2024-11-23 15:48:46', '2024-11-23 15:48:46'),
(414, 49, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240815/6aUnlz9Q/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '15', '2024-11-23 15:49:03', '2024-11-23 15:49:03'),
(415, 49, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240815/tGU1RKtK/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '16', '2024-11-23 15:49:22', '2024-11-23 15:49:22'),
(416, 49, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240815/FG1w1ab7/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '17', '2024-11-23 15:49:51', '2024-11-23 15:49:51'),
(417, 49, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240815/6cUAnbty/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '18', '2024-11-23 15:50:07', '2024-11-23 15:50:07'),
(418, 49, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240815/YhFNC3qv/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '19', '2024-11-23 15:50:27', '2024-11-23 15:50:27'),
(419, 49, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240815/5ia19IaB/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '20', '2024-11-23 15:50:42', '2024-11-23 15:50:42'),
(420, 49, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240815/YhGmR3XA/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '21', '2024-11-23 15:50:56', '2024-11-23 15:50:56'),
(421, 49, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240815/lGwgsSmR/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '22', '2024-11-23 15:51:13', '2024-11-23 15:51:13'),
(422, 49, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240815/nj8IxWSW/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '23', '2024-11-23 15:51:32', '2024-11-23 15:51:32'),
(423, 49, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240815/2YNhsC5N/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '24', '2024-11-23 15:51:48', '2024-11-23 15:51:48'),
(424, 49, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240815/QCcZw8Ov/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '25', '2024-11-23 15:52:03', '2024-11-23 15:52:03'),
(425, 49, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240815/6ka160r6/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '26', '2024-11-23 15:52:29', '2024-11-23 15:52:29'),
(426, 49, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240815/dvuAPkP5/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '27', '2024-11-23 15:52:47', '2024-11-23 15:52:47'),
(427, 49, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240815/Kv1Lvr8L/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '28', '2024-11-23 15:53:13', '2024-11-23 15:53:13'),
(428, 49, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240815/qSg4spJe/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '29', '2024-11-23 15:53:32', '2024-11-23 15:53:32'),
(429, 49, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240815/I59tmkj4/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '30', '2024-11-23 15:53:49', '2024-11-23 15:53:49'),
(430, 58, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s3.phim1280.tv/20240730/dgoOKgFj/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'FullHD', '2024-11-23 15:56:07', '2024-11-23 15:56:07'),
(431, 59, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s2.phim1280.tv/20231224/lJBNIrqZ/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'HD', '2024-11-23 15:58:59', '2024-11-23 15:58:59'),
(432, 26, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s1.phim1280.tv/20231020/8EG9k768/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'HD', '2024-11-24 18:03:40', '2024-11-24 18:03:40'),
(433, 60, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s5.phim1280.tv/20241109/quGUcENh/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '1', '2024-11-26 15:42:30', '2024-11-26 15:42:30'),
(434, 60, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s5.phim1280.tv/20241109/5cjzuecc/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '2', '2024-11-26 15:42:40', '2024-11-26 15:42:40'),
(435, 60, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s5.phim1280.tv/20241109/6unDrW7x/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '3', '2024-11-26 15:42:56', '2024-11-26 15:42:56'),
(436, 60, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s5.phim1280.tv/20241117/sWk4g46x/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '4', '2024-11-26 15:43:08', '2024-11-26 15:43:08'),
(437, 60, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s5.phim1280.tv/20241117/uOluD0cT/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '5', '2024-11-26 15:43:17', '2024-11-26 15:43:17'),
(438, 60, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s5.phim1280.tv/20241117/oNMq6h5m/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '6', '2024-11-26 15:43:28', '2024-11-26 15:43:28'),
(439, 60, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s5.phim1280.tv/20241124/fPCzCQ26/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '7', '2024-11-26 15:43:38', '2024-11-26 15:43:38'),
(440, 60, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s5.phim1280.tv/20241124/6RPH4wGR/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '8', '2024-11-26 15:43:48', '2024-11-26 15:43:48'),
(441, 60, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s5.phim1280.tv/20241124/p6qEargJ/index.m3u8\" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', '9', '2024-11-26 15:43:56', '2024-11-26 15:43:56'),
(443, 62, '<iframe width=\"560\" height=\"315\" src=\"https://player.phimapi.com/player/?url=https://s2.phim1280.tv/20231019/SRNpBmu7/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'HD', '2024-11-30 18:13:23', '2024-11-30 18:13:23'),
(444, 61, '<iframe width=\"560\" height=\"315\" src=\" https://player.phimapi.com/player/?url=https://s2.phim1280.tv/20231024/4jmRN4wo/index.m3u8 \" title=\"video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'HD', '2024-11-30 18:14:18', '2024-11-30 18:14:18');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `genres`
--

CREATE TABLE `genres` (
  `id` int(11) NOT NULL,
  `title` varchar(100) NOT NULL,
  `description` varchar(255) NOT NULL,
  `status` int(11) NOT NULL,
  `slug` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `genres`
--

INSERT INTO `genres` (`id`, `title`, `description`, `status`, `slug`) VALUES
(2, 'Hành Động', 'có yếu tố hành động mạnh', 1, 'hanh-dong'),
(3, 'Tâm Lý', 'phim đặt nặng vấn đề tâm lý nhân vật', 1, 'tam-ly'),
(4, 'Võ Thuật', 'có yếu tố võ thuật', 1, 'vo-thuat'),
(5, 'Hài Hước', 'Mới cập nhật', 1, 'hai-huoc'),
(6, 'Lãng Mạn', 'Mới cập nhật', 1, 'lang-man'),
(7, 'Viễn Tưởng', 'Mới cập nhật', 1, 'vien-tuong'),
(8, 'Kinh Dị', 'Mới cập nhật', 1, 'kinh-di'),
(9, 'Phiêu Lưu', 'phim thể loại phiêu lưu', 1, 'phieu-luu'),
(10, 'Trinh Sát', 'có yếu tố trinh sát', 1, 'trinh-sat'),
(12, 'Gia Đình', 'phim về tình cảm gia đình........................................................................................................................................................', 1, 'gia-dinh'),
(14, 'Giả Tưởng', 'Phim có yếu tố giả tưởng không có thật', 1, 'gia-tuong'),
(15, 'Cổ Trang', 'Là Nhưng phim cổ trang', 1, 'co-trang'),
(16, 'Tiên Hiệp', 'là phim kiếm tiên', 1, 'tien-hiep'),
(17, 'Sinh Tồn', 'phim về sinh tồn', 1, 'sinh-ton'),
(18, 'Chính Kịch', 'là phim chính kịch', 1, 'chinh-kich'),
(19, 'Tình Cảm', 'phim về tình cảm', 1, 'tinh-cam');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_resets_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2023_05_24_074008_tbl_customer', 2),
(6, '2024_11_14_151159_add_is_read_to_notifications_table', 3);

-- --------------------------------------------------------

--
-- Table structure for table `movies`
--

CREATE TABLE `movies` (
  `id` int(11) NOT NULL,
  `title` varchar(100) NOT NULL,
  `thoiluong` varchar(50) DEFAULT NULL,
  `slug` varchar(255) NOT NULL,
  `description` longtext NOT NULL,
  `status` int(11) NOT NULL,
  `image` varchar(255) NOT NULL,
  `category_id` int(11) NOT NULL,
  `thuocphim` varchar(10) NOT NULL,
  `genre_id` int(11) NOT NULL,
  `country_id` int(11) NOT NULL,
  `phim_hot` int(11) NOT NULL,
  `trailer` varchar(100) DEFAULT NULL,
  `sotap` int(11) NOT NULL,
  `resolution` int(11) NOT NULL DEFAULT 0,
  `name_eng` varchar(255) NOT NULL,
  `sub` int(11) NOT NULL DEFAULT 0,
  `ngaytao` varchar(50) DEFAULT NULL,
  `ngaycapnhat` varchar(50) DEFAULT NULL,
  `year` varchar(20) DEFAULT NULL,
  `season` int(11) NOT NULL DEFAULT 0,
  `tags` text DEFAULT NULL,
  `package_id` int(11) NOT NULL,
  `movie_recommend` int(11) NOT NULL DEFAULT 0,
  `imdb_rating` varchar(4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `movies`
--

INSERT INTO `movies` (`id`, `title`, `thoiluong`, `slug`, `description`, `status`, `image`, `category_id`, `thuocphim`, `genre_id`, `country_id`, `phim_hot`, `trailer`, `sotap`, `resolution`, `name_eng`, `sub`, `ngaytao`, `ngaycapnhat`, `year`, `season`, `tags`, `package_id`, `movie_recommend`, `imdb_rating`) VALUES
(4, 'One Piece Film: Red', '116min', 'one-piece-film-red', 'One Piece MoviĐây là phần phim thứ mười lăm trong loạt phim điện ảnh của One Piece, dựa trên bộ truyện manga nổi tiếng cùng tên của tác giả Eiichiro Oda. Phim được công bố lần đầu tiên vào ngày 21 tháng 11, 2021 để kỷ niệm sự ra mắt của tập phim thứ 1000 của bộ anime One Piece và sau khi tập phim này được phát sóng, đoạn quảng cáo và áp phích chính thức của phim cũng chính thức được công bố. Phim dự kiến sẽ phát hành vào ngày 6 tháng 8 năm 2022. Bộ phim được giới thiệu sẽ là hành trình xoay quanh một nhân vật nữ mới cùng với Shanks \"Tóc Đỏ\".e 15 (2022)', 1, 'op23152.jpg', 3, 'phimle', 9, 6, 1, '8dfGSzacxzc', 1, 1, 'One Piece Movie 15', 1, NULL, '2024-11-30 10:55:13', '2022', 0, 'One Piece Movie 15 (2022)', 0, 0, '6.8'),
(6, 'Avatar 2: Dòng Chảy Của Nước', '120min', 'avatar-2-dong-chay-cua-nuoc', 'Avatar 2 Avatar 2: Dòng Chảy Của Nước 2022 Full HD Vietsub Thuyết Minh sau avatar 1 Hai nhân vật chính, Jake Sully và Neytiri, giờ đã thành đôi, nguyện sẽ ở bên nhau. Tuy nhiên, cả hai buộc phải rời khỏi nhà và khám phá những miền đất mới trên mặt trăng Pandora, cũng chính là lúc những mối nguy cũ trở lại với họ. cùng phimmoi hóng bộ phim thế thân 2 Dòng Chảy Của Nước bom tấn này nge\r\nCốt truyện cho thấy Jake và gia đình của anh ấy là mục tiêu của những kẻ thực dân loài người, những người muốn biến Pandora thành ngôi nhà mới cho cư dân Trái đất, vì vậy họ chạy trốn khỏi ngôi nhà trong rừng của mình và tìm nơi ẩn náu với một cộng đồng Na\'vi lưỡng cư trên đại dương, được gọi là Metkayina. Điều này có nghĩa là phần lớn bộ phim diễn ra trong, dưới hoặc xung quanh nước, liên quan đến một mức độ hiểu biết mới về môi trường và công nghệ. Landau nói: “Ánh sáng di chuyển khác nhau dưới nước. \"Vì vậy, chúng tôi cần tạo ra một hệ thống chụp hoàn toàn khác để hoạt động với các điểm đánh dấu phản chiếu và một hệ thống khác trên mặt nước, đồng thời để chúng hoạt động cùng nhau.\"', 1, 'avt34958.jpg', 5, 'phimle', 9, 5, 1, 'gq2xKJXYZ80', 1, 1, 'Avatar 2', 1, NULL, '2024-11-30 10:55:30', '2022', 2, 'Avatar 2: Dòng Chảy Của Nước, Avatar 2, phim Avatar 2: Dòng Chảy Của Nước, Avatar 2 HD, Avatar 2: Dòng Chảy Của Nước Viet-Engsub, Avatar 2: Dòng Chảy Của Nước FHD', 0, 0, NULL),
(8, 'Người Kiến Và Chiến Binh Ong: Thế Giới Lượng Tử', '122min', 'nguoi-kien-va-chien-binh-ong-the-gioi-luong-tu', 'Scott Lang và Hope Van Dyne cùng với Hank Pym và Janet Van Dyne khám phá Vương quốc lượng tử, nơi họ tiếp xúc với những sinh vật kỳ lạ và dấn thân vào một cuộc phiêu lưu vượt qua giới hạn của những gì họ nghĩ là có thể.', 1, 'image_2023-02-28_1615082828251.png', 3, 'phimle', 9, 5, 0, 'RhsV6wdeR3Y', 1, 0, 'Ant-Man and the Wasp: Quantumania', 0, NULL, '2024-11-30 10:55:42', '2023', 1, 'Quantumania, Người Kiến', 0, 0, '6.0'),
(9, 'SÁT THỦ JOHN WICK 3', '141min', 'sat-thu-john-wick-3', 'Sát Thủ John Wick 3 là câu chuyện với cái giá phải trả ngày càng tăng, John Wick tham gia cuộc chiến chống lại High Table trên toàn cầu khi tìm kiếm những người chơi quyền lực nhất trong thế giới ngầm, từ New York qua Paris, Osaka đến cả Berlin.', 1, '11vhu9in_1920x1080-johnwick3-chuanbichientranh1559.jpg', 3, 'phimle', 7, 5, 1, 'KsSPMDe_YWY', 1, 0, 'John Wick: Chapter 3', 0, NULL, '2024-11-30 17:13:06', '2019', 3, 'sát thủ', 0, 0, '7.4'),
(10, 'Tay Đấm Huyền Thoại 3', '133 phút', 'tay-dam-huyen-thoai-3', 'Sau khi thống trị thế giới quyền anh, Adonis Creed đã phát triển mạnh mẽ trong cả sự nghiệp và cuộc sống gia đình. Khi một người bạn thời thơ ấu và cựu thần đồng quyền anh, Damian (Jonathan Majors), tái xuất sau khi thụ án tù dài hạn, anh ta háo hức chứng minh rằng mình xứng đáng được trở lại võ đài. Cuộc chạm trán giữa những người bạn cũ không chỉ là một cuộc chiến trên võ đài thông thường. Để có thể chiến thắng, Adonis phải đặt tương lai của mình lên trên hết để chiến đấu với Damian — một võ sĩ không còn gì để mất.', 1, 'creeed33410.jpg', 3, 'phimle', 4, 5, 1, '2iPOTWpmg2I', 1, 0, 'Creed 3', 0, NULL, '2024-11-30 10:56:09', '2023', 3, 'tay đấm huyền thoại', 0, 0, NULL),
(11, 'VỆ BINH DẢI NGÂN HÀ 3', '150min', 've-binh-dai-ngan-ha-3', 'Cho dù vũ trụ này có bao la đến đâu, các Vệ Binh của chúng ta cũng không thể trốn chạy mãi mãi.', 1, 'review-ve-binh-giai-ngan-ha-3-2-16588.jpg', 3, 'phimle', 4, 5, 1, '89aYxQcGGA4', 1, 1, 'Guardians of the Galaxy Vol. 3', 1, '2023-05-07 15:50:26', '2024-11-30 10:57:00', '2023', 3, 'Vệ Binh Dải Ngân Hà 3,Guardians of the Galaxy Vol. 3,phim Vệ Binh Dải Ngân Hà 3, Guardians of the Galaxy Vol. 3 HD,', 0, 0, '7.9'),
(13, 'Thế giới không lối thoát', '49min', 'the-gioi-khong-loi-thoat', 'Một game thủ lông bông cùng hai người bạn nhận ra họ đã lọt vào thế giới Tokyo song song, nơi họ buộc phải thi đấu trong một loạt trò chơi tàn bạo để tồn tại.', 1, 'thumb-1920-11236521054.jpg', 5, 'phimbo', 9, 6, 1, '49_44FFKZ1M', 8, 1, 'Alice in Borderland', 1, '2023-05-21 13:06:08', '2024-11-30 11:07:06', '2020', 1, 'Thế Giới Không Lối Thoát (Phần 1), Alice in Borderland / Imawa no Kuni no Alice, phim Thế Giới Không Lối Thoát (Phần 1), Thế Giới Không Lối Thoát (Phần 1) tập 1', 0, 0, '7.7'),
(14, 'Thợ săn quỷ', '25min/tập', 'tho-san-quy', 'Denji có một ước mơ đơn giản - sống một cuộc sống hạnh phúc và yên bình, dành thời gian cho một cô gái mà anh ấy thích. Tuy nhiên, điều này khác xa so với thực tế, vì Denji bị yakuza buộc phải giết quỷ để trả nợ nần chồng chất của mình. Sử dụng con quỷ cưng Pochita của mình như một vũ khí, anh ta sẵn sàng làm bất cứ điều gì chỉ vì một chút tiền mặt.', 1, 'jo7t213c6yn51457.png', 8, 'phimbo', 9, 6, 0, 'q15CRdE5Bv0', 12, 0, 'Chainsaw Man', 0, '2023-05-22 18:04:45', '2024-11-30 11:06:59', '2022', 1, 'Thợ Săn Quỷ,Chainsaw Man,phim Thợ Săn Quỷ Thợ Săn Quỷ tập 1,Thợ Săn Quỷ mới nhất, Thợ Săn Quỷ Vietsub', 0, 0, '8.4'),
(15, 'Thợ săn quái vật (Phần 2)', '61 phút', 'tho-san-quai-vat-phan-2', 'Geralt đón nhận định mệnh của mình khi anh bảo vệ Ciri khỏi các thế lực đang đấu đá giành quyền kiểm soát Lục Địa – và cả sức mạnh bí ẩn mà cô sở hữu.', 1, '61bc7baa3cf021042.jpg', 5, 'phimbo', 9, 5, 0, 'LlJGhxL4yUI', 8, 0, 'The Witcher (Season 2)', 0, '2023-06-10 11:03:48', '2024-11-30 17:43:44', '2021', 1, 'Thợ săn quái vật (Phần 2), The Witcher', 0, 1, '6.7'),
(16, 'Re:Zero-(Phần 3)', '25min/tập', 'rezero-phan-3', 'Câu chuyện kể về Natsuki Subaru, một chàng trai tuổi teen đã bỏ học làm NEET bỗng nhiên được triệu hồi đến một thế giới khác. Tại đây, cậu được ban cho sức mạnh \"Trở về từ cái chết\". Mỗi lần chết đi, cậu sẽ quay trở lại một mốc thời gian xác định nào đó. Điều đặc biệt là cậu không được phép tiết lộ với bất cứ ai về sức mạnh này.\r\n\r\nTrong một thế giới tàn khốc, nơi tính mạng của những người quan trọng với mình liên tục bị đe dọa, một mình gánh trên vai một trọng trách lớn lao, Natsuki Subaru bắt đầu cuộc hành trình của mình.', 1, 'd08d2bec2d621718e155768b4d9d418e4920.jpg', 8, 'phimbo', 9, 6, 1, 'lXs3yIc_2CU', 16, 0, 'Re:ZERO -Starting Life in Another World- Season 3', 0, '2024-11-08 01:43:58', '2024-11-21 13:34:40', '2024', 3, 'anime-rezero-subaru', 0, 0, NULL),
(22, 'Re:Zero-(phần 1)', '28 phút', 'rezero-phan-1', 'Trên đường từ cửa hàng tiện lợi về nhà, cậu bé tuổi teen Natsuki Subaru bị đưa đến một thế giới khác, và ở đó cậu có được năng lực đảo ngược thời gian bằng cách chết đi.', 1, '83021a6379185d96befc605226631bc85095.jpg', 8, 'phimbo', 7, 6, 1, 'ETWPtIfesyA', 25, 0, 'Re:Zero - Starting Life in Another World', 0, '2024-11-12 12:40:50', '2024-11-30 10:59:19', '2016', 1, 'rezero', 0, 0, '8.0'),
(23, 'Hồn Ma Theo Đuổi', '97min', 'hon-ma-theo-duoi', 'Nhiếp ảnh gia Tun và bạn gái Jane trong một lần lái xe trên đường đã vô tình gây tai nạn cho một cô gái trẻ rồi bỏ chạy mà không hề quan tâm đến sự sống chết của cô gái đó. Sau vụ tai nạn, Jane mỗi ngày sống trong lo âu, hối hận, còn những tấm ảnh được Tun chụp đều xuất hiện bóng mờ kì lạ. Từ đây, những cơn ác mộng không có hồi kết liên tiếp xảy ra với cặp đôi này, và những bí mật trong quá khứ dần dần được hé mở.', 1, 'shutter-750_17308020763512867706.jpg', 3, 'phimle', 8, 4, 1, 'B8aGGueNtiE', 1, 2, 'Shutter', 0, '2024-11-15 02:01:23', '2024-11-30 10:58:38', '2024', 0, 'Shutter,honma', 0, 0, '7.0'),
(24, 'VENOM: KÈO CUỐI', '109min', 'venom-keo-cuoi', 'Đây là phần phim cuối cùng và hoành tráng nhất về cặp đôi Venom và Eddie Brock (Tom Hardy). Sau khi dịch chuyển từ Vũ trụ Marvel trong ‘Spider-man: No way home’ (2021) trở về thực tại, Eddie Brock giờ đây cùng Venom sẽ phải đối mặt với ác thần Knull hùng mạnh - kẻ tạo ra cả chủng tộc Symbiote và những thế lực đang rình rập khác. Cặp đôi Eddie và Venom sẽ phải đưa ra lựa quyết định khốc liệt để hạ màn kèo cuối này.', 1, 'venom-sneak-750_172904842037535354849.jpg', 3, 'phimle', 7, 5, 1, 'id1rfr_KZWg', 1, 2, 'Venom: The Last Dance', 0, '2024-11-15 02:06:16', '2024-11-21 17:25:49', '2024', 0, 'Venom: The Last Dance, VENOM: KÈO CUỐI', 0, 0, '6.2'),
(26, 'Người Nhện: Siêu Nhện tái xuất', '136 phút', 'nguoi-nhen-sieu-nhen-tai-xuat', 'Peter Parker, a high school student, is bitten by a genetically modified spider, develops supernatural powers and must confront the Green Goblin.', 1, 'p9uz4f9wygm816893.jpg', 3, 'phimle', 9, 7, 0, 'VWMZAZkFDbk', 1, 0, 'The Amazing Spider-Man', 0, '2024-11-19 17:00:44', '2024-11-30 10:58:14', '2012', 5, 'spider-man,Siêu anh hùng, Người Nhện, Hành động, Phiêu lưu, Khoa học viễn tưởng', 0, 0, '6.9'),
(27, 'Linh Miêu: Quỷ Nhập Tràng', '109 Phút', 'linh-mieu-quy-nhap-trang', 'Phim lấy cảm hứng từ truyền thuyết dân gian về \"quỷ nhập tràng\", xoay quanh bi kịch của một gia đình làm nghề khảm sành tại Huế trong những năm 1960, kết hợp yếu tố văn hóa Huế và đề cập đến các vấn đề giai cấp.', 1, 'maxresdefault8802.jpg', 5, 'phimle', 8, 1, 1, '8l4crgVt36Y', 1, 2, 'Spirit Whisker: The Revenant', 0, '2024-11-20 10:34:02', '2024-11-30 10:58:27', '2024', 0, 'Linh miêu, Quỷ nhập tràng, Kinh dị Việt Nam, Phim chiếu rạp 2024, Truyền thuyết dân gian, Văn hóa Huế, Gia đình bi kịch, Khảm sành Huế, Thời nhà Nguyễn, Tâm linh kinh dị, Trọng nam khinh nữ, Hồng Đào, Nguyễn Thúc Thùy Tiên, Lưu Thành Luân', 0, 0, NULL),
(30, 'Red One: Mật Mã Đỏ', '125 phút', 'red-one-mat-ma-do', 'Sau khi Ông già Noel (mật danh: Red One) bị bắt cóc, Trưởng An ninh Bắc Cực (Dwayne Johnson) phải hợp tác với thợ săn tiền thưởng khét tiếng nhất thế giới (Chris Evans) trong một nhiệm vụ kịch tính xuyên lục địa để giải cứu Giáng Sinh.', 1, 'thumb-1920-13825603963.jpg', 5, 'phimle', 1, 7, 1, 'HKblerMyqvk', 1, 2, 'Red One', 0, '2024-11-21 11:35:42', '2024-11-30 11:10:39', '2024', 0, 'Giáng Sinh, Ông già Noel, Hành động, Phiêu lưu, Hài hước, Giả tưởng', 0, 0, '6.9'),
(31, 'Điều Kỳ Diệu Ở Phòng Giam Số 7', '127 phút', 'dieu-ky-dieu-o-phong-giam-so-7', 'Bộ phim kể về Yong Goo, một người cha bị thiểu năng trí tuệ, bị kết án tử hình oan vì tội sát nhân. Ước mơ cuối cùng của ông là được gặp lại con gái mình, Ye Seung. Với sự giúp đỡ của các bạn tù, ông đã thực hiện được mong muốn này, tạo nên một câu chuyện cảm động về tình cha con và tình người trong hoàn cảnh ngặt nghèo.', 1, '4Ht6RBo4fUmSo2tWE6umtNll58z5404.jpg', 3, 'phimle', 1, 8, 1, 'z4WbNyKChY0', 1, 0, 'Miracle in Cell No.7', 0, '2024-11-21 12:18:29', '2024-11-30 10:54:59', '2013', 0, 'Tình cha con, Nhà tù, Oan sai, Tình người, Phim Hàn Quốc', 0, 0, '8.2'),
(32, 'Và Em Sẽ Đến', '132 phút', 'va-em-se-den', 'Bộ phim kể về Soo-ah (Son Ye-jin), trước khi qua đời, đã hứa với chồng là Woo-jin (So Ji-sub) rằng cô sẽ trở lại vào mùa mưa năm sau. Thật kỳ diệu, cô tái xuất hiện nhưng không còn nhớ gì về chồng và con trai. Câu chuyện xoay quanh hành trình của họ trong việc khôi phục ký ức và tình yêu.', 1, 'va-em-se-den-fpt-play-1715915804731_Landscape2519.jpg', 3, 'phimle', 1, 8, 1, 'OcpJ08cxmnk', 1, 0, 'Be With You', 0, '2024-11-21 12:29:37', '2024-11-30 11:08:36', '2018', 0, 'Tình yêu, Gia đình, Ký ức, Phép màu, Phim Hàn Quốc', 0, 0, '7.7'),
(33, 'Trốn Thoát', '104 phút', 'tron-thoat', 'Bộ phim kể về Chris Washington, một nhiếp ảnh gia da đen, cùng bạn gái da trắng Rose Armitage đến thăm gia đình cô. Ban đầu, gia đình Rose tỏ ra thân thiện, nhưng Chris dần phát hiện những bí mật kinh hoàng và âm mưu đáng sợ ẩn sau sự hiếu khách đó.', 1, 'get-out-movie237690159179.jpg', 3, 'phimle', 8, 7, 1, '0nqGLdF0S-s', 1, 0, 'Get Out', 0, '2024-11-21 12:41:38', '2024-11-29 00:33:12', '2017', 0, 'Phân biệt chủng tộc, Tâm lý, Kinh dị, Giật gân, Phim Mỹ', 0, 0, '7.8'),
(34, 'Biệt Đội Cánh Cụt Vùng Madagascar', '92 phút', 'biet-doi-canh-cut-vung-madagascar', 'Bộ phim xoay quanh bốn chú chim cánh cụt Skipper, Kowalski, Rico và Private. Họ hợp tác với tổ chức bí mật \"Gió Phương Bắc\" để ngăn chặn âm mưu của Tiến sĩ Octavius Brine, một con bạch tuộc độc ác, nhằm tiêu diệt loài chim cánh cụt trên toàn thế giới.', 1, '6176107945.jpg', 3, 'phimle', 9, 7, 0, 'ctgrNKcmz38', 1, 0, 'Penguins of Madagascar', 0, '2024-11-21 13:03:48', '2024-11-30 11:06:28', '2014', 0, 'Chim cánh cụt, Phiêu lưu, Hài hước, Hoạt hình, Phim Mỹ', 0, 0, '6.6'),
(35, 'Quỷ Quyệt', '102 phút', 'quy-quyet', 'Bộ phim kể về gia đình Lambert, khi con trai của họ, Dalton, rơi vào trạng thái hôn mê bí ẩn. Họ phát hiện rằng linh hồn của Dalton đã bị mắc kẹt trong một thế giới siêu nhiên gọi là \"The Further\", và cơ thể cậu bé trở thành mục tiêu của các thế lực ma quỷ muốn chiếm đoạt. Gia đình phải nhờ đến sự giúp đỡ của các chuyên gia tâm linh để cứu con trai mình.', 1, 'quy-quyet-1-nen5357.jpg', 3, 'phimle', 8, 7, 0, 'kEKRPqV2iyA', 1, 0, 'Insidious', 0, '2024-11-22 15:19:04', '2024-11-30 17:15:39', '2011', 1, 'Kinh dị, Siêu nhiên, Gia đình, Ma quỷ, Thế giới tâm linh, cách cửa đỏ', 0, 0, '6.8'),
(36, 'Quỷ Quyệt 2', '105 phút', 'quy-quyet-2', 'Tiếp nối sự kiện từ phần đầu, gia đình Lambert tiếp tục đối mặt với những hiện tượng siêu nhiên kỳ lạ. Họ khám phá ra bí mật đen tối trong quá khứ của Josh Lambert, dẫn đến việc phải đối mặt với thế lực tà ác đang đe dọa gia đình họ.', 1, '0akt3p37_1920x1080quyquyet2_1920_10807170.jpg', 3, 'phimle', 8, 7, 0, 'g6Ua0YeNCKI', 1, 0, 'Insidious: Chapter 2', 0, '2024-11-22 15:23:04', '2024-11-30 11:08:15', '2013', 2, 'Kinh dị, Siêu nhiên, Gia đình, Ma quỷ, Thế giới tâm linh', 0, 0, '6.6'),
(37, 'Quỷ Quyệt 3', '97 phút', 'quy-quyet-3', 'Bộ phim là phần tiền truyện, diễn ra trước các sự kiện của hai phần đầu. Câu chuyện xoay quanh Quinn Brenner, một cô gái trẻ cố gắng liên lạc với người mẹ quá cố và vô tình thu hút sự chú ý của một thực thể nguy hiểm. Nhà ngoại cảm Elise Rainier miễn cưỡng sử dụng khả năng của mình để giúp đỡ Quinn, đối mặt với nỗi sợ hãi sâu thẳm của chính bà.', 1, 'a06j0j57_1920x1080-quyquyet3_1267_712636.jpg', 3, 'phimle', 8, 7, 0, 'P6vErBc_1PE', 1, 0, 'Insidious: Chapter 3', 0, '2024-11-22 15:26:02', '2024-11-30 11:08:25', '2015', 3, 'Kinh dị, Siêu nhiên, Ma quỷ, Thế giới tâm linh, Tiền truyện', 0, 0, '6.1'),
(38, 'Quỷ Quyệt 4: Chìa Khóa Quỷ Dữ', '103 phút', 'quy-quyet-4-chia-khoa-quy-du', 'Bộ phim tiếp tục câu chuyện về nhà ngoại cảm Elise Rainier. Khi nhận được cuộc gọi cầu cứu từ một người đàn ông sống trong ngôi nhà thời thơ ấu của mình, Elise phải đối mặt với những ký ức đau buồn và đối đầu với thực thể ma quỷ đã ám ảnh bà từ nhỏ.', 1, 'quy-quyet-4-chia-khoa-quy-du-fpt-play-1709539754837_Landscape2547.jpg', 3, 'phimle', 8, 7, 0, 'xbJQF8iD4k4', 1, 0, 'Insidious: The Last Key', 0, '2024-11-22 15:31:11', '2024-11-30 11:07:46', '2018', 4, 'Kinh dị, Siêu nhiên, Ma quỷ, Thế giới tâm linh, Tiền truyện', 0, 0, '5.7'),
(39, 'Quỷ Quyệt 5: Cửa Đỏ Vô Định', '107 phút', 'quy-quyet-5-cua-do-vo-dinh', 'Bộ phim tiếp tục câu chuyện của gia đình Lambert, diễn ra 10 năm sau các sự kiện của phần trước. Khi Dalton bắt đầu cuộc sống đại học, những ký ức kinh hoàng từ quá khứ bắt đầu quay trở lại, buộc anh và cha mình, Josh, phải đối mặt với những ác mộng từ thế giới \"The Further\" để chấm dứt hoàn toàn những nỗi kinh hoàng đã ám ảnh gia đình họ.', 1, 'lich-chieu-phim-insidious-54788.jpg', 3, 'phimle', 8, 7, 0, 'ZuQuOnYnr3Q', 1, 0, 'Insidious: The Red Door', 0, '2024-11-22 15:37:35', '2024-11-30 11:07:27', '2023', 5, 'Kinh dị, Siêu nhiên, Gia đình, Ma quỷ, Thế giới tâm linh', 0, 0, '5.5'),
(40, 'Cười', '115 phút', 'cuoi', 'Bộ phim kể về bác sĩ tâm lý Rose Cotter, người chứng kiến một bệnh nhân tự tử với nụ cười kỳ lạ trên khuôn mặt. Sau sự kiện này, Rose bắt đầu trải qua những hiện tượng siêu nhiên đáng sợ và phải đối mặt với quá khứ đau thương của mình để sống sót.', 1, '8bWqG7JsMQwGkcF7l7ypbMtA1Yt1332.jpg', 3, 'phimle', 8, 7, 1, 'BcDK7lkzzsU', 1, 0, 'Smile', 0, '2024-11-22 16:10:08', '2024-11-30 17:15:26', '2022', 0, 'Kinh dị, Tâm lý, Siêu nhiên, Bác sĩ tâm lý, Nụ cười,', 0, 0, '6.5'),
(41, 'Nữ Hoàng Nước Mắt', '45 phút', 'nu-hoang-nuoc-mat', 'Bộ phim kể về cuộc hôn nhân của Baek Hyun Woo, một luật sư tài năng, và Hong Hae In, nữ thừa kế thế hệ thứ ba của tập đoàn Queens Group. Khi đối mặt với khủng hoảng hôn nhân, họ cùng nhau vượt qua thử thách và tìm lại tình yêu đích thực.', 1, 'nu-hoang-nuoc-mat-queen-of-tears-poster1819.jpg', 5, 'phimbo', 6, 8, 1, '60kC4NehQHQ', 16, 0, 'Queen of Tears', 0, '2024-11-22 16:18:37', '2024-11-22 23:38:56', '2024', 0, 'Hài kịch lãng mạn, Hôn nhân, Gia đình, Tình yêu, Phim Hàn Quốc', 0, 0, NULL),
(42, 'Nữ Hoàng Nước Mắt (Đặc Biệt)', '60 phút', 'nu-hoang-nuoc-mat-dac-biet', 'Là 2 tập đặc biệt mà tác giả tri ân cho fan của bộ Queen of Tears.', 1, 'MV5BNWNmYmQ2NzctNTA1NS00NGU2LThjOTQtYTgxNmUyYmNjODYyXkEyXkFqcGc@4979.jpg', 6, 'phimbo', 6, 8, 0, 'NK_4mfVuN3M', 2, 0, 'Queen of Tears Special', 0, '2024-11-22 16:35:08', '2024-11-30 17:44:05', '2024', 0, 'Special, Hài kịch lãng mạn, Hôn nhân, Gia đình, Tình yêu, Phim Hàn Quốc', 2, 1, NULL),
(43, 'Cửu Long Thành Trại: Vây Thành', '125 phút', 'cuu-long-thanh-trai-vay-thanh', 'Lấy bối cảnh những năm 1980, chàng thanh niên gặp rắc rối Chan Lok-kwun vô tình đi vào Thành phố có tường bao quanh, phát hiện ra trật tự giữa sự hỗn loạn của nó và học được những bài học quan trọng trong cuộc sống trên đường đi. Tại Walled City, anh trở thành bạn thân của Shin, Master thứ mười hai và AV. Dưới sự lãnh đạo của Cyclone, họ chống lại sự xâm lược của kẻ phản diện Mr. Big trong hàng loạt trận chiến khốc liệt. Cùng nhau, họ thề sẽ bảo vệ nơi trú ẩn an toàn là Thành phố có tường bao quanh Cửu Long.', 1, 'ngangcopy24caa7045-4137-4708-9c6a-c5dbeba9fe3d-17187863087103850345395922.jpg', 5, 'phimle', 2, 3, 1, 'hHKxd-dC8pU', 1, 0, 'Twilight of the Warriors: Walled In', 0, '2024-11-22 17:34:34', '2024-11-30 17:14:31', '2024', 0, 'Thành Trại, HongKong, Trung Quốc, Hành Động', 0, 0, '7.1'),
(44, 'Mai', '131 phút', 'mai', '\"Mai\" là bộ phim điện ảnh Việt Nam ra mắt năm 2024, do Trấn Thành đạo diễn và đồng sản xuất. Phim kể về cuộc đời của Mai (Phương Anh Đào thủ vai), một người phụ nữ mang trong mình nhiều bí mật và quá khứ đau buồn. Dương (Tuấn Trần thủ vai), một chàng trai lãng tử trong khu phố, tình cờ gặp gỡ và kết bạn với Mai. Sự xuất hiện của Dương mang đến cho Mai những tia sáng mới trong cuộc sống, nhưng quá khứ của cô không ngừng đeo bám, đặt ra nhiều thử thách cho mối quan hệ của họ. Phim khai thác sâu sắc tâm lý nhân vật, tình yêu và những khó khăn trong cuộc sống.', 1, 'phim-mai-va-muon-vi-nhan-gian-onlne-tren-ung-dung-galaxy-play-202405090939112612.jpg', 5, 'phimle', 6, 1, 1, 'EX6clvId19s', 1, 0, 'Mai', 0, '2024-11-22 22:09:22', '2024-11-30 11:06:18', '2024', 0, 'Phim Việt Nam, Trấn Thành, Phương Anh Đào, Tuấn Trần, Phim Tết 2024, Tình cảm, Tâm lý, Chính kịch', 0, 0, '7.0'),
(45, 'Bố già', '128 phút', 'bo-gia', '\"Bố già\" là bộ phim điện ảnh Việt Nam ra mắt năm 2021, do Trấn Thành và Vũ Ngọc Đãng đồng đạo diễn. Phim xoay quanh cuộc sống của ông Ba Sang (Trấn Thành thủ vai), một người đàn ông trung niên sống trong khu lao động nghèo, luôn lo lắng và hy sinh cho gia đình. Mối quan hệ giữa ông và con trai Quắn (Tuấn Trần thủ vai) gặp nhiều mâu thuẫn do khác biệt thế hệ và quan điểm sống. Phim khắc họa sâu sắc tình cảm gia đình, những xung đột và sự thấu hiểu giữa các thành viên.', 1, '2509_Poster_19529.jpg', 3, 'phimle', 1, 1, 0, 'jluSu8Rw6YE', 1, 0, 'Dad, I\'m Sorry', 0, '2024-11-22 22:16:05', '2024-11-30 11:06:04', '2021', 0, 'Phim Việt Nam, Trấn Thành, Tuấn Trần, Phim Tết 2021, Hài, Chính kịch, Gia đình', 0, 0, '6.6'),
(46, 'Nhà Bà Nữ', '103 phút', 'nha-ba-nu', '\"Nhà Bà Nữ\" là bộ phim điện ảnh Việt Nam ra mắt năm 2023, do Trấn Thành đạo diễn và đồng sản xuất. Phim xoay quanh gia đình bà Ngọc Nữ (Lê Giang thủ vai), chủ quán bánh canh cua nổi tiếng tại Sài Gòn. Bà Ngọc Nữ sống cùng mẹ (NSND Ngọc Giàu), hai con gái Ngọc Như (Khả Như) và Ngọc Nhi (Uyển Ân), cùng con rể Phú Nhuận (Trấn Thành). Cuộc sống gia đình trở nên phức tạp khi Ngọc Nhi yêu John (Song Luân), một chàng trai xuất thân từ gia đình giàu có. Phim khắc họa mối quan hệ đa chiều giữa các thành viên trong gia đình, những xung đột thế hệ và cách họ vượt qua để hiểu và yêu thương nhau hơn.', 1, 'avata-poster_fb9080.jpg', 3, 'phimle', 1, 1, 0, 'IkaP0KJWTsQ', 1, 0, 'The House of No Man', 0, '2024-11-22 22:20:14', '2024-11-30 11:09:08', '2023', 0, 'Phim Việt Nam, Trấn Thành, Lê Giang, Uyển Ân, Song Luân, Khả Như, Phim Tết 2023, Hài, Chính kịch, Gia đình', 0, 0, '6.0'),
(47, 'Lưu ly mỹ nhân sát', '45 phút', 'luu-ly-my-nhan-sat', '\"Lưu Ly Mỹ Nhân Sát\" là bộ phim truyền hình Trung Quốc ra mắt năm 2020, chuyển thể từ tiểu thuyết cùng tên của tác giả Thập Tứ Lang. Phim xoay quanh Chử Toàn Cơ (Viên Băng Nghiên thủ vai), con gái chưởng môn Thiếu Dương phái, sinh ra với khiếm khuyết lục thức, không hiểu tình yêu và cảm xúc. Cô gặp gỡ và nảy sinh tình cảm với Vũ Tư Phượng (Thành Nghị thủ vai), đệ tử Ly Trạch Cung, người mang trong mình bí mật về thân thế và mối liên hệ với kiếp trước của Toàn Cơ. Cả hai cùng trải qua nhiều kiếp nạn, âm mưu và thử thách để tìm lại ký ức và tình yêu đích thực.', 1, 'saostar-2wpw8wizlimv117n2646.jpeg', 6, 'phimbo', 1, 3, 1, 'lyZGvzNrK2Q', 59, 0, 'Love and Redemption', 0, '2024-11-22 22:44:32', '2024-11-30 11:05:47', '2020', 0, 'Phim Trung Quốc, Cổ trang, Tiên hiệp, Tình cảm, Huyền huyễn, Viên Băng Nghiên, Thành Nghị', 0, 0, '8.1'),
(48, 'Hoa Thiên Cốt', '45 phút', 'hoa-thien-cot', '\"Hoa Thiên Cốt\" là bộ phim truyền hình Trung Quốc ra mắt năm 2015, chuyển thể từ tiểu thuyết cùng tên của tác giả Fresh Quả Quả. Phim kể về Hoa Thiên Cốt (Triệu Lệ Dĩnh thủ vai), cô gái mang mùi hương đặc biệt thu hút yêu ma, được cha dặn dò lên Thục Sơn bái sư học đạo. Trên hành trình, cô gặp gỡ và trở thành đệ tử của Bạch Tử Họa (Hoắc Kiến Hoa thủ vai), chưởng môn Trường Lưu Sơn. Mối quan hệ thầy trò dần phát triển thành tình yêu, nhưng phải đối mặt với nhiều thử thách, âm mưu và định kiến trong giới tu tiên.', 1, 'hoa-thien-cot-dien-anh-ra-mat-dan-tinh-gui-loi-xin-loi-hoac-kien-hoa_62d4f84756fbd116.jpeg', 6, 'phimbo', 1, 3, 0, '4VTN6m5v6ss', 58, 0, 'The Journey of Flower', 0, '2024-11-22 23:27:27', '2024-11-30 11:09:19', '2015', 0, 'Phim Trung Quốc, Cổ trang, Tiên hiệp, Tình cảm, Huyền huyễn, Triệu Lệ Dĩnh, Hoắc Kiến Hoa', 0, 0, '6.4'),
(49, 'Yêu Em Từ Cái Nhìn Đầu Tiên', '45 phút', 'yeu-em-tu-cai-nhin-dau-tien', '\"Yêu Em Từ Cái Nhìn Đầu Tiên\" là bộ phim truyền hình Trung Quốc ra mắt năm 2016, chuyển thể từ tiểu thuyết cùng tên của tác giả Cố Mạn. Phim kể về Bối Vy Vy (Trịnh Sảng thủ vai), hoa khôi khoa Công nghệ thông tin của trường Đại học A, và Tiêu Nại (Dương Dương thủ vai), chàng trai tài năng và nổi tiếng trong trường. Trong game online \"Giang Hồ Mộng Du\", Vy Vy với nickname \"Lô Vĩ Vy Vy\" bị chồng trong game \"ly hôn\". Ngay sau đó, cô nhận được lời cầu hôn từ \"Nhất Tiếu Nại Hà\", đệ nhất cao thủ trong game, không ai khác chính là Tiêu Nại ngoài đời thực. Từ mối quan hệ trong game, họ dần phát triển tình cảm ngoài đời, trải qua nhiều tình huống hài hước và lãng mạn.', 1, 'AAAABe7hU4y6bGqgyT0chPe2c5IseqHqjktB3RtNfI589qxEn3EJewd21MVUCbzWf7wgEIMbGtGnqx_SyhE7MmzX8GGhbuiCOA21LDzJ7942.jpg', 6, 'phimbo', 1, 3, 0, 'tiiN4rDwa8g', 30, 1, 'Love O2O', 1, '2024-11-22 23:36:34', '2024-11-30 11:09:38', '2016', 0, 'Phim Trung Quốc, Tình cảm, Hài hước, Thanh xuân, Võng du, Trịnh Sảng, Dương Dương', 0, 0, '7.7'),
(50, 'Cá Mực Hầm Mật', '45 phút', 'ca-muc-ham-mat', '\"Cá Mực Hầm Mật\" là bộ phim truyền hình Trung Quốc ra mắt năm 2019, chuyển thể từ tiểu thuyết \"Thân Ái, Nhiệt Ái\" của Mặc Bảo Phi Bảo. Phim kể về Đồng Niên (Dương Tử thủ vai), một cô gái thông minh, 19 tuổi đã có hai bằng cấp và là ca sĩ mạng nổi tiếng. Tình cờ, cô gặp Hàn Thương Ngôn (Lý Hiện thủ vai), cựu tuyển thủ thể thao điện tử và hiện là chủ câu lạc bộ K&K. Bị cuốn hút bởi sự lạnh lùng và tài năng của anh, Đồng Niên quyết tâm theo đuổi và chinh phục trái tim Hàn Thương Ngôn. Phim khắc họa hành trình tình yêu ngọt ngào, xen lẫn những thử thách trong sự nghiệp và cuộc sống của hai nhân vật chính.', 1, '53cux1qv_horizontal-thumbnail-camuchammat_1267_712838.jpg', 6, 'phimbo', 1, 1, 0, 'pSpFblFoBvw', 41, 0, 'Go Go Squid!', 0, '2024-11-22 23:42:10', '2024-11-30 11:09:53', '2019', 0, 'Phim Trung Quốc, Tình cảm, Hài hước, Thanh xuân, Thể thao điện tử, Dương Tử, Lý Hiện', 0, 0, '7.7'),
(51, 'Trò Chơi Con Mực', '32-63 phút', 'tro-choi-con-muc', '\"Trò Chơi Con Mực\" là bộ phim truyền hình Hàn Quốc ra mắt năm 2021, do Hwang Dong-hyuk viết kịch bản và đạo diễn. Phim kể về một nhóm 456 người, tất cả đều đang gặp khó khăn tài chính, chấp nhận lời mời tham gia vào một loạt trò chơi sinh tồn bí ẩn với giải thưởng 45,6 tỷ won. Các trò chơi tưởng chừng như đơn giản, dựa trên trò chơi trẻ em, nhưng lại ẩn chứa những nguy hiểm chết người. Người chơi phải đối mặt với những thử thách khắc nghiệt, đặt cược mạng sống để giành lấy phần thưởng khổng lồ. Phim phản ánh sâu sắc về bản chất con người, sự chênh lệch giàu nghèo và những lựa chọn đạo đức trong hoàn cảnh tuyệt vọng.', 1, '69986727544.jpg', 6, 'phimbo', 9, 8, 1, 'B7h331PDlag', 9, 0, 'Squid Game', 0, '2024-11-22 23:47:37', '2024-11-30 10:54:41', '2021', 1, 'Phim Hàn Quốc, Hành động, Phiêu lưu, Sinh tồn, Chính kịch, Giật gân, Kinh dị, Lee Jung-jae, Park Hae-soo, Wi Ha-joon, Jung Ho-yeon', 0, 0, '8.0'),
(52, 'Ngôi Trường Xác Sống', '53–72 phút', 'ngoi-truong-xac-song', '\"Ngôi Trường Xác Sống\" là bộ phim truyền hình Hàn Quốc ra mắt năm 2022, chuyển thể từ webtoon \"Now at Our School\" của Joo Dong-geun. Phim lấy bối cảnh tại trường trung học Hyosan, nơi một loại virus bí ẩn biến con người thành zombie bùng phát. Những học sinh bị mắc kẹt trong trường phải đấu tranh để sinh tồn, đối mặt với bạn bè và thầy cô đã biến thành xác sống. Phim khắc họa cuộc chiến sinh tồn khốc liệt, tình bạn, tình yêu và sự phản bội trong hoàn cảnh tuyệt vọng.', 1, 'all-of-us-are-dead-k-drama-poster-1200x609-16607.jpg', 6, 'phimbo', 8, 8, 0, 'T1IhkYw4nJA', 12, 0, 'All of Us Are Dead', 0, '2024-11-22 23:56:01', '2024-11-30 10:55:20', '2022', 1, 'Phim Hàn Quốc, Kinh dị, Hành động, Chính kịch, Sinh tồn, Zombie, Park Ji-hu, Yoon Chan-young, Cho Yi-hyun, Park Solomon', 0, 0, '7.5'),
(53, 'Chuyển Sinh Thành Slime', '23 phút', 'chuyen-sinh-thanh-slime', '\"Về Chuyện Tôi Chuyển Sinh Thành Slime\" là bộ anime Nhật Bản ra mắt năm 2018, chuyển thể từ light novel cùng tên của tác giả Fuse. Phim kể về Satoru Mikami, một nhân viên văn phòng 37 tuổi, bị sát hại và tái sinh ở thế giới khác dưới hình dạng một con slime tên Rimuru Tempest. Với khả năng đặc biệt, Rimuru kết bạn với nhiều chủng tộc và sinh vật khác nhau, xây dựng một quốc gia nơi mọi người chung sống hòa bình. Phim kết hợp yếu tố phiêu lưu, hành động và hài hước, mang đến câu chuyện hấp dẫn về hành trình của Rimuru trong thế giới mới.', 1, 'rimuru12120.jpg', 8, 'phimbo', 9, 6, 0, 'GC7_4VNuCZs', 24, 0, 'That Time I Got Reincarnated as a Slime', 0, '2024-11-23 00:07:26', '2024-11-23 00:07:26', '2018', 0, 'Anime Nhật Bản, Phiêu lưu, Hành động, Kỳ ảo, Isekai, Chuyển sinh, Rimuru Tempest', 0, 0, NULL),
(54, 'Chuyển Sinh Thành Slime 2', '23 phút', 'chuyen-sinh-thanh-slime-2', '\"Về Chuyện Tôi Chuyển Sinh Thành Slime - Mùa 2\" tiếp tục câu chuyện về Rimuru Tempest, một slime từng là nhân viên văn phòng Satoru Mikami, tái sinh ở thế giới khác. Sau khi thành lập quốc gia Jura Tempest và thiết lập quan hệ ngoại giao với các nước láng giềng, Rimuru phải đối mặt với những mối đe dọa mới từ các thế lực thù địch. Mùa 2 tập trung vào việc Rimuru bảo vệ quốc gia, đối phó với âm mưu của các Ma Vương và khám phá sức mạnh thực sự của mình.', 1, 'rimuru28182.jpg', 8, 'phimbo', 9, 6, 0, '45Bz4Op4O1A', 26, 0, 'That Time I Got Reincarnated as a Slime - Season 2', 0, '2024-11-23 00:13:40', '2024-11-30 18:08:21', '2021', 2, 'Anime Nhật Bản, Phiêu lưu, Hành động, Kỳ ảo, Isekai, Chuyển sinh, Rimuru Tempest', 0, 0, NULL),
(55, 'Chuyển Sinh Thành Slime 3', '23 phút', 'chuyen-sinh-thanh-slime-3', '\"Lúc Đó Tôi Đã Chuyển Sinh Thành Slime - Phần 3\" tiếp tục hành trình của Rimuru Tempest, một slime từng là nhân viên văn phòng Satoru Mikami, tái sinh ở thế giới khác. Sau khi đánh bại Clayman và trở thành Ma Vương, Rimuru phải đối mặt với những thách thức mới từ các thế lực thù địch và âm mưu trong thế giới quái vật. Phần 3 tập trung vào việc Rimuru củng cố quốc gia Jura Tempest, thiết lập quan hệ ngoại giao và đối phó với các mối đe dọa mới.', 1, 'rimuru38882.jpg', 8, 'phimbo', 9, 6, 0, '8OPXsWLVtbE', 14, 0, 'That Time I Got Reincarnated as a Slime - Season 3', 0, '2024-11-23 00:20:44', '2024-11-30 18:08:06', '2024', 3, 'Anime Nhật Bản, Phiêu lưu, Hành động, Kỳ ảo, Isekai, Chuyển sinh, Rimuru Tempest', 0, 0, NULL),
(56, 'Thất Nghiệp Chuyển Sinh', '24 phút', 'that-nghiep-chuyen-sinh', '\"Thất Nghiệp Chuyển Sinh\" là bộ anime Nhật Bản ra mắt năm 2021, chuyển thể từ light novel cùng tên của tác giả Rifujin na Magonote. Phim kể về một người đàn ông 34 tuổi thất nghiệp và sống khép kín, sau khi qua đời trong một tai nạn, anh tái sinh ở thế giới khác dưới hình dạng cậu bé Rudeus Greyrat. Với ký ức và kiến thức từ kiếp trước, Rudeus quyết tâm sống một cuộc đời mới không hối tiếc, học tập phép thuật và kiếm thuật, kết bạn và đối mặt với nhiều thử thách trong thế giới mới.', 1, 'thatnghiep5148.jpg', 8, 'phimbo', 9, 6, 0, 'jSCKo90DMK4', 24, 0, 'Mushoku Tensei: Jobless Reincarnation', 0, '2024-11-23 00:26:39', '2024-11-23 00:26:39', '2021', 1, 'Anime Nhật Bản, Phiêu lưu, Kỳ ảo, Isekai, Chuyển sinh, Rudeus Greyrat', 0, 0, NULL),
(57, 'Bé Ma Của Anh', '125 phút', 'be-ma-cua-anh', '\"Bé Ma Của Anh\" là bộ phim điện ảnh Thái Lan ra mắt năm 2024, do đạo diễn Khomkrit Treewimol thực hiện. Phim xoay quanh Jo, một game thủ trẻ kém may mắn, thừa kế căn nhà cổ của ông nội. Ngôi nhà bị ám bởi hồn ma Anong – cô gái chủ nhà trước đây mất tích bí ẩn cách đây 80 năm. Ban đầu, Jo và Anong không hòa hợp, nhưng sau đó họ quyết định hợp tác, biến ngôi nhà thành điểm tham quan kinh dị, dần hé lộ câu chuyện và tính cách đáng yêu của Anong.', 1, 'myboo7614.jpg', 5, 'phimle', 1, 4, 0, 'y2hnc4c2ptc', 1, 1, 'My Boo', 0, '2024-11-23 15:38:50', '2024-11-23 15:47:46', '2024', 0, 'Phim Thái Lan, Hài hước, Kinh dị, Tình cảm, Khomkrit Treewimol, Bow Maylada Susri, Gee Sutthirak Subvijitra', 0, 0, '6.0'),
(58, 'Tà Chú Cấm', '122 phút', 'ta-chu-cam', '\"Tà Chú Cấm\" là bộ phim kinh dị Thái Lan ra mắt năm 2023, do Sophon Sakdaphisit đạo diễn. Phim kể về cặp vợ chồng Ning (Nittha Jirayungyurn thủ vai) và Kwin (Sukollawat Kanaros thủ vai) cùng cô con gái 7 tuổi Ing. Vì khó khăn tài chính, họ quyết định cho thuê ngôi nhà hiện tại và chuyển đến căn hộ chung cư giá rẻ hơn. Tuy nhiên, sau khi người thuê mới chuyển đến, Kwin bắt đầu có những hành vi kỳ lạ, thường biến mất vào lúc 4 giờ sáng và xuất hiện hình xăm bí ẩn trên ngực, giống như ký hiệu của một hội tà giáo. Ning nhận ra con gái mình đang gặp nguy hiểm và bắt đầu điều tra bí mật đen tối ẩn giấu trong ngôi nhà cho thuê.', 1, 'tachucam6747.jpg', 3, 'phimle', 8, 4, 0, 'O69zBsbiVsE', 1, 1, 'Home for Rent', 1, '2024-11-23 15:55:29', '2024-11-30 10:54:33', '2023', 0, 'Phim Thái Lan, Kinh dị, Tâm lý, Tà giáo, Nittha Jirayungyurn, Sukollawat Kanaros', 0, 0, '6.6'),
(59, 'Bà Đồng', '130 phút', 'ba-dong', '\"Bà Đồng\" là bộ phim kinh dị hợp tác giữa Thái Lan và Hàn Quốc, ra mắt năm 2021, do Banjong Pisanthanakun đạo diễn và Na Hong-jin sản xuất. Phim được thực hiện theo phong cách giả tài liệu, theo chân một nhóm làm phim đến vùng Isan, Thái Lan, để ghi lại cuộc sống của bà đồng Nim (Sawanee Utoomma thủ vai), người được cho là bị ám bởi linh hồn thần Bayan. Khi cháu gái của Nim, Ming (Narilya Gulmongkolpech thủ vai), bắt đầu có những biểu hiện kỳ lạ, gia đình nghi ngờ cô bị thế lực tà ác chiếm hữu. Phim khắc họa hành trình trừ tà đầy ám ảnh, khám phá sâu vào tín ngưỡng và văn hóa tâm linh của người dân Thái Lan.', 1, 'the medium7375.jpg', 3, 'phimle', 8, 4, 1, 'JzB5Vfx2ZGw', 1, 0, 'The Medium', 0, '2024-11-23 15:58:03', '2024-11-30 17:13:22', '2021', 0, 'Phim Thái Lan, Phim Hàn Quốc, Kinh dị, Siêu nhiên, Giả tài liệu, Banjong Pisanthanakun, Na Hong-jin, Sawanee Utoomma, Narilya Gulmongkolpech', 0, 0, '6.5'),
(60, 'Arcane Mùa 2', '40 phút', 'arcane-mua-2', 'Arcane tiếp tục câu chuyện về các nhân vật nổi tiếng trong League of Legends, đặc biệt là mối quan hệ giữa Vi và Jinx, cùng với cuộc chiến giữa các thành phố Piltover và Zaun. Phần 2 hứa hẹn sẽ có nhiều biến động và khám phá sâu hơn về những cuộc xung đột nội bộ của các nhân vật chính.', 1, 'arcaness29762.jpeg', 5, 'phimbo', 9, 5, 0, 'hsffPST-x1k', 9, 1, 'Arcane Season 2', 1, '2024-11-26 15:41:55', '2024-11-30 17:12:47', '2024', 0, 'Animation, Action, Adventure, Fantasy, Sci-Fi, League of Legends, Magic, Conflict, Family Drama, Rivalry, Steampunk.', 0, 0, '9.0'),
(61, 'Cuộc Đời Của Pi', '127 phút', 'cuoc-doi-cua-pi', 'Cuộc Đời Của Pi là một bộ phim phiêu lưu kỳ ảo, dựa trên tiểu thuyết cùng tên của Yann Martel. Phim kể về hành trình sống sót kỳ diệu của Pi Patel, một cậu bé người Ấn Độ, sau khi tàu của gia đình bị chìm trên đại dương. Pi phải sống sót trên một chiếc thuyền cứu sinh với một con hổ Bengal tên là Richard Parker, một con vượn, một con zebra và một con linh cẩu. Hành trình này không chỉ là câu chuyện về sự sinh tồn, mà còn là hành trình khám phá niềm tin, tôn giáo, và những giới hạn của con người khi đối mặt với nghịch cảnh.', 1, 'life of pi5460.jpg', 3, 'phimle', 1, 7, 1, 'mS3v0g_J46A', 1, 0, 'Life of Pi', 0, '2024-11-30 18:10:18', '2024-11-30 18:10:18', '2012', 0, 'hổ, sống sót, phiêu lưu, kỳ ảo, đại dương, động vật, tôn giáo, gia đình, thảm họa, hành trình, khám phá, mối quan hệ con người, niềm tin, Pi Patel', 0, 1, '7.9'),
(62, 'Nhà Tù Shawshank', '142 phút', 'nha-tu-shawshank', 'The Shawshank Redemption là một bộ phim tâm lý và hình sự, dựa trên tiểu thuyết của Stephen King. Phim kể về Andy Dufresne, một người đàn ông bị kết án oan và bị giam trong nhà tù Shawshank. Trong suốt 19 năm trong tù, Andy kết bạn với Ellis \"Red\" Redding và cùng nhau họ tìm cách vượt qua những khó khăn của cuộc sống trong tù. Phim là câu chuyện về tình bạn, hy vọng và sự tự do trong một môi trường tăm tối và vô vọng. The Shawshank Redemption nổi bật với thông điệp mạnh mẽ về sự kiên trì và niềm tin vào tương lai.', 1, 'shawshank2448.jpg', 3, 'phimle', 1, 7, 1, '6hB3S9bIaco', 1, 0, 'The Shawshank Redemption', 0, '2024-11-30 18:11:38', '2024-11-30 18:11:38', '1994', 0, 'nhà tù, sự tự do, tình bạn, hy vọng, cuộc sống trong tù, công lý, oan sai, đột phá, sự kiên trì, Stephen King, cảm động, phim hình sự, tội phạm, drama', 0, 1, '9.3');

-- --------------------------------------------------------

--
-- Table structure for table `movie_genre`
--

CREATE TABLE `movie_genre` (
  `id` int(11) NOT NULL,
  `movie_id` int(11) NOT NULL,
  `genre_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `movie_genre`
--

INSERT INTO `movie_genre` (`id`, `movie_id`, `genre_id`) VALUES
(2, 11, 3),
(5, 11, 4),
(6, 11, 2),
(10, 10, 2),
(11, 10, 4),
(12, 6, 2),
(13, 6, 7),
(14, 9, 2),
(15, 9, 4),
(16, 9, 7),
(17, 8, 2),
(20, 8, 7),
(27, 13, 2),
(28, 13, 3),
(29, 13, 7),
(31, 14, 2),
(32, 14, 7),
(37, 16, 2),
(38, 16, 7),
(50, 22, 7),
(52, 15, 2),
(53, 15, 8),
(54, 15, 9),
(55, 16, 5),
(56, 16, 9),
(57, 22, 3),
(58, 14, 9),
(59, 6, 9),
(60, 13, 9),
(61, 8, 9),
(62, 4, 9),
(63, 23, 8),
(64, 24, 2),
(65, 24, 7),
(69, 26, 2),
(70, 26, 9),
(71, 27, 8),
(80, 30, 2),
(81, 30, 5),
(85, 30, 14),
(86, 31, 3),
(87, 31, 5),
(88, 31, 12),
(89, 32, 6),
(90, 32, 14),
(91, 33, 3),
(92, 33, 8),
(93, 34, 5),
(94, 34, 9),
(95, 35, 8),
(96, 36, 8),
(97, 37, 8),
(98, 38, 8),
(99, 39, 8),
(100, 40, 3),
(101, 40, 8),
(102, 41, 5),
(103, 41, 6),
(104, 42, 5),
(105, 42, 6),
(106, 43, 2),
(107, 44, 3),
(108, 44, 6),
(109, 45, 3),
(110, 45, 12),
(111, 46, 3),
(112, 46, 5),
(113, 46, 6),
(114, 46, 12),
(115, 47, 3),
(116, 47, 15),
(117, 47, 6),
(118, 47, 16),
(120, 48, 15),
(121, 48, 16),
(122, 49, 5),
(123, 50, 5),
(124, 50, 6),
(125, 51, 2),
(126, 51, 9),
(127, 52, 2),
(128, 52, 8),
(129, 53, 2),
(130, 53, 5),
(131, 53, 7),
(132, 53, 9),
(133, 54, 2),
(134, 54, 7),
(135, 54, 9),
(136, 55, 2),
(137, 55, 7),
(138, 55, 9),
(139, 56, 2),
(140, 56, 5),
(141, 56, 7),
(142, 56, 9),
(143, 50, 19),
(144, 49, 6),
(145, 49, 19),
(146, 48, 19),
(147, 57, 5),
(148, 57, 8),
(149, 57, 19),
(150, 58, 3),
(151, 58, 8),
(152, 59, 3),
(153, 59, 8),
(154, 60, 2),
(155, 60, 7),
(156, 60, 9),
(157, 61, 3),
(158, 61, 9),
(159, 61, 17),
(160, 62, 3),
(161, 62, 18);

-- --------------------------------------------------------

--
-- Table structure for table `napthe`
--

CREATE TABLE `napthe` (
  `id` int(11) NOT NULL,
  `request_id` varchar(20) NOT NULL,
  `code` varchar(20) NOT NULL,
  `partner_id` varchar(20) NOT NULL,
  `serial` varchar(20) NOT NULL,
  `telco` varchar(20) NOT NULL,
  `command` varchar(20) NOT NULL,
  `customer_id` int(20) NOT NULL,
  `amount` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `napthe`
--

INSERT INTO `napthe` (`id`, `request_id`, `code`, `partner_id`, `serial`, `telco`, `command`, `customer_id`, `amount`) VALUES
(1, '662048295', '20000251925236', '44738308246', '823522203055335', 'VIETTEL', 'charging', 1, '10000'),
(2, '307986752', '7856473546123', '44738308246', '41763456781', 'VIETTEL', 'charging', 4, '1000000'),
(3, '265087323', '123123', '44738308246', '123123123', 'VIETTEL', 'charging', 4, '10000'),
(4, '844242817', '12341234', '44738308246', '1232345234', 'VIETTEL', 'charging', 4, '20000'),
(5, '593537438', '2345234523452345', '40357105574', '234523452345', 'VIETTEL', 'charging', 4, '50000'),
(6, '601225765', '1111111111111', '40357105574', '111111111111', 'VIETTELAUTO', 'charging', 20, '100000'),
(7, '540323756', '123312312', '40357105574', '231312312', 'VIETTEL', 'charging', 23, '10000');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `date` timestamp NULL DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `name`, `content`, `date`, `image`, `created_at`, `updated_at`, `is_read`) VALUES
(17, 'Admin', 'Hy hello mấy ae vào xem phim nha.', '2024-11-24 14:55:51', '1732460151_01gw0bst2k1bt9nz1g6k.jpg', '2024-11-14 11:45:00', '2024-11-24 07:55:51', 1),
(19, 'Hydrex', 'Ae vào coi phim vui vẻ', '2024-11-17 08:33:30', '1731832410_z6041355848241_ff5eca90c2dc62d5d96be82csad669bc60a.jpg', '2024-11-17 01:33:30', '2024-11-17 01:35:13', 1),
(20, 'Admin', 'Slide phim trên cùng của trang home là các phim mới có trailer thui hỉ, coi được trailer thoai', '2024-11-19 16:21:03', '1732033189_pngtree-megaphone-icon-on-attention-png-image_6176621.png', '2024-11-19 09:19:49', '2024-11-19 09:21:03', 0);

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_customers`
--

CREATE TABLE `tbl_customers` (
  `customer_id` int(10) UNSIGNED NOT NULL,
  `customer_name` varchar(255) NOT NULL,
  `customer_email` varchar(255) NOT NULL,
  `customer_password` varchar(255) NOT NULL,
  `customer_phone` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(3, 'Lê Nhật Huy', 'huysieuvip2005@gmail.com', NULL, '$2y$10$PxLJrURC8VZZM/JxYsRnIOmPDixLZo48.pxzo01KigwtKJIcF2G3.', 'GxfB45allG29nw9Zigyigmag5XY61oOI3WvSvbuIAH81DydTt0wFYHUAXLTr', '2024-11-07 11:27:52', '2024-11-07 11:27:52'),
(4, 'Temporary_Administrator', 'd9fJpT5q2v3U7kW8xA@gmail.com', NULL, '$2y$10$PS4tHJ78rKqJiNdtdamuI.MKnxXofdO5ylXU3hbOpzfeKJ8e2hk3m', 'yk4TXe5RsQC8VqQETwsrPFm39nnOJNHFmhgc8E74ylTiybL3GwiYy0mW9KT2', '2024-11-14 09:56:27', '2024-11-14 09:56:27');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `countries`
--
ALTER TABLE `countries`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `customer_balance`
--
ALTER TABLE `customer_balance`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `customer_buys`
--
ALTER TABLE `customer_buys`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `customer_packages`
--
ALTER TABLE `customer_packages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `episodes`
--
ALTER TABLE `episodes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `genres`
--
ALTER TABLE `genres`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `movies`
--
ALTER TABLE `movies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `movie_genre`
--
ALTER TABLE `movie_genre`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `napthe`
--
ALTER TABLE `napthe`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `tbl_customers`
--
ALTER TABLE `tbl_customers`
  ADD PRIMARY KEY (`customer_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `countries`
--
ALTER TABLE `countries`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `customer_balance`
--
ALTER TABLE `customer_balance`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `customer_buys`
--
ALTER TABLE `customer_buys`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `customer_packages`
--
ALTER TABLE `customer_packages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `episodes`
--
ALTER TABLE `episodes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=445;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `genres`
--
ALTER TABLE `genres`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `movies`
--
ALTER TABLE `movies`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=63;

--
-- AUTO_INCREMENT for table `movie_genre`
--
ALTER TABLE `movie_genre`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=162;

--
-- AUTO_INCREMENT for table `napthe`
--
ALTER TABLE `napthe`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_customers`
--
ALTER TABLE `tbl_customers`
  MODIFY `customer_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
