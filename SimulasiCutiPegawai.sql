-- phpMyAdmin SQL Dump
-- version 4.8.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Waktu pembuatan: 14 Agu 2025 pada 19.57
-- Versi server: 10.1.36-MariaDB
-- Versi PHP: 7.0.32

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `SimulasiCutiPegawai`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `T_Cuti`
--

CREATE TABLE `T_Cuti` (
  `ID_Cuti` int(11) NOT NULL,
  `NIP` varchar(20) DEFAULT NULL,
  `Tanggal_Cuti` date DEFAULT NULL,
  `Durasi` int(11) DEFAULT NULL,
  `Keterangan` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `T_Cuti`
--

INSERT INTO `T_Cuti` (`ID_Cuti`, `NIP`, `Tanggal_Cuti`, `Durasi`, `Keterangan`) VALUES
(1, '123456789', '2023-01-10', 3, 'Cuti Sakit'),
(2, '987654321', '2023-01-15', 5, 'Cuti Keluarga'),
(3, '456789123', '2023-01-20', 2, 'Cuti Pribadi'),
(4, '321654987', '2023-01-25', 1, 'Cuti Tahunan');

-- --------------------------------------------------------

--
-- Struktur dari tabel `T_Lembur`
--

CREATE TABLE `T_Lembur` (
  `ID_Lembur` int(11) NOT NULL,
  `NIP` varchar(20) DEFAULT NULL,
  `Tanggal_Lembur` date DEFAULT NULL,
  `Jam_Lembur` int(11) DEFAULT NULL,
  `Keterangan` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `T_Lembur`
--

INSERT INTO `T_Lembur` (`ID_Lembur`, `NIP`, `Tanggal_Lembur`, `Jam_Lembur`, `Keterangan`) VALUES
(1, '123456789', '2023-01-05', 4, 'Proyek Khusus'),
(2, '987654321', '2023-01-12', 3, 'Penyelesaian Laporan'),
(3, '456789123', '2023-01-18', 2, 'Meeting dengan Klien'),
(4, '321654987', '2023-01-22', 5, 'Pekerjaan Mendesak');

-- --------------------------------------------------------

--
-- Struktur dari tabel `T_Pegawai`
--

CREATE TABLE `T_Pegawai` (
  `NIP` varchar(20) NOT NULL,
  `Nama` varchar(100) DEFAULT NULL,
  `Jabatan` varchar(50) DEFAULT NULL,
  `Tanggal_Masuk` date DEFAULT NULL,
  `Gaji` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `T_Pegawai`
--

INSERT INTO `T_Pegawai` (`NIP`, `Nama`, `Jabatan`, `Tanggal_Masuk`, `Gaji`) VALUES
('123456789', 'Budi Santoso', 'Manager', '2020-01-15', '10000000.00'),
('321654987', 'Dewi Lestari', 'Supervisor', '2019-07-25', '8000000.00'),
('456789123', 'Andi Wijaya', 'Staff', '2022-05-20', '6000000.00'),
('987654321', 'Siti Aminah', 'Staff', '2021-03-10', '5000000.00');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `T_Cuti`
--
ALTER TABLE `T_Cuti`
  ADD PRIMARY KEY (`ID_Cuti`),
  ADD KEY `NIP` (`NIP`);

--
-- Indeks untuk tabel `T_Lembur`
--
ALTER TABLE `T_Lembur`
  ADD PRIMARY KEY (`ID_Lembur`),
  ADD KEY `NIP` (`NIP`);

--
-- Indeks untuk tabel `T_Pegawai`
--
ALTER TABLE `T_Pegawai`
  ADD PRIMARY KEY (`NIP`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `T_Cuti`
--
ALTER TABLE `T_Cuti`
  MODIFY `ID_Cuti` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `T_Lembur`
--
ALTER TABLE `T_Lembur`
  MODIFY `ID_Lembur` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `T_Cuti`
--
ALTER TABLE `T_Cuti`
  ADD CONSTRAINT `t_cuti_ibfk_1` FOREIGN KEY (`NIP`) REFERENCES `T_Pegawai` (`NIP`);

--
-- Ketidakleluasaan untuk tabel `T_Lembur`
--
ALTER TABLE `T_Lembur`
  ADD CONSTRAINT `t_lembur_ibfk_1` FOREIGN KEY (`NIP`) REFERENCES `T_Pegawai` (`NIP`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
