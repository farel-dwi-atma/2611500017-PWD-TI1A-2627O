# Pertemuan 9

## Ringkasan

Pertemuan 9 mengembangkan artefak profil mahasiswa dari bahan Pertemuan 8.
Catatan pengembangan yang diberikan mencakup penggunaan fungsi `bersihkan()`
untuk mengamankan output HTML, pemindahan fungsi tersebut ke `fungsi.php`, dan
penyimpanan data formulir dalam session sebagai array `form_data`.

## Catatan Pengembangan dan Pengujian

### Langkah 1 - Baseline

Bahan awal menggunakan `img/`, `index.php`, `script.js`, dan `style.css` dari
P8. README dan file khusus P9 tidak disalin sebagai bagian baseline. Pada tahap
awal, output masih menggunakan pemanggilan `htmlspecialchars()` langsung.

Menurut catatan pengujian, P8 dan P9 berhasil dibuka melalui localhost Laragon;
konten profil, navigasi, formulir, dan bagian halaman pada tampilan awal P9
sama dengan P8.

### Langkah 2 - Fungsi `bersihkan()`

Menurut catatan pengembangan, fungsi `bersihkan($teks)` ditambahkan dengan
`htmlspecialchars($teks, ENT_QUOTES, 'UTF-8')` sebagai isi fungsi. Pemanggilan
`htmlspecialchars()` pada output halaman diganti dengan `bersihkan()`.

Uji lokal menggunakan
`<h1>Judul uji</h1><script>alert('hi')</script>` dilaporkan berhasil:
sebelum escaping, markup ditafsirkan browser; setelah menggunakan `bersihkan()`,
markup tampil sebagai teks dan tidak dijalankan. File uji sementara dihapus,
dan halaman utama P9 dimuat kembali tanpa error.

### Langkah 3 - Modularisasi Fungsi

Catatan pengembangan menyebut fungsi `bersihkan()` dipindahkan ke `fungsi.php`
yang diawali `<?php`, kemudian dimuat dari `index.php` menggunakan
`include 'fungsi.php';`.

Halaman utama dan uji pemanggilan fungsi dari file terpisah dilaporkan berhasil.
Markup uji tampil sebagai teks, dan file pengujian sementara dihapus.

### Langkah 4 - Session Formulir sebagai Array

Catatan implementasi menyebut data formulir Kontak disimpan dalam satu
`$_SESSION["form_data"]` berbentuk array asosiatif, dengan key `nama`, `email`,
`semester`, `tanggal`, `jenis_pesan`, `minat`, `prodi`, dan `pesan`. Hasilnya
ditampilkan menggunakan `foreach` dan array label, serta data session lama
yang terpisah dibersihkan saat formulir dikirim.

## Kesesuaian dengan Berkas Saat Ini

Pemeriksaan terhadap direktori ini menemukan beberapa perbedaan dari catatan
langkah di atas:

- `index.php` menerima formulir Kontak menggunakan `POST` dan menyimpan setiap
  nilai langsung ke key session terpisah, bukan ke `$_SESSION["form_data"]`.
- Output nilai session menggunakan `htmlspecialchars()` secara langsung.
- `fungsi.php` belum tersedia, sehingga fungsi `bersihkan()` dan pemanggilan
  `include` tersebut belum ada dalam berkas saat ini.
- Berkas saat ini belum memuat formulir atau pemrosesan rencana kegiatan
  mahasiswa.

Karena itu, Langkah 2-4 di atas dicatat sebagai riwayat pengembangan yang
diberikan, bukan sebagai fitur yang sudah terverifikasi pada berkas saat ini.
Kesenjangan yang ditemukan adalah berkas implementasi belum sesuai dengan
catatan tersebut. Perubahan kode tidak dilakukan dalam pembaruan dokumentasi
ini. Pengujian browser dan uji fungsi modular dari catatan tersebut tidak
dijalankan ulang.

## Pemeriksaan Saat Ini

PHP 8.3.33 dari Laragon digunakan untuk memeriksa sintaks:

| Pemeriksaan | Hasil |
|---|---|
| `php -l pertemuan-09/index.php` | Lulus: tidak ada kesalahan sintaks |
| `php -l pertemuan-09/indexGet.php` | Lulus: tidak ada kesalahan sintaks |

Perintah `php` tidak tersedia langsung melalui `PATH` terminal, sehingga
pemeriksaan dijalankan menggunakan `php.exe` dari instalasi Laragon.

## Menjalankan

Letakkan repository di document root Laragon, jalankan Apache, lalu buka:

<http://localhost/pwd/2611500017-PWD-TI1A-2627O/pertemuan-09/>
