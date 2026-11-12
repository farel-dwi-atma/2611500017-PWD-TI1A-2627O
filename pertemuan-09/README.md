# Pertemuan 9

## Pengembangan

Artefak bahan Pertemuan 8 disalin ke direktori `bahan-pertemuan-08/` dan
dikembangkan sebagai latihan Pertemuan 9. Halaman tetap menampilkan profil
mahasiswa dan formulir kontak, dengan pengembangan berikut:

- Formulir kontak mengirim data menggunakan metode `POST`. Nilai formulir
  disimpan di session dan ditampilkan kembali setelah pengalihan halaman
  (Post/Redirect/Get).
- Checkbox topik menggunakan nama `minat[]` agar pilihan dikirim sebagai
  larik.
- Validasi formulir sisi klien dilakukan oleh `script.js`, termasuk pemeriksaan
  nama, email, semester, tanggal, jenis pesan, topik, program studi, dan pesan.
- Nilai yang berasal dari pengguna di-escape saat ditampilkan kembali memakai
  `htmlspecialchars` dengan `ENT_QUOTES` dan `UTF-8`. Tidak dibuat fungsi
  `bersihkan()` terpisah; escaping dilakukan pada titik keluaran HTML.
- Tampilan profil, navigasi responsif, dan aset gambar serta CSS/JavaScript
  disertakan di direktori artefak.

## Pengujian

Pengujian dilakukan menggunakan PHP 8.3.33 dari Laragon dan server pengembangan
PHP lokal:

| Pemeriksaan | Hasil |
|---|---|
| Pemeriksaan sintaks `index.php` dengan `php -l` | Lulus: tidak ada kesalahan sintaks |
| Memuat halaman profil melalui HTTP GET | Lulus: HTTP 200 dan bagian “Selamat Datang” tampil |
| Mengirim formulir melalui HTTP POST | Lulus: data tersimpan di session dan tampil setelah pengalihan |
| Mengirim nilai uji `<script>alert(1)</script>` | Lulus: respons menampilkan teks yang sudah di-escape (`&lt;script&gt;...`), bukan tag HTML mentah |

Pengujian ini merupakan smoke test melalui HTTP lokal; pengujian tampilan di
berbagai browser/perangkat belum dilakukan.

## Galat dan perbaikan

Saat pemeriksaan awal, ditemukan kurung kurawal penutup yang tidak berpasangan
tepat setelah `session_start()` pada `bahan-pertemuan-08/index.php`. Galat ini
membuat berkas PHP tidak dapat diparse. Kurung kurawal tersebut dihapus dan
komentar pemrosesan formulir dikembalikan. Setelah perbaikan, pemeriksaan
`php -l` dan pengujian HTTP di atas berhasil.

## Menjalankan

Tempatkan repositori di direktori web Laragon, lalu buka:

`http://localhost/pwd/2611500017-PWD-TI1A-2627O/pertemuan-09/bahan-pertemuan-08/`
