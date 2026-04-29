<?php
/**
 * Tutorial User Guide Backend - Entry Point
 * This file prevents 403 Forbidden errors at the root URL.
 */

// Allow CORS
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, POST, PUT, DELETE, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type, Authorization, X-Requested-With");

// Check if request specifically asks for JSON
$wantsJson = isset($_SERVER['HTTP_ACCEPT']) && strpos($_SERVER['HTTP_ACCEPT'], 'application/json') !== false;

if ($wantsJson) {
    header("Content-Type: application/json; charset=UTF-8");
    echo json_encode([
        "status" => "success",
        "message" => "Tutorial User Guide Backend is operational.",
        "timestamp" => date("Y-m-d H:i:s"),
        "environment" => getenv('ENVIRONMENT') ?: "production",
        "endpoints" => [
            "get_guides" => [
                "url" => "/get_guides.php",
                "methods" => ["GET"]
            ],
            "crud_guides" => [
                "url" => "/crud_guides.php",
                "methods" => ["POST", "OPTIONS"]
            ]
        ]
    ], JSON_PRETTY_PRINT);
    exit;
}

// Otherwise, render a beautiful HTML informational page
header("Content-Type: text/html; charset=UTF-8");
$env = htmlspecialchars(getenv('ENVIRONMENT') ?: "production");
$time = date("Y-m-d H:i:s");
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Guided Tour</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --bg-color: #0f172a;
            --text-color: #f8fafc;
            --card-bg: rgba(30, 41, 59, 0.7);
            --accent: #3b82f6;
            --get-color: #10b981;
            --post-color: #f59e0b;
        }
        body {
            font-family: 'Inter', sans-serif;
            background: var(--bg-color);
            color: var(--text-color);
            margin: 0;
            padding: 2rem;
            min-height: 100vh;
            background-image: 
                radial-gradient(at 0% 0%, rgba(59,130,246,0.15) 0px, transparent 50%),
                radial-gradient(at 100% 0%, rgba(16,185,129,0.15) 0px, transparent 50%);
        }
        .container { max-width: 900px; margin: 0 auto; }
        header { text-align: center; margin-bottom: 3rem; animation: fadeIn 1s ease-out; }
        .status-badge {
            display: inline-flex; align-items: center; gap: 0.5rem;
            background: rgba(16, 185, 129, 0.2); color: #34d399;
            padding: 0.5rem 1rem; border-radius: 9999px;
            font-weight: 500; font-size: 0.875rem; margin-bottom: 1rem;
            border: 1px solid rgba(16, 185, 129, 0.3);
        }
        .pulse {
            width: 8px; height: 8px; background: #10b981; border-radius: 50%;
            box-shadow: 0 0 0 0 rgba(16, 185, 129, 0.7); animation: pulse 2s infinite;
        }
        h1 {
            font-size: 2.5rem; margin: 0 0 1rem 0;
            background: linear-gradient(to right, #60a5fa, #34d399);
            -webkit-background-clip: text; -webkit-text-fill-color: transparent;
        }
        .subtitle { color: #94a3b8; }
        .card {
            background: var(--card-bg); backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.1); border-radius: 1rem;
            padding: 2rem; margin-bottom: 2rem;
            box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1);
            transition: transform 0.2s, box-shadow 0.2s;
            animation: slideUp 0.6s ease-out backwards;
            text-align: left;
        }
        .card:hover { transform: translateY(-2px); box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.2); }
        .endpoint-header {
            display: flex; align-items: center; gap: 1rem; margin-bottom: 1.5rem;
            border-bottom: 1px solid rgba(255,255,255,0.1); padding-bottom: 1rem;
            flex-wrap: wrap;
        }
        .method {
            padding: 0.25rem 0.75rem; border-radius: 0.5rem;
            font-weight: 700; font-size: 0.875rem; letter-spacing: 0.05em;
        }
        .method.get { background: rgba(16, 185, 129, 0.2); color: #34d399; }
        .method.post { background: rgba(245, 158, 11, 0.2); color: #fbbf24; }
        .method.options { background: rgba(107, 114, 128, 0.2); color: #9ca3af; }
        .url { font-family: monospace; font-size: 1.125rem; color: #e2e8f0; }
        .params { background: rgba(0,0,0,0.2); border-radius: 0.5rem; padding: 1rem; margin-top: 1rem; }
        .params h3 { margin-top: 0; font-size: 0.875rem; color: #94a3b8; text-transform: uppercase; }
        .param-row {
            display: grid; grid-template-columns: 150px 1fr; gap: 1rem;
            margin-bottom: 0.5rem; padding-bottom: 0.5rem;
            border-bottom: 1px dashed rgba(255,255,255,0.05);
        }
        .param-row:last-child { border-bottom: none; margin-bottom: 0; padding-bottom: 0; }
        .param-name { font-family: monospace; color: #60a5fa; }
        .param-desc { color: #cbd5e1; font-size: 0.9rem; line-height: 1.5; }
        code { background: rgba(255,255,255,0.1); padding: 0.1rem 0.3rem; border-radius: 0.25rem; }
        
        @keyframes pulse {
            0% { transform: scale(0.95); box-shadow: 0 0 0 0 rgba(16, 185, 129, 0.7); }
            70% { transform: scale(1); box-shadow: 0 0 0 10px rgba(16, 185, 129, 0); }
            100% { transform: scale(0.95); box-shadow: 0 0 0 0 rgba(16, 185, 129, 0); }
        }
        @keyframes slideUp { from { opacity: 0; transform: translateY(20px); } to { opacity: 1; transform: translateY(0); } }
        @keyframes fadeIn { from { opacity: 0; } to { opacity: 1; } }
    </style>
</head>
<body>
    <div class="container">
        <header>
            <div class="status-badge">
                <div class="pulse"></div>
                Backend is Operational
            </div>
            <h1>User Guided Tour API</h1>
        </header>

        <div class="card" style="animation-delay: 0.1s">
            <div class="endpoint-header">
                <span class="method get">GET</span>
                <span class="url">/get_guides.php</span>
            </div>
            <p style="color: #cbd5e1; margin-bottom: 1rem;">Retrieves a list of guides and objectives.</p>
            <div class="params">
                <h3>Query Parameters</h3>
                <div class="param-row">
                    <span class="param-name">objective_code</span>
                    <span class="param-desc">(Optional) The code of the specific objective to retrieve activities for.</span>
                </div>
                <div class="param-row">
                    <span class="param-name">project_code</span>
                    <span class="param-desc">(Optional) The code of the project to filter objectives by.</span>
                </div>
            </div>
        </div>

        <div class="card" style="animation-delay: 0.2s">
            <div class="endpoint-header">
                <div style="display: flex; gap: 0.5rem">
                    <span class="method post">POST</span>
                    <span class="method options">OPTIONS</span>
                </div>
                <span class="url">/crud_guides.php</span>
            </div>
            <p style="color: #cbd5e1; margin-bottom: 1rem;">Handles full administrative CRUD operations for Objectives and Activities.</p>
            <div class="params">
                <h3>JSON Payload Parameters</h3>
                <div class="param-row">
                    <span class="param-name">action</span>
                    <span class="param-desc"><strong>Required.</strong> Action to perform. Supported actions:<br>
                    <code>create_objective</code>, <code>update_objective</code>, <code>delete_objective</code>,<br>
                    <code>create_activity</code>, <code>update_activity</code>, <code>delete_activity</code></span>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
