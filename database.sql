-- Database: perpustakaan
-- Aplikasi Perpustakaan ORM

-- Buat database jika belum ada
CREATE DATABASE IF NOT EXISTS `perpustakaan`;
USE `perpustakaan`;

-- Table: kategori
DROP TABLE IF EXISTS `buku`;
DROP TABLE IF EXISTS `kategori`;

CREATE TABLE `kategori` (
  `id` int(11) NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `nama` varchar(100) NOT NULL,
  `deskripsi` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table: buku
CREATE TABLE `buku` (
  `id` int(11) NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `judul` varchar(200) NOT NULL,
  `penulis` varchar(150) NOT NULL,
  `penerbit` varchar(150) NOT NULL,
  `isbn` varchar(20),
  `kategori_id` int(11) NOT NULL,
  `tahun_terbit` int(4),
  `stok` int(11) NOT NULL DEFAULT 0,
  `deskripsi` longtext,
  `tanggal_tambah` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  KEY `kategori_id` (`kategori_id`),
  CONSTRAINT `buku_ibfk_1` FOREIGN KEY (`kategori_id`) REFERENCES `kategori` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert data kategori sample
INSERT INTO `kategori` (`nama`, `deskripsi`) VALUES 
('Pemrograman', 'Buku tentang programming dan development'),
('Fiksi', 'Novel dan cerita fiksi'),
('Sains', 'Buku sains dan pengetahuan alam'),
('Sejarah', 'Buku tentang sejarah dan budaya'),
('Bisnis', 'Buku tentang bisnis dan entrepreneurship'),
('Referensi', 'Kamus, ensiklopedia, dan referensi lainnya');

-- Insert data buku sample
INSERT INTO `buku` (`judul`, `penulis`, `penerbit`, `isbn`, `kategori_id`, `tahun_terbit`, `stok`, `deskripsi`) VALUES 
('Clean Code', 'Robert C. Martin', 'Prentice Hall', '978-0132350884', 1, 2008, 15, 'Panduan menulis kode yang bersih, terstruktur, dan mudah dipahami.'),
('The Pragmatic Programmer', 'David Thomas, Andrew Hunt', 'Addison-Wesley', '978-0135957059', 1, 2019, 12, 'Panduan praktis untuk menjadi programmer yang efektif dan produktif.'),
('Harry Potter and the Philosopher\'s Stone', 'J.K. Rowling', 'Bloomsbury', '978-0747532699', 2, 1997, 20, 'Petualangan magis Harry Potter dimulai dari sekolah seni sihir Hogwarts.'),
('Sapiens', 'Yuval Noah Harari', 'Harvill Secker', '978-0771038519', 3, 2011, 14, 'Perjalanan manusia dari zaman batu menuju era modern yang menakjubkan.'),
('Sejarah Indonesia', 'Bambang Oetoro', 'Erlangga', '978-9790160000', 4, 2015, 8, 'Ikhtisar lengkap sejarah nusantara dari masa kuno hingga sekarang.'),
('Start with Why', 'Simon Sinek', 'Portfolio', '978-1591846444', 5, 2009, 18, 'Filosofi menemukan tujuan dan motivasi sejati dalam bisnis.'),
('Introduction to Algorithms', 'Thomas H. Cormen', 'MIT Press', '978-0262033848', 1, 2009, 8, 'Referensi lengkap dan mendalam tentang algoritma pemrograman.'),
('1984', 'George Orwell', 'Secker and Warburg', '978-0451524935', 2, 1949, 10, 'Novel distopia tentang totalitarianisme dan pengawasan massa.');
