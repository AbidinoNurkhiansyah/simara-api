<?php
header("Content-Type: application/json");

include 'config.php';


$user_id = $_POST['user_id'];
$jadwal_id = $_POST['jadwal_id'];

$sql = "INSERT INTO pemesanan_suscatin (user_id, jadwal_id) VALUES (?, ?)";
$stmt = $conn->prepare($sql);
$stmt->bind_param("ii", $user_id, $jadwal_id);

if ($stmt->execute()) {
    echo json_encode(["message" => "Jadwal berhasil dipilih"]);
} else {
    echo json_encode(["message" => "Gagal memilih jadwal"]);
}
?>
