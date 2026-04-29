<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Headers: *");
header("Access-Control-Allow-Methods: GET, POST, PUT, DELETE, OPTIONS");

$method = $_SERVER['REQUEST_METHOD'];
if ($method === 'OPTIONS') {
    http_response_code(200);
    exit();
}

require_once 'db.php';

error_reporting(E_ALL);
ini_set('display_errors', 1);

$input = json_decode(file_get_contents('php://input'), true);
$action = isset($_GET['action']) ? $_GET['action'] : (isset($input['action']) ? $input['action'] : null);

try {
    if ($action === 'create_objective') {
        $stmt = $conn->prepare("INSERT INTO ug_tour_objective (code, project_code, objective, remarks, created_by, updated_by, created_at, updated_at, is_deleted) VALUES (:code, :project_code, :objective, :remarks, 1, 1, NOW(), NOW(), 0)");
        $stmt->execute([
            'code' => $input['code'],
            'project_code' => $input['project_code'],
            'objective' => $input['objective'],
            'remarks' => $input['remarks']
        ]);
        echo json_encode(['status' => 'success', 'id' => $conn->lastInsertId()]);
    }
    elseif ($action === 'update_objective') {
        $stmt = $conn->prepare("UPDATE ug_tour_objective SET code = :code, project_code = :project_code, objective = :objective, remarks = :remarks, updated_at = NOW(), updated_by = 1 WHERE id = :id");
        $stmt->execute([
            'code' => $input['code'],
            'project_code' => $input['project_code'],
            'objective' => $input['objective'],
            'remarks' => $input['remarks'],
            'id' => $input['id']
        ]);
        echo json_encode(['status' => 'success']);
    }
    elseif ($action === 'delete_objective') {
        // Hard delete: optionally delete children, then delete objective
        $s = $conn->prepare("SELECT code FROM ug_tour_objective WHERE id = :id");
        $s->execute(['id' => $input['id']]);
        $obj = $s->fetch(PDO::FETCH_ASSOC);
        if ($obj) {
            $s2 = $conn->prepare("DELETE FROM ug_ui_tour_config WHERE ug_tour_objective = :code");
            $s2->execute(['code' => $obj['code']]);
            
            $stmt = $conn->prepare("DELETE FROM ug_tour_objective WHERE id = :id");
            $stmt->execute(['id' => $input['id']]);
        }
        echo json_encode(['status' => 'success']);
    }
    elseif ($action === 'create_activity') {
        $stmt = $conn->prepare("INSERT INTO ug_ui_tour_config (code, ug_tour_objective, target_id, title, description, shape, padding, radius, align, show_hand, sort_order, sample_value, created_by, updated_by, created_at, updated_at, is_deleted) VALUES (:code, :ug_tour_objective, :target_id, :title, :description, :shape, :padding, :radius, :align, :show_hand, :sort_order, :sample_value, 1, 1, NOW(), NOW(), 0)");
        $stmt->execute([
            'code' => $input['code'],
            'ug_tour_objective' => $input['ug_tour_objective'],
            'target_id' => $input['target_id'],
            'title' => $input['title'],
            'description' => $input['description'],
            'shape' => $input['shape'],
            'padding' => $input['padding'],
            'radius' => $input['radius'],
            'align' => $input['align'],
            'show_hand' => $input['show_hand'],
            'sort_order' => $input['sort_order'],
            'sample_value' => $input['sample_value']
        ]);
        echo json_encode(['status' => 'success', 'id' => $conn->lastInsertId()]);
    }
    elseif ($action === 'update_activity') {
        $stmt = $conn->prepare("UPDATE ug_ui_tour_config SET code = :code, ug_tour_objective = :ug_tour_objective, target_id = :target_id, title = :title, description = :description, shape = :shape, padding = :padding, radius = :radius, align = :align, show_hand = :show_hand, sort_order = :sort_order, sample_value = :sample_value, updated_at = NOW(), updated_by = 1 WHERE id = :id");
        $stmt->execute([
            'code' => $input['code'],
            'ug_tour_objective' => $input['ug_tour_objective'],
            'target_id' => $input['target_id'],
            'title' => $input['title'],
            'description' => $input['description'],
            'shape' => $input['shape'],
            'padding' => $input['padding'],
            'radius' => $input['radius'],
            'align' => $input['align'],
            'show_hand' => $input['show_hand'],
            'sort_order' => $input['sort_order'],
            'sample_value' => $input['sample_value'],
            'id' => $input['id']
        ]);
        echo json_encode(['status' => 'success']);
    }
    elseif ($action === 'delete_activity') {
        $stmt = $conn->prepare("DELETE FROM ug_ui_tour_config WHERE id = :id");
        $stmt->execute(['id' => $input['id']]);
        echo json_encode(['status' => 'success']);
    }
    else {
        echo json_encode(['status' => 'error', 'message' => 'Invalid action']);
    }
} catch (Exception $e) {
    http_response_code(500);
    echo json_encode(["status" => "error", "message" => $e->getMessage()]);
}
?>
