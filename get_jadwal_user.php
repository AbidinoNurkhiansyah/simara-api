<?php
header("Content-Type: application/json");
include 'config.php';

$user_id = $_GET['user_id'];

$sql = "SELECT j.id, j.hari, j.sesi, j.konsultan 
        FROM pemesanan_suscatin p
        JOIN jadwal_suscatin j ON p.jadwal_id = j.id
        WHERE p.user_id = ?";
$stmt = $conn->prepare($sql);
$stmt->bind_param("i", $user_id);
$stmt->execute();
$result = $stmt->get_result();

$data = [];
while ($row = $result->fetch_assoc()) {
    $data[] = $row;
}

echo json_encode($data);
?>
