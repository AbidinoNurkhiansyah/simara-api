<?php
header("Content-Type: application/json");

include 'config.php';

$user_id = $_POST['user_id'];
$jadwal_id = $_POST['jadwal_id'];

$sql = "DELETE FROM pemesanan_suscatin WHERE user_id = ? AND jadwal_id = ?";
$stmt = $conn->prepare($sql);
$stmt->bind_param("ii", $user_id, $jadwal_id);

if ($stmt->execute()) {
    echo json_encode(["message" => "Jadwal berhasil dihapus"]);
} else {
    echo json_encode(["message" => "Gagal menghapus jadwal"]);
}
?>
