# Pertemuan 14

## CRUD - UPDATE II: Validasi dan Penyimpanan Perubahan Data

Pertemuan 14 mengembangkan aplikasi P13 untuk menyimpan perubahan data kontak
ke basis data. Proses CREATE dan READ tetap dipertahankan, sedangkan proses
UPDATE dilengkapi pemeriksaan aksi, primary key, validasi data, prepared
statement, Post-Redirect-Get (PRG), dan pemertahanan nilai masukan.

## Implementasi

- Formulir tambah mengirim aksi `tambah` dan tidak mengirim primary key.
- Formulir edit mengirim aksi `update` beserta `id` record yang dipilih.
- Data POST diperiksa di sisi peladen sebelum disimpan.
- Aksi selain `tambah` atau `update` ditolak dan pemrosesan dihentikan.
- Primary key harus berupa bilangan bulat positif.
- Nama, email, semester, tanggal, jenis pesan, minat, program studi, dan pesan
  divalidasi di sisi peladen.
- Checkbox `minat` dibatasi pada `HTML` dan `CSS`, serta nilai duplikat
  dihilangkan.
- Record diperiksa dengan prepared statement sebelum proses UPDATE dijalankan.
- Perubahan disimpan menggunakan satu tabel dengan sembilan parameter prepared
  statement.
- Proses POST menggunakan redirect GET agar pemuatan ulang tidak mengirim ulang
  data.
- Kesalahan dan nilai masukan disimpan dalam session sebagai flash message dan
  ditampilkan satu kali.
- Jika UPDATE gagal, formulir kembali ke konteks edit record yang sama.
- Jika primary key tidak valid, formulir diblokir dan pesan kesalahan ditampilkan.
- Jika record tidak ditemukan, tombol Simpan Perubahan tidak ditampilkan.

## Struktur file

- `index.php` berisi pemrosesan GET/POST, CRUD, validasi, session, dan tampilan.
- `koneksi.php` berisi konfigurasi koneksi MySQLi.
- `fungsi.php` berisi fungsi pengamanan keluaran HTML.
- `style.css` mengatur tampilan responsif dan kartu kontak.
- `script.js` mengatur navigasi dan validasi formulir sisi klien.
- `db_pwd_2611500017.sql` berisi struktur dan data tabel.

## Basis data

Impor berkas [`db_pwd_2611500017.sql`](./db_pwd_2611500017.sql) melalui
phpMyAdmin atau MySQL. Basis data yang digunakan adalah `db_pwd_2611500017`
dengan tabel `tbl_kontak_2611500017`.

## Dokumentasi latihan

### D. Penyajian dan Pengiriman Formulir Edit

- Elemen formulir edit menggunakan metode `POST` dan tidak menggunakan
  `onsubmit="return false;"`.
- Nilai `aksi=update` dan primary key `id` ditambahkan pada mode edit.
- Nilai `aksi=tambah` ditambahkan pada mode tambah.
- Record yang tidak ditemukan tidak menampilkan aksi atau tombol UPDATE.
- Mode tambah tetap menampilkan tombol Kirim dan Batal.
- Mode edit record ditemukan menampilkan tombol Simpan Perubahan dan tautan Batal.

**Status:** Selesai

**Catatan:** Struktur formulir telah memisahkan aksi tambah dan edit.

### E. Pemeriksaan Permintaan POST

- Pemeriksaan `$_SERVER["REQUEST_METHOD"] === "POST"` tetap berada sebelum
  pengambilan data formulir.
- Nilai aksi diterima melalui `$_POST["aksi"]` dan dibatasi pada `tambah` atau
  `update`.
- Primary key aksi `update` divalidasi melalui `FILTER_VALIDATE_INT` dengan batas
  minimum `1`.
- Aksi atau primary key tidak valid disimpan ke session, diarahkan, dan dihentikan
  menggunakan `exit`.

**Status:** Selesai

**Catatan:** Tidak ada pemeriksaan aksi atau primary key yang dilewati.

### F. Validasi dan Normalisasi Data

Data teks diambil menggunakan `$_POST`, diperiksa sebagai string, dan dinormalisasi
dengan `trim()`. Checkbox dinormalisasi sebagai larik, disaring pada nilai HTML
dan CSS, lalu duplikat dihilangkan dengan `array_unique()`.

Aturan validasi:

- Nama: 3 sampai 50 karakter.
- Email: alamat email valid.
- Semester: bilangan bulat 1 sampai 14.
- Tanggal: format `YYYY-MM-DD` dan tanggal kalender yang valid.
- Jenis pesan: `pertanyaan` atau `saran`.
- Minat: minimal satu pilihan HTML atau CSS.
- Program studi: `SI` atau `TI`.
- Pesan: tidak kosong dan maksimal 300 karakter.

