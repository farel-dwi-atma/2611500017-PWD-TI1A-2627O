# Pertemuan 11

## Integrasi PHP dan MySQL

Pertemuan 11 mengintegrasikan aplikasi PWD pada direktori `pertemuan-11` dengan MySQL melalui MySQLi dan menerapkan operasi `SELECT` untuk menampilkan data kontak.

### Artefak utama

- `koneksi.php`: menyimpan parameter serta membuat koneksi ke basis data `db_pwd_2611500017`.
- `fungsi.php`: menyediakan fungsi `bersihkan()` dan `tebal()` untuk mengamankan keluaran HTML.
- `index.php`: memuat koneksi, menjalankan `SELECT * FROM tbl_kontak_2611500017`, mengubah hasil menjadi larik asosiatif, dan menampilkannya menggunakan `foreach`.
- `db_pwd_2611500017.sql`: berisi basis data, struktur tabel, serta data awal tabel kontak.

### Struktur tabel

Tabel yang digunakan adalah `tbl_kontak_2611500017` dengan kolom `id`, `nama`, `email`, `semester`, `tanggal`, `jenis_pesan`, `minat`, `prodi`, dan `pesan`.

### Pengujian

1. Impor `db_pwd_2611500017.sql` melalui phpMyAdmin atau jalankan isinya pada tab SQL.
2. Pastikan MySQL Laragon aktif dan basis data dapat diakses oleh pengguna `root` tanpa kata sandi.
3. Buka `index.php` melalui Laragon.
4. Pastikan seluruh baris data kontak tampil pada bagian **Data Kontak dari Basis Data**.
5. Untuk menguji kondisi tanpa data, kosongkan seluruh isi tabel melalui phpMyAdmin tanpa menghapus tabel.
6. Muat ulang halaman dan pastikan teks `Belum ada data kontak yang tersimpan.` ditampilkan.
7. Tambahkan kembali data awal atau impor ulang berkas SQL.

### Kondisi selesai

Implementasi P11 telah meliputi koneksi MySQLi, operasi `SELECT`, `mysqli_fetch_assoc()`, penyimpanan hasil sebagai larik PHP, penampilan data dengan `foreach`, pengamanan HTML melalui `htmlspecialchars()`, dan penanganan tabel yang kosong.
