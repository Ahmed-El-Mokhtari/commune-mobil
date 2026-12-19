<?php
// Gestion des comptes (même logique que admins.php). Réservé aux admins.
require __DIR__ . '/_bootstrap.php';
require_login('admin');
global $db;

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $in = read_json();
    $action = $in['action'] ?? '';

    if ($action === 'add') {
        $newEmail = trim($in['email'] ?? '');
        $newPass  = $in['password'] ?? '';
        $newRole  = ($in['role'] ?? 'admin') === 'consultant' ? 'consultant' : 'admin';

        if (!filter_var($newEmail, FILTER_VALIDATE_EMAIL)) {
            json_out(['success' => false, 'error' => 'البريد الإلكتروني غير صالح.'], 422);
        }
        if (strlen($newPass) < 4) {
            json_out(['success' => false, 'error' => 'كلمة المرور يجب أن تحتوي على 4 أحرف على الأقل.'], 422);
        }
        try {
            $stmt = $db->prepare("INSERT INTO admins (email, password, role) VALUES (?, ?, ?)");
            $stmt->execute([$newEmail, md5($newPass), $newRole]);
            json_out(['success' => true, 'message' => 'تمت إضافة الحساب بنجاح.']);
        } catch (PDOException $e) {
            json_out(['success' => false, 'error' => 'هذا البريد الإلكتروني مسجل بالفعل.'], 422);
        }
    }

    if ($action === 'delete') {
        $delId = (int) ($in['id'] ?? 0);
        $q = $db->prepare("SELECT id FROM admins WHERE email = ?");
        $q->execute([$_SESSION['login']]);
        $myId = (int) $q->fetchColumn();

        if ($delId === $myId) {
            json_out(['success' => false, 'error' => 'لا يمكنك حذف حسابك الخاص وأنت متصل به.'], 422);
        }
        $db->prepare("DELETE FROM admins WHERE id = ?")->execute([$delId]);
        json_out(['success' => true, 'message' => 'تم حذف الحساب.']);
    }

    json_out(['success' => false, 'error' => 'Action inconnue'], 400);
}

$accounts = $db->query("SELECT id, email, role FROM admins ORDER BY id")->fetchAll(PDO::FETCH_ASSOC);
foreach ($accounts as &$a) { $a['id'] = (int) $a['id']; }
json_out(['success' => true, 'accounts' => $accounts]);
