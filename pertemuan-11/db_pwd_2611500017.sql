-- Basis data: `db_pwd_2611500017`

CREATE DATABASE IF NOT EXISTS `db_pwd_2611500017`
  DEFAULT CHARACTER SET utf8mb4
  COLLATE utf8mb4_0900_ai_ci;
USE `db_pwd_2611500017`;

CREATE TABLE IF NOT EXISTS `tbl_kontak_2611500017` (
  `id` int NOT NULL,
  `nama` varchar(50) NOT NULL,
  `email` varchar(255) NOT NULL,
  `semester` tinyint NOT NULL,
  `tanggal` date NOT NULL,
  `jenis_pesan` varchar(20) NOT NULL,
  `minat` varchar(50) NOT NULL,
  `prodi` varchar(2) NOT NULL,
  `pesan` varchar(300) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO `tbl_kontak_2611500017`
(`id`, `nama`, `email`, `semester`, `tanggal`, `jenis_pesan`, `minat`, `prodi`, `pesan`) VALUES
(1, 'Farel Dwi Atma', 'farel@example.com', 2, '2026-11-26', 'saran', 'HTML, CSS', 'TI', 'Belajar PHP dan MySQL secara teratur.'),
(2, 'Andi', 'andi@example.com', 2, '2026-11-26', 'pertanyaan', 'HTML, CSS', 'TI', 'Saya ingin belajar pemrograman web.');

ALTER TABLE `tbl_kontak_2611500017`
  ADD PRIMARY KEY (`id`);

ALTER TABLE `tbl_kontak_2611500017`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
