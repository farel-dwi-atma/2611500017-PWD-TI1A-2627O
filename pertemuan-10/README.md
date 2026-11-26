# Pertemuan 10

## Basis data kontak

Pertemuan 10 merancang basis data untuk formulir Kontak dari P9. Berkas
`db_pwd_0344300002.sql` membuat basis data `db_pwd_0344300002`, tabel
`tbl_kontak_0344300002`, dan satu baris data contoh.

### Struktur tabel

| Kolom | Tipe | Keterangan |
| --- | --- | --- |
| `id` | `INT(11)` | Primary key, bertambah otomatis |
| `nama` | `VARCHAR(50)` | Nama lengkap |
| `email` | `VARCHAR(255)` | Alamat email |
| `semester` | `TINYINT(3)` | Nomor semester |
| `tanggal` | `DATE` | Tanggal kunjungan |
| `jenis_pesan` | `VARCHAR(20)` | `pertanyaan` atau `saran` |
| `minat` | `VARCHAR(20)` | Topik, misalnya `HTML, CSS` |
| `prodi` | `VARCHAR(2)` | Kode program studi (`SI` atau `TI`) |
| `pesan` | `VARCHAR(300)` | Isi pesan |

### Menyiapkan basis data

1. Jalankan MySQL melalui Laragon dan buka phpMyAdmin.
2. Pilih tab **Import**, pilih `db_pwd_0344300002.sql`, lalu jalankan import.
   Alternatifnya, jalankan isi berkas tersebut melalui tab **SQL**.
3. Buka tabel `tbl_kontak_0344300002` dan periksa struktur serta baris contoh.
4. Gunakan tab **Browse** untuk memeriksa data dan tab **SQL** untuk mencoba
   query, misalnya:

   ```sql
   SELECT id, nama, email, semester, tanggal, jenis_pesan, minat, prodi, pesan
   FROM tbl_kontak_0344300002;
   ```

Berkas SQL ini menjadi artefak struktur dan data yang dapat diimpor ulang.
Sesuai cakupan modul P10, tabel dikelola melalui phpMyAdmin; halaman
`index.php` belum dihubungkan langsung ke MySQL.
