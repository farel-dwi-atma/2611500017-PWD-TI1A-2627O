# PWD – Pertemuan 15 (DELETE melalui POST dan Integrasi CRUD)

## Identitas Pengembangan

- Mata kuliah: Pemrograman Web Dasar
- Pertemuan: 15
- Topik: CRUD – DELETE melalui POST dan Persiapan UAS
- Direktori pengembangan: `pertemuan-15/`
- Baseline: Kode final P14

## Ruang Lingkup P15

Pengembangan P15 melanjutkan aplikasi P14 dengan menambahkan operasi DELETE pada tabel `tbl_kontak_2611500017` serta mengintegrasikan operasi CRUD.

Ruang lingkup pengembangan meliputi:

1. Penambahan formulir Delete pada halaman READ.
2. Pengiriman permintaan penghapusan menggunakan metode POST setelah konfirmasi pengguna.
3. Pemeriksaan metode HTTP dan validasi primary key.
4. Eksekusi DELETE menggunakan MySQLi Prepared Statement dengan kondisi WHERE berdasarkan primary key.
5. Penerapan PRG dan flash message berbasis session.
6. Integrasi dan pengujian CREATE, READ, UPDATE, dan DELETE pada satu tabel.
7. Identifikasi dan perbaikan galat serta pembaruan dokumentasi.
8. Pengelolaan perkembangan kode menggunakan Git/GitHub.

Operasi CREATE, READ, dan UPDATE dari P14 tetap dipertahankan.

## Catatan Tahapan Pengembangan

### Tahap A – Pendahuluan

- Posisi P15: Melanjutkan aplikasi P14 dengan menambahkan operasi DELETE dan mengintegrasikan CRUD.
- Fokus pengembangan: Penghapusan data melalui POST dan integrasi CRUD pada satu tabel.
- Status: Ruang lingkup pengembangan telah dipahami.
- Perubahan kode: Belum dilakukan pada tahap ini.

### B.1 Pemeriksaan Artefak P14

- Direktori sumber: `pertemuan-14/`
- Status aplikasi: Dapat dijalankan
- Fitur READ: Data berhasil ditampilkan
- Fitur CREATE: Berhasil tersedia pada baseline P14
- Fitur UPDATE: Berhasil tersedia pada baseline P14
- Fitur DELETE: Belum tersedia pada baseline P14
- Status pemeriksaan: Berhasil
- Catatan kendala: Tidak ada

### B.2 Pemeriksaan Struktur Direktori

- Lokasi proyek: `C:\laragon\www\2611500017-PWD-TI1A-2627O-main\pertemuan-15`
- `index.php`: Tersedia
- `fungsi.php`: Tersedia
- `koneksi.php`: Tersedia
- `script.js`: Tersedia
- `style.css`: Tersedia
- `README.md`: Tersedia
- `db_pwd_nim.sql`: Tersedia
- Direktori `img/`: Tersedia
- Apache: Berjalan
- MySQL: Berjalan
- Alamat aplikasi: `http://localhost/2611500017-PWD-TI1A-2627O-main/pertemuan-15/`
- Status pemeriksaan: Berhasil

### B.3 Pemeriksaan Basis Data dan Tabel Kontak

- Nama basis data: `db_pwd_2611500017`
- Nama tabel: `tbl_kontak_2611500017`
- Atribut primary key: `id`
- Tipe data `id`: `INT`
- `AUTO_INCREMENT`: Ya
- Record saat pemeriksaan: Tersedia
- Basis data tersedia: Ya
- Tabel kontak tersedia: Ya
- Struktur atribut sesuai: Ya
- Primary key dan `AUTO_INCREMENT` sesuai: Ya
- Record kontak tersedia: Ya
- Status pemeriksaan: Berhasil
- Catatan kendala: Tidak ada

### Tahap C – Memahami Konsep dan Alur Operasi DELETE

- Operasi: DELETE berdasarkan primary key (`id`)
- Metode pengiriman: POST setelah konfirmasi pengguna
- Pemrosesan: Validasi primary key dan MySQLi Prepared Statement
- Penanganan hasil: PRG dan flash message berbasis session
- Tujuan penghapusan: Satu record pada tabel `tbl_kontak_2611500017`
- Perubahan kode: Belum dilakukan pada tahap ini
- Status: Alur operasi DELETE telah dipahami

### D.1 Menambahkan Aksi DELETE

- Berkas: `index.php`
- Lokasi: Pemeriksaan daftar aksi formulir POST
- Aksi yang diizinkan: `tambah`, `update`, dan `hapus`
- Status: Selesai

