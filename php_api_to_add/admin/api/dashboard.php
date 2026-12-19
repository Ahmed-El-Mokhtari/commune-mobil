<?php
// Statistiques + réponses. Mêmes calculs que dashboard.php (admin) et consultant.php (consultant).
require __DIR__ . '/_bootstrap.php';
require_login();
global $db;

$role = $_SESSION['role'] ?? 'admin';

if ($role === 'consultant') {
    $stmt = $db->query("SELECT * FROM users WHERE visible_to_consultant = 1 ORDER BY id DESC");
} else {
    $stmt = $db->query("SELECT * FROM users ORDER BY id DESC");
}
$users = $stmt->fetchAll(PDO::FETCH_ASSOC);

$allRatings = [];
$officeSet = [];
$officeAgg = [];
$monthly = [];
$commentsCount = 0;
$thisMonthCount = 0;
$curMonth = date('Y-m');
$bucketCounts = ['5' => 0, '4' => 0, '3' => 0, '1-2' => 0];
$outUsers = [];

foreach ($users as $u) {
    $ratings = json_decode($u['ratings'] ?? '[]', true);
    $ratings = is_array($ratings) ? array_values(array_filter($ratings, 'is_numeric')) : [];
    $improvements = json_decode($u['improvements'] ?? '[]', true);
    $improvements = is_array($improvements) ? array_values($improvements) : [];

    if (!empty($ratings)) {
        $avg = array_sum($ratings) / count($ratings);
        $allRatings = array_merge($allRatings, $ratings);

        $rounded = (int) round($avg);
        if ($rounded >= 5) $bucketCounts['5']++;
        elseif ($rounded == 4) $bucketCounts['4']++;
        elseif ($rounded == 3) $bucketCounts['3']++;
        else $bucketCounts['1-2']++;

        $month = substr($u['submitted_at'] ?? '', 0, 7);
        if ($month) {
            if (!isset($monthly[$month])) $monthly[$month] = [0, 0];
            $monthly[$month][0] += $avg;
            $monthly[$month][1] += 1;
            if ($month === $curMonth) $thisMonthCount++;
        }
        if (!empty($u['office'])) {
            if (!isset($officeAgg[$u['office']])) $officeAgg[$u['office']] = [0, 0];
            $officeAgg[$u['office']][0] += $avg;
            $officeAgg[$u['office']][1] += 1;
        }
    }
    if (!empty($u['office'])) $officeSet[$u['office']] = true;
    if (!empty(trim($u['comment'] ?? ''))) $commentsCount++;

    $outUsers[] = [
        'id' => (int) $u['id'],
        'name' => $u['name'],
        'email' => $u['email'],
        'age' => $u['age'],
        'sex' => $u['sex'],
        'office' => $u['office'],
        'ratings' => $ratings,
        'resolved' => $u['resolved'],
        'improvements' => $improvements,
        'comment' => $u['comment'],
        'submitted_at' => $u['submitted_at'],
        'visible_to_consultant' => (int) ($u['visible_to_consultant'] ?? 0),
    ];
}

$avgOverall = count($allRatings) ? round(array_sum($allRatings) / count($allRatings), 2) : 0;

ksort($monthly);
$monthly = array_slice($monthly, -6, 6, true);
$moisFr = ['01'=>'Jan','02'=>'Fév','03'=>'Mar','04'=>'Avr','05'=>'Mai','06'=>'Jui','07'=>'Jul','08'=>'Aoû','09'=>'Sep','10'=>'Oct','11'=>'Nov','12'=>'Déc'];
$monthLabels = [];
$monthValues = [];
foreach ($monthly as $m => $pair) {
    $parts = explode('-', $m);
    $monthLabels[] = $moisFr[$parts[1] ?? ''] ?? $m;
    $monthValues[] = round($pair[0] / $pair[1], 2);
}

$officeAvg = [];
foreach ($officeAgg as $office => $pair) {
    $officeAvg[] = ['office' => $office, 'avg' => round($pair[0] / $pair[1], 2)];
}
usort($officeAvg, fn($a, $b) => $b['avg'] <=> $a['avg']);
$officeAvg = array_slice($officeAvg, 0, 6);

$adminCount = null;
if ($role === 'admin') {
    $adminCount = (int) $db->query("SELECT COUNT(*) FROM admins")->fetchColumn();
}

json_out([
    'success' => true,
    'role' => $role,
    'email' => $_SESSION['login'],
    'total' => count($users),
    'avg_rating' => $avgOverall,
    'office_count' => count($officeSet),
    'comments_count' => $commentsCount,
    'this_month_count' => $thisMonthCount,
    'admin_count' => $adminCount,
    'month_labels' => $monthLabels,
    'month_values' => $monthValues,
    'buckets' => $bucketCounts,
    'office_avg' => $officeAvg,
    'users' => $outUsers,
]);
