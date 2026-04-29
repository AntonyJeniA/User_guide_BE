<?php
require_once 'db.php';

// Enable error reporting for debugging
error_reporting(E_ALL);
ini_set('display_errors', 1);

$objective_code = isset($_GET['objective_code']) ? $_GET['objective_code'] : null;

try {
    if ($objective_code) {
        $stmt = $conn->prepare("SELECT * FROM ug_tour_objective WHERE code = :code");
        $stmt->execute(['code' => $objective_code]);
        $guide = $stmt->fetch(PDO::FETCH_ASSOC);

        if ($guide) {
            $stmt_act = $conn->prepare("SELECT * FROM ug_ui_tour_config WHERE ug_tour_objective = :code AND is_deleted = 0 ORDER BY sort_order ASC");
            $stmt_act->execute(['code' => $objective_code]);
            $guide['activities'] = $stmt_act->fetchAll(PDO::FETCH_ASSOC);
            echo json_encode($guide);
        } else {
            echo json_encode(["status" => "error", "message" => "Guide not found for code: $objective_code"]);
        }
    } else {
        $project_code = isset($_GET['project_code']) ? $_GET['project_code'] : null;
        
        if ($project_code) {
            $stmt = $conn->prepare("SELECT * FROM ug_tour_objective WHERE project_code = :project_code AND is_deleted = 0 ORDER BY id DESC");
            $stmt->execute(['project_code' => $project_code]);
        } else {
            $stmt = $conn->prepare("SELECT * FROM ug_tour_objective WHERE is_deleted = 0 ORDER BY id DESC");
            $stmt->execute();
        }
        
        $guides = $stmt->fetchAll(PDO::FETCH_ASSOC);

        if (!$guides) {
            echo json_encode([]);
        } else {
            echo json_encode($guides);
        }
    }
} catch (Exception $e) {
    http_response_code(500);
    echo json_encode(["status" => "error", "message" => $e->getMessage()]);
}
?>