<?php
// Konfigurasi koneksi ke basis data MySQL.
$host = "localhost";
$user = "root";
$password = "";
$database = "db_pwd_2611500017";

mysqli_report(MYSQLI_REPORT_OFF);

$koneksi = mysqli_connect($host, $user, $password, $database);

if (!$koneksi) {
	die("Koneksi ke basis data gagal.");
}

mysqli_set_charset($koneksi, "utf8mb4");
