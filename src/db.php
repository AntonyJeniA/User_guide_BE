<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Headers: *");
header("Content-Type: application/json; charset=UTF-8");

// Use Environment Variables for Docker compatibility
$host = getenv('DB_HOST') ?: "mnserviceproviders.com";
$port = getenv('DB_PORT') ?: "3306";
$db_name = getenv('DB_NAME') ?: "devpurtainet_khaam";
$username = getenv('DB_USER') ?: "devpurtainet_admin_usr";
$password = getenv('DB_PASS') ?: "rl~y5+1l8)[q;3D";

try {
    $conn = new PDO("mysql:host=" . $host . ";port=" . $port . ";dbname=" . $db_name, $username, $password);
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch (PDOException $exception) {
    http_response_code(500);
    echo json_encode([
        "status" => "error",
        "message" => "Database connection failed. Please check credentials.",
        "details" => $exception->getMessage()
    ]);
    exit();
}
?>