<?php
header("Content-Type: application/json");

// Cek apakah ID dikirimkan
if (!isset($_GET['id'])) {
    echo json_encode(["status" => "error", "message" => "ID tidak ditemukan"]);
    exit;
}

$id = $_GET['id'];

// Koneksi ke database
$koneksi = new mysqli("localhost", "root", "", "api_simara");

// Cek koneksi database
if ($koneksi->connect_error) {
    die(json_encode(["status" => "error", "message" => "Gagal koneksi database"]));
}

// Query untuk mengambil data user berdasarkan ID
$query = $koneksi->query("SELECT name, email, nohp, domisili FROM users WHERE id = '$id'");

if ($query->num_rows > 0) {
    $user = $query->fetch_assoc();
    echo json_encode(["status" => "success", "user" => $user]);
} else {
    echo json_encode(["status" => "error", "message" => "User tidak ditemukan"]);
}
?>
