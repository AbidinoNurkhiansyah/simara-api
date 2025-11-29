<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST, GET, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");

// Koneksi database
$conn = new mysqli("localhost", "root", "", "api_simara");

// Periksa koneksi
if ($conn->connect_error) {
    http_response_code(500);
    echo json_encode(["status" => "error", "message" => "Database connection failed: " . $conn->connect_error]);
    exit();
}

if ($_SERVER["REQUEST_METHOD"] === "OPTIONS") {
    http_response_code(200);
    exit();
}

// Pastikan hanya menerima request POST
if ($_SERVER["REQUEST_METHOD"] != "POST") {
    http_response_code(405); // Method Not Allowed
    echo json_encode(["status" => "error", "message" => "Metode tidak diizinkan"]);
    exit();
}

$input = json_decode(file_get_contents("php://input"), true);

if (!isset($input['name'], $input['email'], $input['nohp'], $input['domisili'], $input['password'])) {
    http_response_code(400);
    echo json_encode(["status" => "error", "message" => "Data tidak lengkap"]);
    exit();
}

$name = $input['name'];
$email = $input['email'];
$nohp = $input['nohp'];
$domisili = $input['domisili'];
$password = password_hash($input['password'], PASSWORD_BCRYPT);

// Cek apakah email atau nohp sudah terdaftar
$check_sql = "SELECT id FROM users WHERE email = ? OR nohp = ?";
$check_stmt = $conn->prepare($check_sql);
$check_stmt->bind_param("ss", $email, $nohp);
$check_stmt->execute();
$check_stmt->store_result();

if ($check_stmt->num_rows > 0) {
    http_response_code(409); // Conflict
    echo json_encode(["status" => "error", "message" => "Email atau Nomor HP sudah terdaftar"]);
    $check_stmt->close();
    exit();
}
$check_stmt->close();

// Insert data ke database
$sql = "INSERT INTO users (name, email, nohp, domisili, password) VALUES (?, ?, ?, ?, ?)";
$stmt = $conn->prepare($sql);
$stmt->bind_param("sssss", $name, $email, $nohp, $domisili, $password);

if ($stmt->execute()) {
    http_response_code(201); // Created
    echo json_encode(["status" => "success", "message" => "Pendaftaran berhasil"]);
} else {
    http_response_code(500); // Internal Server Error
    echo json_encode(["status" => "error", "message" => "Gagal Mendaftar: " . $stmt->error]);
}

$stmt->close();
$conn->close();
?>
