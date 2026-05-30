-- phpMyAdmin SQL Dump
-- version 4.9.0.1
-- https://www.phpmyadmin.net/
--
-- Host: sql309.infinityfree.com
-- Generation Time: May 29, 2026 at 02:04 AM
-- Server version: 11.4.11-MariaDB
-- PHP Version: 7.2.22

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `if0_41931655_db_baznas`
--

-- --------------------------------------------------------

--
-- Table structure for table `anggota_kelompok`
--

CREATE TABLE `anggota_kelompok` (
  `id` int(11) NOT NULL,
  `pengajuan_id` int(11) DEFAULT NULL,
  `nama_anggota` varchar(100) DEFAULT NULL,
  `nik_anggota` varchar(20) DEFAULT NULL,
  `no_telp_utama` varchar(20) DEFAULT NULL,
  `gender` enum('Laki-laki','Perempuan') DEFAULT NULL,
  `jumlah_tanggungan` int(11) DEFAULT 0,
  `foto_ktp` varchar(255) DEFAULT NULL,
  `dokumen_kk` varchar(255) DEFAULT NULL,
  `foto_usaha` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `anggota_kelompok`
--

INSERT INTO `anggota_kelompok` (`id`, `pengajuan_id`, `nama_anggota`, `nik_anggota`, `no_telp_utama`, `gender`, `jumlah_tanggungan`, `foto_ktp`, `dokumen_kk`, `foto_usaha`) VALUES
(1, 1, 'Budi Santoso', '3201010101810001', '081234567890', 'Laki-laki', 2, NULL, NULL, NULL),
(2, 1, 'Siti Aminah', '3201010101820002', '082345678901', 'Perempuan', 3, NULL, NULL, NULL),
(3, 1, 'Rahmat Hidayat', '3201010101830003', '083456789012', 'Laki-laki', 1, NULL, NULL, NULL),
(4, 2, 'Rina Wulandari', '3201020101820001', '086789012345', 'Perempuan', 3, NULL, NULL, NULL),
(5, 2, 'Hendra Kusuma', '3201020101810002', '087890123456', 'Laki-laki', 2, NULL, NULL, NULL),
(6, 2, 'Nuraini', '3201020101830003', '088901234567', 'Perempuan', 1, NULL, NULL, NULL),
(7, 3, 'Wahyu Saputra', '3201030101810001', '082234567890', 'Laki-laki', 4, NULL, NULL, NULL),
(8, 3, 'Lia Andriani', '3201030101820002', '083345678901', 'Perempuan', 2, NULL, NULL, NULL),
(9, 3, 'Mulyadi', '3201030101830003', '084456789012', 'Laki-laki', 3, NULL, NULL, NULL),
(10, 4, 'Dika', '1234567890123456', '081234567890', 'Laki-laki', 2, '1779460175_ktp1_ktp.png', '1779460175_kk1_images (5).jpg', '1779460175_usaha1_images.jpg'),
(11, 4, 'Rara', '0987654321123456', '0987654321', 'Perempuan', 3, '1779460175_ktp2_ktp.png', '1779460175_kk2_images (5).jpg', '1779460175_usaha2_images.jpg'),
(12, 4, 'Tia', '1029384756564738', '0864213579', 'Perempuan', 1, '1779460175_ktp3_ktp.png', '1779460175_kk3_images (5).jpg', '1779460175_usaha3_images.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `pengajuan`
--

CREATE TABLE `pengajuan` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `nama_kelompok` varchar(150) DEFAULT NULL,
  `usaha` text DEFAULT NULL,
  `nominal` decimal(15,2) DEFAULT NULL,
  `lama_cicilan` int(11) DEFAULT NULL,
  `jumlah_anggota` int(11) DEFAULT NULL,
  `status` enum('pending','survey','disetujui','ditolak','diterima') DEFAULT 'pending',
  `catatan_survey` text DEFAULT NULL,
  `foto_survey` varchar(255) DEFAULT NULL,
  `tgl_survey` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pengajuan`
--

INSERT INTO `pengajuan` (`id`, `user_id`, `nama_kelompok`, `usaha`, `nominal`, `lama_cicilan`, `jumlah_anggota`, `status`, `catatan_survey`, `foto_survey`, `tgl_survey`) VALUES
(1, 2, 'Kelompok Maju Bersama', 'Usaha dagang sembako dan kebutuhan rumah tangga sehari-hari di pasar lokal', '5000000.00', 6, 3, 'disetujui', 'Usaha sudah berjalan 2 tahun, lokasi strategis di pasar tradisional. Layak disetujui.', NULL, '2026-04-10 10:30:00'),
(2, 2, 'Kelompok Berkah Mandiri', 'Produksi kerajinan tangan dari bahan daur ulang untuk dijual secara online dan offline', '3500000.00', 12, 3, 'ditolak', NULL, NULL, NULL),
(3, 2, 'Kelompok Sejahtera Jaya', 'Warung makan dan katering untuk acara warga, sekolah, dan kantor', '7000000.00', 8, 3, 'disetujui', NULL, NULL, NULL),
(4, 2, 'UMKM', 'Pedagang kaki lima', '2999999.00', 12, 3, 'disetujui', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role` enum('admin','nasabah') DEFAULT 'nasabah'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `nama`, `username`, `password`, `role`) VALUES
(1, 'Administrator BAZNAS', 'admin', '$2y$12$t09H9r782uLjWru/FdEYweCeKc8pmwGYkzt0CRhVGQ3JJ6j6mFjAa', 'admin'),
(2, 'Nasabah', 'nasabah', '$2y$12$E3qE/lYBpGNQuhd7iz/PbuNgvgMACkgJPJanKGgTDJp6V1I9jlZRC', 'nasabah');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `anggota_kelompok`
--
ALTER TABLE `anggota_kelompok`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_pengajuan_id` (`pengajuan_id`);

--
-- Indexes for table `pengajuan`
--
ALTER TABLE `pengajuan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_status` (`status`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `anggota_kelompok`
--
ALTER TABLE `anggota_kelompok`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `pengajuan`
--
ALTER TABLE `pengajuan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `anggota_kelompok`
--
ALTER TABLE `anggota_kelompok`
  ADD CONSTRAINT `fk_anggota_pengajuan` FOREIGN KEY (`pengajuan_id`) REFERENCES `pengajuan` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `pengajuan`
--
ALTER TABLE `pengajuan`
  ADD CONSTRAINT `fk_pengajuan_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