### D.2 Validasi Primary Key DELETE

- Berkas: `index.php`
- Variabel: `$idInput` dan `$idHapus`
- Validasi: `FILTER_VALIDATE_INT` dengan minimum `1`
- Status: Kode validasi telah ditambahkan
- Pengujian fungsional: Diuji pada tahap G

### E. Menjalankan Operasi DELETE

- Berkas: `index.php`
- Kueri: `DELETE FROM tbl_kontak_2611500017 WHERE id = ?`
- Pemrosesan: MySQLi Prepared Statement
- Parameter: `$idHapus` dengan tipe integer
- Pemeriksaan hasil: `mysqli_stmt_affected_rows()`
- Penanganan hasil: Pesan keberhasilan atau kesalahan melalui session
- Penutupan statement: `mysqli_stmt_close()`
- Status: Kode DELETE telah ditambahkan

### F. Menerapkan PRG dan Flash Message

- Pengalihan: `index.php#contact` setelah pemrosesan DELETE
- Pola: Post-Redirect-Get (PRG)
- Pesan: Keberhasilan dan kesalahan melalui session
- Penampilan pesan: Menggunakan mekanisme flash message P14
- Status: Pemeriksaan kode selesai
- Pengujian fungsional: Dilakukan pada tahap G

### G. Menambahkan Formulir DELETE

- Berkas: `index.php` dan `style.css`
- Formulir: POST dengan nilai `aksi` dan `id`
- Konfirmasi: JavaScript `confirm()`
- Tampilan: Tombol Edit dan Delete pada setiap record

**Hasil pengujian aktual:**

| Pengujian | Hasil |
| --- | --- |
| Pembatalan konfirmasi | Belum diuji secara interaktif pada browser |
| Penghapusan dengan konfirmasi OK | Berhasil diterapkan |
| Pemeriksaan record setelah penghapusan | Belum dicatat sebagai berhasil sebelum pengujian browser |
| Pemeriksaan data setelah reload | Belum diuji secara interaktif pada browser |
| PHP lint `index.php` | Berhasil, tidak ada syntax error |
| HTTP aplikasi P15 | Berhasil, status `200` |

**Status:** Selesai diterapkan

**Catatan kendala:** Pengujian browser interaktif perlu dilakukan langsung pada aplikasi Laragon.

### H. Persiapan UAS

- Ruang lingkup: Pengembangan aplikasi CRUD satu tabel
- Materi: HTML, CSS, PHP, MySQLi, validasi, session, PRG, dan Git/GitHub
- Durasi UAS: 100 menit
- Lingkungan pengerjaan: Laragon dan localhost
- Pengumpulan: Repositori GitHub dan LMS
- Status: Persiapan teknis dan materi telah diperiksa

### I. Penugasan Pertemuan 15

Hasil akhir P15 menerapkan:

1. Penambahan formulir DELETE pada setiap record di halaman READ menggunakan metode POST.
2. Penggunaan JavaScript `confirm()` untuk meminta konfirmasi sebelum penghapusan.
3. Validasi primary key `id` sebelum menjalankan operasi DELETE.
4. Penggunaan MySQLi Prepared Statement dengan kondisi `WHERE id = ?`.
5. Penerapan PRG dan flash message untuk hasil penghapusan.
6. Penyesuaian tampilan tombol Edit dan Delete menggunakan CSS.
7. Dokumentasi hasil pengujian aktual pada README.

## Struktur File

- `index.php`: pemrosesan GET/POST, CRUD, validasi, session, dan tampilan.
- `koneksi.php`: konfigurasi koneksi MySQLi.
- `fungsi.php`: fungsi pengamanan keluaran HTML.
- `style.css`: tampilan responsif dan tombol Edit/Delete.
- `script.js`: navigasi dan validasi JavaScript.
- `README.md`: dokumentasi tahap dan hasil pengujian P15.
- `db_pwd_nim.sql`: berkas ekspor basis data P15.
- Direktori `img/`: berkas gambar aplikasi.

## Basis Data

Impor `db_pwd_nim.sql` melalui phpMyAdmin apabila basis data belum tersedia.

Basis data yang digunakan adalah `db_pwd_2611500017` dengan tabel `tbl_kontak_2611500017`.

## Cara Menjalankan

1. Aktifkan Apache dan MySQL pada Laragon.
2. Impor basis data dari `db_pwd_nim.sql` apabila belum tersedia.
3. Pastikan konfigurasi `koneksi.php` sesuai database lokal.
4. Buka `http://localhost/2611500017-PWD-TI1A-2627O-main/pertemuan-15/`.
