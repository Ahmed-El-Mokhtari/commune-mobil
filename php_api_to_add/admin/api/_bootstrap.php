<?php
// Fichier commun aux endpoints JSON utilisés par l'application Flutter.
// À placer dans : admin/api/_bootstrap.php
session_start();
include __DIR__ . '/../../create_db.php';   // définit $db (même base que le site web)

header('Content-Type: application/json; charset=utf-8');

function json_out($data, int $code = 200): void {
    http_response_code($code);
    echo json_encode($data, JSON_UNESCAPED_UNICODE);
    exit;
}

function require_login(?string $role = null): void {
    if (!isset($_SESSION['login'])) {
        json_out(['success' => false, 'error' => 'Non autorisé'], 401);
    }
    if ($role !== null && ($_SESSION['role'] ?? '') !== $role) {
        json_out(['success' => false, 'error' => 'Accès refusé'], 403);
    }
}

function read_json(): array {
    $d = json_decode(file_get_contents('php://input'), true);
    return is_array($d) ? $d : [];
}
