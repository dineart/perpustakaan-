# Aplikasi Perpustakaan - ORM

Aplikasi web berbasis PHP menggunakan ORM (Idiorm/Paris) untuk manajemen koleksi buku perpustakaan dengan fitur lengkap CRUD dan pencarian.

## ✨ Fitur Aplikasi

- **📚 List & Pencarian** - Tampilkan semua buku dengan fitur pencarian ORM berdasarkan judul atau penulis
- **➕ Tambah Data** - Form untuk menambah buku baru dengan kategori, penerbit, ISBN, tahun terbit, stok, dan deskripsi
- **📖 Detail** - Lihat detail lengkap setiap buku dengan informasi lengkap
- **✏️ Edit** - Ubah data buku yang sudah ada
- **🗑️ Hapus** - Menghapus buku dari perpustakaan
- **📂 Kategori** - Sistem kategori untuk mengorganisir koleksi buku

## 📊 Struktur Database

### Tabel: `kategori`
```sql
CREATE TABLE `kategori` (
  `id` int(11) AUTO_INCREMENT PRIMARY KEY,
  `nama` varchar(100) NOT NULL,
  `deskripsi` text,
  `created_at` timestamp DEFAULT CURRENT_TIMESTAMP
);
```

### Tabel: `buku`
```sql
CREATE TABLE `buku` (
  `id` int(11) AUTO_INCREMENT PRIMARY KEY,
  `judul` varchar(200) NOT NULL,
  `penulis` varchar(150) NOT NULL,
  `penerbit` varchar(150) NOT NULL,
  `isbn` varchar(20),
  `kategori_id` int(11) NOT NULL,
  `tahun_terbit` int(4),
  `stok` int(11) NOT NULL DEFAULT 0,
  `deskripsi` longtext,
  `tanggal_tambah` datetime DEFAULT CURRENT_TIMESTAMP,
  KEY `kategori_id` (`kategori_id`),
  FOREIGN KEY (`kategori_id`) REFERENCES `kategori` (`id`) ON DELETE CASCADE
);
```

## 🗄️ Setup Database

1. Buka **phpMyAdmin** → http://localhost/phpmyadmin
2. Klik tab **SQL**
3. Copy-paste isi file `database.sql`
4. Klik **Go**

Atau gunakan Import:
- Klik tab **Import**
- Pilih file `database.sql`
- Klik **Go**

Database akan otomatis membuat:
- ✓ Database `perpustakaan`
- ✓ Tabel `kategori` + 6 kategori sample
- ✓ Tabel `buku` + 8 buku sample

## 📁 File-File Penting

### Core Files
- `config.php` - Konfigurasi koneksi database
- `BukuORM.php` - Model ORM untuk tabel buku
- `KategoriORM.php` - Model ORM untuk tabel kategori
- `helper.php` - Fungsi helper (format rupiah, tanggal)

### Views
- `index.php` - Halaman redirect ke list
- `list_buku.php` - Daftar buku + **pencarian ORM**
- `form_tambah.php` - Form tambah buku baru
- `detail_buku.php` - Detail buku lengkap
- `form_edit.php` - Form edit buku

### Processing
- `save.php` - Proses simpan buku baru
- `update.php` - Proses update buku
- `delete.php` - Proses hapus buku

### Setup
- `database.sql` - Script SQL untuk setup database
- `README.md` - File dokumentasi ini

## 🚀 Cara Menggunakan

### Akses Aplikasi
- **URL**: `http://localhost/php/perpustakaan/`
- **Halaman Awal**: Otomatis redirect ke `list_buku.php`

### Menu Utama

1. **📚 Daftar Buku** - Lihat semua buku dalam koleksi
2. **🔍 Pencarian** - Cari buku berdasarkan judul atau nama penulis
3. **➕ Tambah Buku** - Klik tombol "+ Tambah Buku"
4. **📖 Detail** - Klik tombol "Detail" pada baris buku untuk lihat informasi lengkap
5. **✏️ Edit** - Klik tombol "Edit" pada halaman detail untuk mengubah data
6. **🗑️ Hapus** - Klik tombol "Hapus" (dengan konfirmasi keamanan)

### Cara Pencarian
1. Ketik judul atau nama penulis di text field "Cari judul atau penulis"
2. Tekan tombol **Cari** atau Enter
3. Sistem akan menampilkan hasil pencarian ORM
4. Klik **Reset** untuk menampilkan semua data kembali

## 🛠️ Teknologi yang Digunakan

- **PHP 7.0+** - Backend language
- **MySQL 5.7+** - Database relasional
- **Idiorm/Paris ORM** - Object-Relational Mapping
- **HTML/CSS** - Frontend UI
- **JavaScript** - Interaktivitas (konfirmasi delete)

## 📝 Catatan Penting

- ✅ Pastikan MySQL/MariaDB service sudah berjalan
- ✅ Database `perpustakaan` harus sudah dibuat (via `database.sql`)
- ✅ Minimal ada 1 kategori untuk menambah buku baru
- ✅ ISBN opsional, bisa dikosongkan
- ✅ Tahun terbit opsional, bisa dikosongkan

## 🔒 Fitur Keamanan

- ✓ **Parameter Binding** pada query pencarian (SQL Injection safe)
- ✓ **htmlspecialchars()** untuk output encoding
- ✓ **Validasi Input** pada form
- ✓ **Error Handling** dengan try-catch
- ✓ **Konfirmasi Hapus** sebelum delete

## 📞 Support

Jika ada error:
1. Cek MySQL/database connection di `config.php`
2. Pastikan database dan tabel sudah dibuat
3. Lihat console browser (F12) untuk error message
4. Setup script akan menampilkan ORM query jika ada error

---

Created with ❤️ using Idiorm/Paris ORM Framework
