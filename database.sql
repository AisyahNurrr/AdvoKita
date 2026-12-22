/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.11.16-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: advokita
-- ------------------------------------------------------
-- Server version	10.11.16-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `berkas_kasus`
--

DROP TABLE IF EXISTS `berkas_kasus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `berkas_kasus` (
  `id_berkas` varchar(10) NOT NULL,
  `id_kasus` varchar(10) DEFAULT NULL,
  `nama_dokumen` varchar(80) DEFAULT NULL,
  `jenis_dokumen` varchar(40) DEFAULT NULL,
  `link_file` varchar(255) DEFAULT NULL,
  `tgl_upload` datetime DEFAULT NULL,
  PRIMARY KEY (`id_berkas`),
  KEY `id_kasus` (`id_kasus`),
  CONSTRAINT `berkas_kasus_ibfk_1` FOREIGN KEY (`id_kasus`) REFERENCES `kasus` (`id_kasus`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `berkas_kasus`
--

LOCK TABLES `berkas_kasus` WRITE;
/*!40000 ALTER TABLE `berkas_kasus` DISABLE KEYS */;
/*!40000 ALTER TABLE `berkas_kasus` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dokumen_ekonomi`
--

DROP TABLE IF EXISTS `dokumen_ekonomi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `dokumen_ekonomi` (
  `id_dokumen` varchar(10) NOT NULL,
  `id_klien` varchar(10) DEFAULT NULL,
  `jenis_dokumen` varchar(40) DEFAULT NULL,
  `nomor_dokumen` varchar(50) DEFAULT NULL,
  `tgl_terbit` date DEFAULT NULL,
  `status_verifikasi` enum('Pending','Valid','Ditolak') DEFAULT NULL,
  PRIMARY KEY (`id_dokumen`),
  KEY `id_klien` (`id_klien`),
  CONSTRAINT `dokumen_ekonomi_ibfk_1` FOREIGN KEY (`id_klien`) REFERENCES `klien` (`id_klien`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dokumen_ekonomi`
--

