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
    var_dump($_POST);
    http_response_code(405);
    echo json_encode(["status" => "error", "message" => "Metode tidak diizinkan"]);
    exit();
}

// Ambil data JSON dari request body
$input_data = json_decode(file_get_contents("php://input"), true);

// Periksa apakah data lengkap
if (!isset($input_data['email'], $input_data['password'])) {
    http_response_code(400);
    echo json_encode(["status" => "error", "message" => "Data tidak lengkap"]);
    exit();
}

// Ambil email dan password dari JSON
$email = $input_data['email'];
$password = $input_data['password'];

// Gunakan Prepared Statement untuk keamanan
$sql = "SELECT id, name, password FROM users WHERE email = ?";
$stmt = $conn->prepare($sql);
$stmt->bind_param("s", $email);
$stmt->execute();
$result = $stmt->get_result();

if ($result->num_rows > 0) {
    $user = $result->fetch_assoc();
    if (password_verify($password, $user['password'])) {
        http_response_code(200);
        echo json_encode([
            "status" => "success",
            "message" => "Login berhasil",
            "user" => [
                "id" => $user['id'],
                "name" => $user['name']
            ]
        ]);
    } else {
        http_response_code(401);
        echo json_encode(["status" => "error", "message" => "Password salah"]);
    }
} else {
    http_response_code(404);
    echo json_encode(["status" => "error", "message" => "Akun tidak ditemukan"]);
}

// Tutup koneksi
$stmt->close();
$conn->close();
?>
