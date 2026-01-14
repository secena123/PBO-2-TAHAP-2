-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 14 Jan 2026 pada 17.34
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_perkantoran`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `barang`
--

CREATE TABLE `barang` (
  `id` varchar(20) NOT NULL,
  `kode` varchar(20) DEFAULT NULL,
  `nama` varchar(60) DEFAULT NULL,
  `keterangan` varchar(2000) DEFAULT NULL,
  `stok_awal` varchar(20) DEFAULT NULL,
  `stok` varchar(20) DEFAULT NULL,
  `satuan_id` varchar(20) DEFAULT NULL,
  `rekomendasi` varchar(20) DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL,
  `admin_view` varchar(20) DEFAULT NULL,
  `staf_view` varchar(20) DEFAULT NULL,
  `tanggal_update` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `barang`
--

INSERT INTO `barang` (`id`, `kode`, `nama`, `keterangan`, `stok_awal`, `stok`, `satuan_id`, `rekomendasi`, `status`, `admin_view`, `staf_view`, `tanggal_update`) VALUES
('B01', 'ATK001', 'Kertas HVS A4 80gr', 'Kertas printer standar', '100', '85', 'S03', 'Ya', 'Aktif', 'Y', 'Y', '2026-01-10'),
('B02', 'ATK002', 'Pulpen Pilot Hitam', 'Alat tulis kantor', '50', '42', 'S01', 'Ya', 'Aktif', 'Y', 'Y', '2026-01-12'),
('B03', 'ELK001', 'Baterai AA', 'Baterai untuk mouse/remote', '20', '15', 'S02', 'Tidak', 'Aktif', 'Y', 'N', '2026-01-14');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pesanan`
--

CREATE TABLE `pesanan` (
  `id` varchar(20) NOT NULL,
  `marketing_id` varchar(20) DEFAULT NULL,
  `staf_id` varchar(20) DEFAULT NULL,
  `barang_id` varchar(20) DEFAULT NULL,
  `permintaan` varchar(20) DEFAULT NULL,
  `pengiriman` varchar(20) DEFAULT NULL,
  `tanggal_minta` varchar(50) DEFAULT NULL,
  `tanggal_kirim` varchar(50) DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL,
  `rekomendasi` varchar(20) DEFAULT NULL,
  `status_rekomendasi` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `pesanan`
--

INSERT INTO `pesanan` (`id`, `marketing_id`, `staf_id`, `barang_id`, `permintaan`, `pengiriman`, `tanggal_minta`, `tanggal_kirim`, `status`, `rekomendasi`, `status_rekomendasi`) VALUES
('P01', 'MKT01', 'STF05', 'B01', '5', '5', '2026-01-13', '2026-01-14', 'Selesai', 'Ya', 'Disetujui'),
('P02', 'MKT01', 'STF02', 'B02', '2', '0', '2026-01-15', '-', 'Pending', 'Ya', 'Menunggu'),
('P03', 'MKT02', 'STF08', 'B03', '1', '1', '2026-01-14', '2026-01-15', 'Selesai', 'Tidak', '-');

-- --------------------------------------------------------

--
-- Struktur dari tabel `riwayat`
--

CREATE TABLE `riwayat` (
  `id` varchar(20) NOT NULL,
  `user_id` varchar(20) DEFAULT NULL,
  `barang_id` varchar(20) DEFAULT NULL,
  `jenis` varchar(20) DEFAULT NULL,
  `qty` varchar(20) DEFAULT NULL,
  `keterangan` varchar(2000) DEFAULT NULL,
  `tanggal` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `riwayat`
--

INSERT INTO `riwayat` (`id`, `user_id`, `barang_id`, `jenis`, `qty`, `keterangan`, `tanggal`) VALUES
('R01', 'ADM01', 'B01', 'Masuk', '100', 'Stok awal gudang', '2026-01-01'),
('R02', 'STF05', 'B01', 'Keluar', '5', 'Pengambilan untuk laporan bulanan', '2026-01-14'),
('R03', 'STF08', 'B03', 'Keluar', '1', 'Ganti baterai mouse divisi IT', '2026-01-15');

-- --------------------------------------------------------

--
-- Struktur dari tabel `satuan`
--

CREATE TABLE `satuan` (
  `id` varchar(20) NOT NULL,
  `kode` varchar(20) DEFAULT NULL,
  `nama` varchar(60) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `satuan`
--

INSERT INTO `satuan` (`id`, `kode`, `nama`) VALUES
('S01', 'PCS', 'Pieces'),
('S02', 'BOX', 'Kotak'),
('S03', 'RIM', 'Rim');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `barang`
--
ALTER TABLE `barang`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `pesanan`
--
ALTER TABLE `pesanan`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `riwayat`
--
ALTER TABLE `riwayat`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `satuan`
--
ALTER TABLE `satuan`
  ADD PRIMARY KEY (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