LOCK TABLES `dokumen_ekonomi` WRITE;
/*!40000 ALTER TABLE `dokumen_ekonomi` DISABLE KEYS */;
/*!40000 ALTER TABLE `dokumen_ekonomi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `feedback_klien`
--

DROP TABLE IF EXISTS `feedback_klien`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `feedback_klien` (
  `id_feedback` varchar(10) NOT NULL,
  `id_kasus` varchar(10) DEFAULT NULL,
  `skor_kepuasan` tinyint(3) unsigned DEFAULT NULL,
  `catatan_ulasan` text DEFAULT NULL,
  `tgl_feedback` date DEFAULT NULL,
  PRIMARY KEY (`id_feedback`),
  KEY `id_kasus` (`id_kasus`),
  CONSTRAINT `feedback_klien_ibfk_1` FOREIGN KEY (`id_kasus`) REFERENCES `kasus` (`id_kasus`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feedback_klien`
--

LOCK TABLES `feedback_klien` WRITE;
/*!40000 ALTER TABLE `feedback_klien` DISABLE KEYS */;
/*!40000 ALTER TABLE `feedback_klien` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jadwal_sidang`
--

DROP TABLE IF EXISTS `jadwal_sidang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `jadwal_sidang` (
  `id_sidang` varchar(10) NOT NULL,
  `id_kasus` varchar(10) DEFAULT NULL,
  `tgl_sidang` date DEFAULT NULL,
  `waktu_sidang` time DEFAULT NULL,
  `nama_pengadilan` varchar(80) DEFAULT NULL,
  `nomor_ruang` varchar(25) DEFAULT NULL,
  `catatan_hasil` text DEFAULT NULL,
  PRIMARY KEY (`id_sidang`),
  KEY `id_kasus` (`id_kasus`),
  CONSTRAINT `jadwal_sidang_ibfk_1` FOREIGN KEY (`id_kasus`) REFERENCES `kasus` (`id_kasus`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jadwal_sidang`
--

LOCK TABLES `jadwal_sidang` WRITE;
/*!40000 ALTER TABLE `jadwal_sidang` DISABLE KEYS */;
/*!40000 ALTER TABLE `jadwal_sidang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kasus`
--

DROP TABLE IF EXISTS `kasus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `kasus` (
  `id_kasus` varchar(10) NOT NULL,
  `id_organisasi` varchar(10) DEFAULT NULL,
  `id_klien` varchar(10) DEFAULT NULL,
  `jenis_perkara` varchar(50) DEFAULT NULL,
  `status` enum('pemberkasan','sidang','selesai') DEFAULT NULL,
  `tgl_masuk` date DEFAULT NULL,
  `kategori_kasus` enum('litigasi','non-litigasi') DEFAULT NULL,
  `tgl_selesai` date DEFAULT NULL,
  PRIMARY KEY (`id_kasus`),
  KEY `id_organisasi` (`id_organisasi`),
  KEY `id_klien` (`id_klien`),
  CONSTRAINT `kasus_ibfk_1` FOREIGN KEY (`id_organisasi`) REFERENCES `organisasi_bh` (`id_organisasi`),
  CONSTRAINT `kasus_ibfk_2` FOREIGN KEY (`id_klien`) REFERENCES `klien` (`id_klien`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kasus`
--

LOCK TABLES `kasus` WRITE;
/*!40000 ALTER TABLE `kasus` DISABLE KEYS */;
/*!40000 ALTER TABLE `kasus` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `klien`
--

DROP TABLE IF EXISTS `klien`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `klien` (
  `id_klien` varchar(10) NOT NULL,
  `nama` varchar(80) DEFAULT NULL,
  `NIK` char(16) DEFAULT NULL,
  `alamat` varchar(255) DEFAULT NULL,
  `no_telp` varchar(14) DEFAULT NULL,
  `id_wilayah` varchar(10) DEFAULT NULL,
  `email` varchar(60) DEFAULT NULL,
  `jenis_kelamin` enum('L','P') DEFAULT NULL,
  PRIMARY KEY (`id_klien`),
  KEY `id_wilayah` (`id_wilayah`),
  CONSTRAINT `klien_ibfk_1` FOREIGN KEY (`id_wilayah`) REFERENCES `wilayah` (`id_wilayah`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `klien`
--

LOCK TABLES `klien` WRITE;
/*!40000 ALTER TABLE `klien` DISABLE KEYS */;
/*!40000 ALTER TABLE `klien` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `organisasi_bh`
--

DROP TABLE IF EXISTS `organisasi_bh`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `organisasi_bh` (
  `id_organisasi` varchar(10) NOT NULL,
  `nama` varchar(80) DEFAULT NULL,
  `alamat` varchar(255) DEFAULT NULL,
  `id_wilayah` varchar(10) DEFAULT NULL,
  `status_akreditasi` enum('A','B','C') DEFAULT NULL,
  `no_telp` varchar(14) DEFAULT NULL,
  `email` varchar(60) DEFAULT NULL,
  PRIMARY KEY (`id_organisasi`),
  KEY `id_wilayah` (`id_wilayah`),
  CONSTRAINT `organisasi_bh_ibfk_1` FOREIGN KEY (`id_wilayah`) REFERENCES `wilayah` (`id_wilayah`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `organisasi_bh`
--

LOCK TABLES `organisasi_bh` WRITE;
/*!40000 ALTER TABLE `organisasi_bh` DISABLE KEYS */;
/*!40000 ALTER TABLE `organisasi_bh` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pembiayaan`
--

DROP TABLE IF EXISTS `pembiayaan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pembiayaan` (
  `id_pembiayaan` varchar(10) NOT NULL,
  `id_kasus` varchar(10) DEFAULT NULL,
  `sumber_dana` varchar(50) DEFAULT NULL,
  `jumlah` int(10) unsigned DEFAULT NULL,
  `status_bayar` enum('lunas','menunggu') DEFAULT NULL,
  `tgl_bayar` date DEFAULT NULL,
  PRIMARY KEY (`id_pembiayaan`),
  KEY `id_kasus` (`id_kasus`),
  CONSTRAINT `pembiayaan_ibfk_1` FOREIGN KEY (`id_kasus`) REFERENCES `kasus` (`id_kasus`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pembiayaan`
--

LOCK TABLES `pembiayaan` WRITE;
/*!40000 ALTER TABLE `pembiayaan` DISABLE KEYS */;
/*!40000 ALTER TABLE `pembiayaan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pengacara`
--

DROP TABLE IF EXISTS `pengacara`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pengacara` (
  `id_pengacara` varchar(10) NOT NULL,
  `nama` varchar(60) DEFAULT NULL,
  `nomor_izin` varchar(50) DEFAULT NULL,
  `no_telp` varchar(14) DEFAULT NULL,
  `id_organisasi` varchar(10) DEFAULT NULL,
  `spesialisasi` enum('perdata','pidana') DEFAULT NULL,
  `status_anggota` enum('aktif','non-aktif','cuti') DEFAULT NULL,
  `status_kerja` enum('tetap','relawan') DEFAULT NULL,
  `email` varchar(60) DEFAULT NULL,
  `jenis_kelamin` enum('l','p') DEFAULT NULL,
  PRIMARY KEY (`id_pengacara`),
  KEY `id_organisasi` (`id_organisasi`),
  CONSTRAINT `pengacara_ibfk_1` FOREIGN KEY (`id_organisasi`) REFERENCES `organisasi_bh` (`id_organisasi`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pengacara`
--

LOCK TABLES `pengacara` WRITE;
/*!40000 ALTER TABLE `pengacara` DISABLE KEYS */;
/*!40000 ALTER TABLE `pengacara` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tim_pengacara`
--

DROP TABLE IF EXISTS `tim_pengacara`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `tim_pengacara` (
  `id_tim` varchar(10) NOT NULL,
  `id_kasus` varchar(10) DEFAULT NULL,
  `id_pengacara` varchar(10) DEFAULT NULL,
  `peran_tim` enum('ketua','anggota','tunggal') DEFAULT NULL,
  `tgl_gabung` date DEFAULT NULL,
  PRIMARY KEY (`id_tim`),
  KEY `id_kasus` (`id_kasus`),
  KEY `id_pengacara` (`id_pengacara`),
  CONSTRAINT `tim_pengacara_ibfk_1` FOREIGN KEY (`id_kasus`) REFERENCES `kasus` (`id_kasus`),
  CONSTRAINT `tim_pengacara_ibfk_2` FOREIGN KEY (`id_pengacara`) REFERENCES `pengacara` (`id_pengacara`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tim_pengacara`
--

LOCK TABLES `tim_pengacara` WRITE;
/*!40000 ALTER TABLE `tim_pengacara` DISABLE KEYS */;
/*!40000 ALTER TABLE `tim_pengacara` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wilayah`
--

DROP TABLE IF EXISTS `wilayah`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wilayah` (
  `id_wilayah` varchar(10) NOT NULL,
  `nama_kecamatan` varchar(40) DEFAULT NULL,
  `nama_kabupaten` varchar(40) DEFAULT NULL,
  `nama_provinsi` varchar(35) DEFAULT NULL,
  PRIMARY KEY (`id_wilayah`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wilayah`
--

LOCK TABLES `wilayah` WRITE;
/*!40000 ALTER TABLE `wilayah` DISABLE KEYS */;
/*!40000 ALTER TABLE `wilayah` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-22 15:12:34
