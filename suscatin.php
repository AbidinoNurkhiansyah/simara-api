<?php
header('Content-Type: application/json');
include 'config.php';

// Get Suscatin Sessions
if ($_SERVER['REQUEST_METHOD'] === 'GET') {
    $query = "SELECT * FROM suscatin_sessions";
    $result = $conn->query($query);
    $sessions = $result->fetch_all(MYSQLI_ASSOC);
    echo json_encode($sessions);
}

// Book Suscatin Session
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $data = json_decode(file_get_contents('php://input'), true);
    $query = "INSERT INTO suscatin_bookings (user_id, session_id, booking_date) VALUES (?, ?, NOW())";
    $stmt = $conn->prepare($query);
    $stmt->bind_param("ii", $data['user_id'], $data['session_id']);
    $success = $stmt->execute();
    echo json_encode(['success' => $success]);
}
?>