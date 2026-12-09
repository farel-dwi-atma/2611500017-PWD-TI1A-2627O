# Pertemuan 12

## CRUD - CREATE dengan MySQLi Prepared Statement

Pertemuan 12 mengembangkan aplikasi P11 untuk menyimpan data formulir kontak ke tabel `tbl_kontak_2611500017` menggunakan metode POST.

### Implementasi

- Memproses dan menormalisasi data formulir menggunakan PHP.
- Melakukan validasi sisi peladen untuk nama, email, semester, tanggal, jenis pesan, topik, program studi, dan pesan.
- Menggabungkan pilihan checkbox menjadi teks yang dipisahkan koma.
- Menyimpan data menggunakan `mysqli_prepare()`, `mysqli_stmt_bind_param()`, dan `mysqli_stmt_execute()`.
- Menerapkan PRG setelah permintaan POST.
- Menyimpan pesan keberhasilan atau kegagalan dan old input melalui session.
- Mengamankan tampilan data dan pesan menggunakan `htmlspecialchars()`/fungsi `bersihkan()`.
- Memuat kembali data tabel menggunakan operasi `SELECT` pada P11.

### Pengujian

1. Aktifkan Apache dan MySQL Laragon.
2. Impor basis data `db_pwd_2611500017.sql`.
3. Kirim data valid dan pastikan pesan keberhasilan tampil serta record baru tersimpan.
4. Kirim data tidak valid dan pastikan pesan kesalahan tampil serta nilai formulir dipulihkan.
5. Muat ulang halaman setelah redirect dan pastikan permintaan POST tidak dikirim ulang.