Nilai yang terkumpul disimpan pada `$oldInput` agar dapat ditampilkan kembali
ketika proses gagal.

**Status:** Selesai

**Catatan:** Validasi yang sama digunakan untuk proses CREATE maupun UPDATE.

### G. Penyimpanan UPDATE

- Kueri pemeriksaan menggunakan
  `SELECT id FROM tbl_kontak_2611500017 WHERE id = ?`.
- Keberadaan record diperiksa sebelum UPDATE dijalankan.
- Kueri UPDATE memperbarui delapan atribut dan memakai `WHERE id = ?`.
- Semua parameter diikat menggunakan tipe `ssisssssi`.
- Persiapan, eksekusi, dan penutupan prepared statement ditangani.
- Kegagalan persiapan, eksekusi, dan record tidak ditemukan menyimpan pesan
  kesalahan beserta nilai masukan lama.

**Status:** Selesai

**Catatan:** CREATE pada cabang `else` tetap dipertahankan.

### H. Pola PRG dan Flash Message

Setelah proses POST selesai, aplikasi mengarahkan peramban kembali ke halaman GET.
UPDATE berhasil diarahkan ke `index.php#contact`. UPDATE gagal diarahkan ke
`index.php?id={id}#contact` agar konteks edit tetap dipertahankan.

Pesan kesalahan dan keberhasilan diambil dari session sebelum data session
dihapus. Pesan kesalahan memiliki prioritas tampilan dan keluaran HTML
dieksekusi melalui fungsi `bersihkan()`.

**Status:** Selesai

**Catatan:** Redirect diletakkan satu kali pada akhir blok pemrosesan POST.

### I. Pemertahanan Nilai Masukan

- `$oldInput` menyimpan nilai terakhir pengguna setelah validasi atau UPDATE gagal.
- `$hasOldInput` memastikan session lama digunakan sebelum data dari basis data.
- Formulir edit menggunakan `$oldInput` ketika tersedia.
- Formulir edit menggunakan `$dataEdit` ketika tidak ada nilai session lama.
- Pilihan radio, checkbox, select, dan seluruh input teks dipertahankan.
- `$blokirForm` menyembunyikan formulir untuk aksi atau primary key tidak valid.

**Status pemeriksaan:** Sesuai

**Hasil pemeriksaan lokal:**

| Kondisi | Hasil |
| --- | --- |
| PHP lint `index.php` | Berhasil, tidak ada syntax error |
| HTTP smoke test | Berhasil, status `200` |
| ID valid `1` | Form edit dan tombol Simpan Perubahan ditampilkan |
| ID tidak valid `abc` | Pesan ID tidak valid ditampilkan |
| ID positif tidak ditemukan `999999` | Pesan data tidak ditemukan ditampilkan |
| UPDATE dengan semester `0` | Pesan validasi semester ditampilkan |
| Nilai semester setelah validasi gagal | Nilai `0` dipertahankan |
| Kembali ke formulir edit | Tombol Simpan Perubahan tetap ditampilkan |

Pengujian UPDATE valid secara aktual masih perlu dijalankan pada browser lokal
bersamaan dengan Apache dan MySQL.

### J. Integrasi Formulir dan READ

- Formulir tambah dan edit terpisah berdasarkan hidden input `aksi`.
- Formulir edit hanya menyediakan tombol Simpan Perubahan jika record ditemukan.
- Tautan Batal mengarahkan ke `index.php#contact`.
- Halaman READ tetap menampilkan setiap record beserta tautan Edit dan aksi hapus.
- Setelah UPDATE berhasil, data terbaru harus dapat terlihat kembali pada daftar
  hasil READ.

**Status:** Berhasil diterapkan

**Catatan:** Pengujian browser untuk perubahan data valid memerlukan akses
langsung ke aplikasi pada environment Laragon.

## Cara Menjalankan

1. Aktifkan Apache dan MySQL pada Laragon.
2. Impor `db_pwd_2611500017.sql`.
3. Pastikan koneksi pada `koneksi.php` sesuai:
   - Host: `localhost`
   - User: `root`
   - Password: kosong
   - Database: `db_pwd_2611500017`
4. Buka:
   `http://localhost/pwd/2611500017-PWD-TI1A-2627O/pertemuan-14/index.php`

## Status Verifikasi

- Sintaks PHP pada `index.php`: lulus.
- HTTP aplikasi: berhasil dijalankan melalui Apache Laragon.
- Formulir edit dan record tidak ditemukan: berhasil diperiksa.
- Validasi gagal beserta pemertahanan nilai: berhasil diperiksa.
- CREATE, UPDATE valid, DELETE, dan tampilan responsif perlu pengujian browser
  akhir setelah aplikasi dibuka langsung oleh pengguna.
