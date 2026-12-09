# Pertemuan 13

## CRUD - UPDATE I: Pemilihan Data dan Formulir Edit

Pertemuan 13 melanjutkan P12 tanpa mengubah folder P12. Pada tahap ini, aplikasi
menampilkan tautan Edit untuk setiap kontak, mengambil satu kontak berdasarkan
ID, dan mengisi formulir edit. Penyimpanan perubahan (UPDATE) belum tersedia;
penghapusan (DELETE) tersedia sebagai aksi terpisah melalui POST.

### Implementasi

- Menerima parameter `id` melalui GET dan memvalidasi bilangan bulat minimal 1.
- Mengambil satu kontak dengan prepared statement MySQLi.
- Menangani ID tidak valid, data yang tidak ditemukan, dan kegagalan kueri.
- Menampilkan data kontak terpilih dengan aman pada formulir, termasuk radio,
  checkbox, dan pilihan program studi.
- Menambahkan tautan Edit pada setiap data hasil READ serta tautan Batal Edit.
- Menonaktifkan kontrol dan pengiriman formulir pada mode edit; permintaan edit
  yang dikirim manual juga tidak menjalankan INSERT.
- Mempertahankan formulir CREATE dan daftar READ P12 ketika tidak berada dalam
  mode edit.
- Menata kartu kontak dengan grid responsif.
- Menghapus kontak melalui POST dengan token CSRF, validasi ID, dan prepared
  statement; aksi meminta konfirmasi di browser dan menampilkan hasilnya setelah
  redirect.

### Basis data

Impor berkas [`db_pwd_2611500017.sql`](./db_pwd_2611500017.sql) melalui
phpMyAdmin atau MySQL sebelum menjalankan aplikasi. Berkas tersebut berisi
definisi tabel `tbl_kontak_2611500017` dan data contoh yang tersedia di repositori.

### Pengujian manual

1. Aktifkan Apache dan MySQL, lalu buka `pertemuan-13/index.php`.
2. Pastikan setiap kontak menampilkan tautan Edit.
3. Buka `index.php?id=1` untuk memeriksa formulir edit terisi sesuai kontak.
4. Coba ID yang tidak valid dan ID yang tidak ada; pastikan pesan yang sesuai
   ditampilkan.
5. Pastikan formulir tambah tetap dapat menyimpan data baru di luar mode edit.
6. Pastikan mode edit tidak menyimpan perubahan.
7. Hapus hanya kontak uji yang memang boleh dihapus, lalu pastikan pesan sukses
   muncul dan kontak tidak lagi tampil.

### Status verifikasi lokal

Lint sintaks berhasil dijalankan pada `index.php` dengan PHP 8.3.33. Smoke test
lokal dengan database yang dikonfigurasi juga berhasil untuk ID valid, ID tidak
valid, ID yang tidak ditemukan, nilai formulir edit, serta penolakan POST mode
edit. Form hapus berhasil dirender dan token CSRF yang tidak valid ditolak tanpa
mengubah kontak yang ada. Pengujian penghapusan aktual, konfirmasi browser,
tampilan responsif, dan penyimpanan CREATE belum dijalankan pada sesi ini.
