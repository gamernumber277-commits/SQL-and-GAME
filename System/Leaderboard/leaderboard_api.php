<?php
include '../Login/config.php';

header('Content-Type: application/json');

$action = $_GET['action'] ?? '';

function ensureLeaderboardTable(mysqli $conn, string $table): void {
    $createTable = "CREATE TABLE IF NOT EXISTS $table (
        id INT AUTO_INCREMENT PRIMARY KEY,
        user_id INT NOT NULL,
        username VARCHAR(255) NOT NULL,
        user_id_number VARCHAR(50) NOT NULL,
        time_recorded VARCHAR(50) NOT NULL,
        level_reached INT NULL DEFAULT NULL,
        time_seconds DECIMAL(10,2) NULL DEFAULT NULL,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    )";
    $conn->query($createTable);

    $columns = [];
    $result = $conn->query("SHOW COLUMNS FROM $table");
    if ($result) {
        while ($row = $result->fetch_assoc()) {
            $columns[] = $row['Field'];
        }
    }

    if (!in_array('level_reached', $columns, true)) {
        $conn->query("ALTER TABLE $table ADD COLUMN level_reached INT NULL DEFAULT NULL AFTER time_recorded");
    }

    if (!in_array('time_seconds', $columns, true)) {
        $conn->query("ALTER TABLE $table ADD COLUMN time_seconds DECIMAL(10,2) NULL DEFAULT NULL AFTER level_reached");
        $conn->query("UPDATE $table SET time_seconds = CAST(REPLACE(time_recorded, 's', '') AS DECIMAL(10,2)) WHERE time_seconds IS NULL");
    }
}

function parseTimeSeconds(string $time): ?float {
    if (preg_match('/([0-9]+(?:\.[0-9]+)?)/', $time, $matches)) {
        return (float) $matches[1];
    }
    return null;
}

if ($action === 'get') {
    $game = $_GET['game'] ?? 'maze';
    
    // Validate game name
    $allowed_games = ['maze', 'iqgame', 'platform'];
    if (!in_array(strtolower($game), $allowed_games)) {
        echo json_encode(['ok' => false, 'error' => 'Invalid game']);
        exit;
    }
    
    $game = strtolower($game);
    
    $table = "leaderboard_$game";
    ensureLeaderboardTable($conn, $table);
    
    $orderBy = "COALESCE(time_seconds, CAST(REPLACE(time_recorded, 's', '') AS DECIMAL(10,2))) ASC, created_at ASC";

    $stmt = $conn->prepare("
        SELECT
            username,
            user_id,
            user_id_number,
            COALESCE(NULLIF(user_id_number, ''), CAST(user_id AS CHAR)) AS display_id,
            time_recorded,
            level_reached,
            time_seconds,
            created_at
        FROM $table
        ORDER BY $orderBy
        LIMIT 50
    ");
    $stmt->execute();
    $result = $stmt->get_result();
    
    $leaderboard = [];
    while ($row = $result->fetch_assoc()) {
        $leaderboard[] = $row;
    }
    
    echo json_encode(['ok' => true, 'leaderboard' => $leaderboard]);
    exit;
}

if ($action === 'add') {
    $game = $_GET['game'] ?? '';
    $time = $_POST['time'] ?? '';
    $level_reached = isset($_POST['level']) ? (int) $_POST['level'] : null;
    $time_seconds = isset($_POST['time_seconds']) ? (float) $_POST['time_seconds'] : parseTimeSeconds($time);
    
    // Validate game name
    $allowed_games = ['maze', 'iqgame', 'platform'];
    if (!in_array(strtolower($game), $allowed_games)) {
        echo json_encode(['ok' => false, 'error' => 'Invalid game']);
        exit;
    }
    
    $game = strtolower($game);
    
    // Get user session data
    session_start();
    $user_id = $_SESSION['user_id'] ?? 0;
    $username = $_SESSION['username'] ?? 'Guest';
    $user_id_number = $_SESSION['user_id_number'] ?? '';
    
    if ($user_id === 0) {
        echo json_encode(['ok' => false, 'error' => 'Not logged in']);
        exit;
    }

    if ($time === '') {
        echo json_encode(['ok' => false, 'error' => 'Missing time']);
        exit;
    }
    
    $table = "leaderboard_$game";
    ensureLeaderboardTable($conn, $table);
    
    $saved_id_value = $user_id_number !== '' ? $user_id_number : (string) $user_id;
    $stmt = $conn->prepare("INSERT INTO $table (user_id, username, user_id_number, time_recorded, level_reached, time_seconds) VALUES (?, ?, ?, ?, ?, ?)");
    $stmt->bind_param("isssid", $user_id, $username, $saved_id_value, $time, $level_reached, $time_seconds);
    
    if ($stmt->execute()) {
        echo json_encode(['ok' => true]);
    } else {
        echo json_encode(['ok' => false, 'error' => $stmt->error]);
    }
    exit;
}

echo json_encode(['ok' => false, 'error' => 'Invalid action']);
?>

