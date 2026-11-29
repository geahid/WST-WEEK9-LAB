<?php
declare(strict_types=1);

// XAMPP defaults: user "root", empty password. Change these on a real server.
$dsn  = 'mysql:host=127.0.0.1;dbname=wst_lib;charset=utf8mb4';
$user = 'root';
$pass = '';

// Escape every value before it goes into HTML.
function h(?string $value): string
{
    return htmlspecialchars((string) $value, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');
}

$rows  = [];
$error = null;

try {
    $pdo = new PDO($dsn, $user, $pass, [
        PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        PDO::ATTR_EMULATE_PREPARES   => false,
    ]);

    $stmt = $pdo->prepare(
        'SELECT m.name, l.book_title, l.due_date
         FROM members AS m
         JOIN loans   AS l ON l.member_id = m.id
         ORDER BY m.name, l.due_date'
    );
    $stmt->execute();
    $rows = $stmt->fetchAll();
} catch (PDOException $e) {
    error_log($e->getMessage());          // details go to the server log, not the browser
    $error = 'Could not load loans. Check that MySQL is running and wst_lib exists.';
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Library Loans</title>
  <style>
    body { font-family: system-ui, sans-serif; max-width: 42rem; margin: 2rem auto; padding: 0 1rem; }
    table { width: 100%; border-collapse: collapse; }
    th, td { text-align: left; padding: .6rem .8rem; border-bottom: 1px solid #ccc; }
    th { background: #f2f2f2; }
    .error { color: #b00020; }
  </style>
</head>
<body>
  <h1>Library Loans</h1>

  <?php if ($error !== null): ?>
    <p class="error"><?= h($error) ?></p>
  <?php elseif (!$rows): ?>
    <p>No loans yet.</p>
  <?php else: ?>
    <table>
      <thead>
        <tr><th>Member</th><th>Book</th><th>Due date</th></tr>
      </thead>
      <tbody>
        <?php foreach ($rows as $row): ?>
          <tr>
            <td><?= h($row['name']) ?></td>
            <td><?= h($row['book_title']) ?></td>
            <td><?= h($row['due_date']) ?></td>
          </tr>
        <?php endforeach; ?>
      </tbody>
    </table>
  <?php endif; ?>
</body>
</html>
