<?php
// Connexion admin / consultant (même logique que login.php et consultant_login.php)
require __DIR__ . '/_bootstrap.php';
global $db;

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    json_out(['success' => false, 'error' => 'Méthode non autorisée'], 405);
}

$in       = read_json();
$email    = trim($in['email'] ?? '');
$password = md5($in['password'] ?? '');
$role     = ($in['role'] ?? 'admin') === 'consultant' ? 'consultant' : 'admin';

$stmt = $db->prepare("SELECT * FROM admins WHERE email = :email AND password = :pass AND role = :role");
$stmt->execute(['email' => $email, 'pass' => $password, 'role' => $role]);
$account = $stmt->fetch(PDO::FETCH_ASSOC);

if ($account) {
    $_SESSION['login'] = $account['email'];
    $_SESSION['role']  = $role;
    json_out(['success' => true, 'email' => $account['email'], 'role' => $role]);
}

json_out(['success' => false, 'error' => 'Email ou mot de passe incorrect.'], 401);
