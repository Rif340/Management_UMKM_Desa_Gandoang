-- Schema only. QA databases start with no imported user rows.
-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 07 Jun 2026 pada 12.08
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `umkm_desa`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `bantuan`
--

CREATE TABLE `bantuan` (
  `id_kebutuhan` int(11) NOT NULL,
  `id_umkm` varchar(36) NOT NULL,
  `jenis` varchar(50) NOT NULL,
  `prioritas` enum('rendah','sedang','tinggi') NOT NULL,
  `status` enum('pending','disetujui','ditolak','dihapus') NOT NULL DEFAULT 'pending',
  `catatan` text DEFAULT NULL,
  `deskripsi` text NOT NULL,
  `tanggal_validasi` date DEFAULT NULL,
  `tanggal_pengajuan` date NOT NULL,
  `id_validator` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `bantuan`
--



--
-- Trigger `bantuan`
--
DELIMITER $$
CREATE TRIGGER `trg_bantuan_update` BEFORE UPDATE ON `bantuan` FOR EACH ROW INSERT INTO bantuan_history (
    id_kebutuhan,
    id_umkm,
    jenis,
    prioritas,
    status,
    catatan,
    deskripsi,
    tanggal_validasi,
    tanggal_pengajuan,
    id_validator,
    action_type
)
VALUES (
    OLD.id_kebutuhan,
    OLD.id_umkm,
    OLD.jenis,
    OLD.prioritas,
    OLD.status,
    OLD.catatan,
    OLD.deskripsi,
    OLD.tanggal_validasi,
    OLD.tanggal_pengajuan,
    OLD.id_validator,
    CASE
        WHEN NEW.status = 'dihapus' THEN 'SOFT_DELETE'
        ELSE 'UPDATE'
    END
)
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Struktur dari tabel `bantuan_history`
--

CREATE TABLE `bantuan_history` (
  `id_history` int(11) NOT NULL,
  `id_kebutuhan` int(11) DEFAULT NULL,
  `id_umkm` int(11) DEFAULT NULL,
  `jenis` varchar(50) DEFAULT NULL,
  `prioritas` enum('rendah','sedang','tinggi') DEFAULT NULL,
  `status` enum('pending','disetujui','ditolak','dihapus') DEFAULT NULL,
  `catatan` text DEFAULT NULL,
  `deskripsi` text DEFAULT NULL,
  `tanggal_validasi` date DEFAULT NULL,
  `tanggal_pengajuan` date DEFAULT NULL,
  `id_validator` int(11) DEFAULT NULL,
  `action_type` varchar(20) DEFAULT NULL,
  `action_time` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `bantuan_history`
--



-- --------------------------------------------------------

--
-- Struktur dari tabel `journey`
--

CREATE TABLE `journey` (
  `id_journey` int(11) NOT NULL,
  `id_umkm` varchar(36) NOT NULL,
  `foto` varchar(255) NOT NULL,
  `deskripsi` text NOT NULL,
  `tanggal` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `journey`
--



--
-- Trigger `journey`
--
DELIMITER $$
CREATE TRIGGER `trg_journey_update` BEFORE UPDATE ON `journey` FOR EACH ROW INSERT INTO journey_history (
    id_journey,
    id_umkm,
    foto,
    deskripsi,
    tanggal,
    action_type
)
VALUES (
    OLD.id_journey,
    OLD.id_umkm,
    OLD.foto,
    OLD.deskripsi,
    OLD.tanggal,
    'UPDATE'
)
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Struktur dari tabel `journey_history`
--

CREATE TABLE `journey_history` (
  `id_history` int(11) NOT NULL,
  `id_journey` int(11) DEFAULT NULL,
  `id_umkm` int(11) DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `deskripsi` text DEFAULT NULL,
  `tanggal` date DEFAULT NULL,
  `action_type` varchar(20) DEFAULT NULL,
  `action_time` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `produk`
--

CREATE TABLE `produk` (
  `id_produk` varchar(36) NOT NULL DEFAULT (uuid()),
  `id_umkm` varchar(36) NOT NULL,
  `nama_produk` varchar(100) NOT NULL,
  `status` enum('aktif','dihapus') NOT NULL DEFAULT 'aktif',
  `kategori` varchar(50) NOT NULL,
  `harga` int(11) NOT NULL,
  `deskripsi` text NOT NULL,
  `foto` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `produk`
--



--
-- Trigger `produk`
--
DELIMITER $$
CREATE TRIGGER `trg_produk_update` BEFORE UPDATE ON `produk` FOR EACH ROW BEGIN
  INSERT INTO produk_history (
    id_produk,
    id_umkm,
    nama_produk,
    kategori,
    harga,
    deskripsi,
    foto,
    action_type
  )
  VALUES (
    OLD.id_produk,
    OLD.id_umkm,
    OLD.nama_produk,
    OLD.kategori,
    OLD.harga,
    OLD.deskripsi,
    OLD.foto,
    'UPDATE'
  );
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Struktur dari tabel `produk_history`
--

CREATE TABLE `produk_history` (
  `id_history` int(11) NOT NULL,
  `id_produk` varchar(36) DEFAULT NULL,
  `id_umkm` int(11) DEFAULT NULL,
  `nama_produk` varchar(100) DEFAULT NULL,
  `kategori` varchar(50) DEFAULT NULL,
  `harga` int(11) DEFAULT NULL,
  `deskripsi` text DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `action_type` varchar(20) DEFAULT NULL,
  `action_time` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `produk_history`
--



-- --------------------------------------------------------

--
-- Struktur dari tabel `profile`
--

CREATE TABLE `profile` (
  `id_profile` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `nik` text NOT NULL,
  `no_hp` text NOT NULL,
  `no_kk` text NOT NULL,
  `foto_ktp` varchar(255) DEFAULT NULL,
  `foto_kk` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `profile`
--



--
-- Trigger `profile`
--
DELIMITER $$
CREATE TRIGGER `trg_profile_update` BEFORE UPDATE ON `profile` FOR EACH ROW INSERT INTO profile_history (
    id_profile,
    id_user,
    nik,
    no_hp,
    no_kk,
    foto_ktp,
    foto_kk,
    action_type
)
VALUES (
    OLD.id_profile,
    OLD.id_user,
    OLD.nik,
    OLD.no_hp,
    OLD.no_kk,
    OLD.foto_ktp,
    OLD.foto_kk,
    'UPDATE'
)
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Struktur dari tabel `profile_history`
--

CREATE TABLE `profile_history` (
  `id_history` int(11) NOT NULL,
  `id_profile` int(11) DEFAULT NULL,
  `id_user` int(11) DEFAULT NULL,
  `nik` text DEFAULT NULL,
  `no_hp` text DEFAULT NULL,
  `no_kk` text DEFAULT NULL,
  `foto_ktp` varchar(255) DEFAULT NULL,
  `foto_kk` varchar(255) DEFAULT NULL,
  `action_type` varchar(20) DEFAULT NULL,
  `action_time` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `umkm`
--

CREATE TABLE `umkm` (
  `id_umkm` varchar(36) NOT NULL DEFAULT (uuid()),
  `nama_umkm` varchar(100) NOT NULL,
  `jenis_usaha` varchar(100) NOT NULL DEFAULT '',
  `id_user` int(11) NOT NULL,
  `id_validator` int(11) NOT NULL,
  `alamat` text NOT NULL,
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL,
  `status` enum('pending','aktif','nonaktif') NOT NULL DEFAULT 'pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `umkm`
--



--
-- Trigger `umkm`
--
DELIMITER $$
CREATE TRIGGER `trg_umkm_update` BEFORE UPDATE ON `umkm` FOR EACH ROW INSERT INTO umkm_history (
    id_umkm,
    nama_umkm,
    jenis_usaha,
    id_user,
    id_validator,
    alamat,
    status,
    action_type
)
VALUES (
    OLD.id_umkm,
    OLD.nama_umkm,
    OLD.jenis_usaha,
    OLD.id_user,
    OLD.id_validator,
    OLD.alamat,
    OLD.status,
    CASE
        WHEN NEW.status = 'nonaktif' THEN 'SOFT_DELETE'
        ELSE 'UPDATE'
    END
)
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Struktur dari tabel `umkm_history`
--

CREATE TABLE `umkm_history` (
  `id_history` int(11) NOT NULL,
  `id_umkm` int(11) DEFAULT NULL,
  `nama_umkm` varchar(100) DEFAULT NULL,
  `jenis_usaha` varchar(100) DEFAULT NULL,
  `id_user` int(11) DEFAULT NULL,
  `id_validator` int(11) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `latitude` varchar(50) DEFAULT NULL,
  `longitude` varchar(50) DEFAULT NULL,
  `status` enum('pending','aktif','nonaktif') DEFAULT NULL,
  `action_type` varchar(20) DEFAULT NULL,
  `action_time` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `umkm_history`
--



-- --------------------------------------------------------

--
-- Struktur dari tabel `user`
--

CREATE TABLE `user` (
  `id_user` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(100) NOT NULL,
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif',
  `role` enum('umkm','admin') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `user`
--



--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `bantuan`
--
ALTER TABLE `bantuan`
  ADD PRIMARY KEY (`id_kebutuhan`),
  ADD KEY `fk_bantuan_validator` (`id_validator`),
  ADD KEY `bantuan_ibfk_2` (`id_umkm`);

--
-- Indeks untuk tabel `bantuan_history`
--
ALTER TABLE `bantuan_history`
  ADD PRIMARY KEY (`id_history`);

--
-- Indeks untuk tabel `journey`
--
ALTER TABLE `journey`
  ADD PRIMARY KEY (`id_journey`);

--
-- Indeks untuk tabel `journey_history`
--
ALTER TABLE `journey_history`
  ADD PRIMARY KEY (`id_history`);

--
-- Indeks untuk tabel `produk`
--
ALTER TABLE `produk`
  ADD PRIMARY KEY (`id_produk`),
  ADD KEY `produk_ibfk_1` (`id_umkm`);

--
-- Indeks untuk tabel `produk_history`
--
ALTER TABLE `produk_history`
  ADD PRIMARY KEY (`id_history`);

--
-- Indeks untuk tabel `profile`
--
ALTER TABLE `profile`
  ADD PRIMARY KEY (`id_profile`),
  ADD KEY `id_user` (`id_user`);

--
-- Indeks untuk tabel `profile_history`
--
ALTER TABLE `profile_history`
  ADD PRIMARY KEY (`id_history`);

--
-- Indeks untuk tabel `umkm`
--
ALTER TABLE `umkm`
  ADD PRIMARY KEY (`id_umkm`),
  ADD KEY `id_user` (`id_user`,`id_validator`);

--
-- Indeks untuk tabel `umkm_history`
--
ALTER TABLE `umkm_history`
  ADD PRIMARY KEY (`id_history`);

--
-- Indeks untuk tabel `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `bantuan`
--
ALTER TABLE `bantuan`
  MODIFY `id_kebutuhan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT untuk tabel `bantuan_history`
--
ALTER TABLE `bantuan_history`
  MODIFY `id_history` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT untuk tabel `journey`
--
ALTER TABLE `journey`
  MODIFY `id_journey` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT untuk tabel `journey_history`
--
ALTER TABLE `journey_history`
  MODIFY `id_history` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `produk_history`
--
ALTER TABLE `produk_history`
  MODIFY `id_history` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT untuk tabel `profile`
--
ALTER TABLE `profile`
  MODIFY `id_profile` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT untuk tabel `profile_history`
--
ALTER TABLE `profile_history`
  MODIFY `id_history` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `umkm_history`
--
ALTER TABLE `umkm_history`
  MODIFY `id_history` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT untuk tabel `user`
--
ALTER TABLE `user`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `bantuan`
--
ALTER TABLE `bantuan`
  ADD CONSTRAINT `bantuan_ibfk_2` FOREIGN KEY (`id_umkm`) REFERENCES `umkm` (`id_umkm`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_bantuan_validator` FOREIGN KEY (`id_validator`) REFERENCES `user` (`id_user`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `produk`
--
ALTER TABLE `produk`
  ADD CONSTRAINT `produk_ibfk_1` FOREIGN KEY (`id_umkm`) REFERENCES `umkm` (`id_umkm`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `profile`
--
ALTER TABLE `profile`
  ADD CONSTRAINT `profile_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `user` (`id_user`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
