# Pertemuan 9

## Pengembangan

Artefak profil mahasiswa dari bahan pertemuan sebelumnya dikembangkan di
direktori ini. Halaman profil dan navigasi responsif dipertahankan, sementara
formulir Kontak dikembangkan untuk mempelajari pengiriman data menggunakan
metode `POST`.

- `index.php` menerima data saat request menggunakan metode `POST`, menyimpan
  nilai formulir dalam session, lalu mengalihkan kembali ke halaman dengan pola
  Post/Redirect/Get. Data ditampilkan kembali setelah pengalihan.
- Checkbox topik menggunakan nama `minat[]` sehingga beberapa pilihan diterima
  sebagai larik.
- `script.js` memvalidasi nama, email, semester, tanggal, jenis pesan, topik,
  program studi, dan pesan sebelum formulir dikirim.
- Data kiriman di-escape dengan `htmlspecialchars()` sebelum ditampilkan
  kembali, agar karakter HTML dari input tidak diperlakukan sebagai markup.
- `indexGet.php` berisi contoh pengambilan nilai melalui superglobal `$_GET`.
- Berkas CSS, JavaScript, dan foto profil disertakan bersama halaman.

## Hasil Pengujian

Pengujian dilakukan secara lokal menggunakan PHP 8.3.33 dari Laragon dan server
pengembangan PHP.

| Pemeriksaan | Hasil |
|---|---|
| Pemeriksaan sintaks `index.php` dengan `php -l` | Lulus: tidak ada kesalahan sintaks |
| Pemeriksaan sintaks `indexGet.php` dengan `php -l` | Lulus: tidak ada kesalahan sintaks |
| Membuka `index.php` melalui HTTP GET | Lulus: mendapat HTTP 200 |
| Mengirim formulir dengan HTTP POST | Lulus: mendapat HTTP 302 dan dialihkan ke `index.php#contact` |
| Memuat halaman kembali dengan cookie session | Lulus: data formulir dan beberapa pilihan checkbox tampil |
| Mengirim teks uji `<script>alert(1)</script>` | Lulus: teks ditampilkan dalam bentuk ter-escape, bukan sebagai tag HTML |

Pengujian JavaScript interaktif di browser dan tampilan pada berbagai perangkat
belum dilakukan.

## Galat dan Perbaikan

- Perintah `php` tidak tersedia sebagai perintah di `PATH` pada terminal.
  Pemeriksaan awal tidak dapat dijalankan dengan nama perintah tersebut.
  Pengujian kemudian dijalankan menggunakan `php.exe` yang tersedia di
  instalasi Laragon; pemeriksaan sintaks dan uji HTTP berhasil.
- Catatan README sebelumnya hanya mencatat percobaan P7 dengan `GET` dan `POST`,
  sehingga belum menggambarkan fitur serta hasil pengujian pada artefak yang
  ada. Dokumentasi ini diperbarui agar sesuai dengan kode dan pengujian yang
  benar-benar dilakukan. Tidak ditemukan galat runtime pada pemeriksaan di atas
  sehingga tidak ada perbaikan kode yang diperlukan berdasarkan pengujian
  tersebut.

## Menjalankan

Letakkan repository di document root Laragon, jalankan Apache, lalu buka:

<http://localhost/pwd/2611500017-PWD-TI1A-2627O/pertemuan-09/>
