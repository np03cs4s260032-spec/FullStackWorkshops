<?php
require_once __DIR__ . '/session_config.php';
require __DIR__ . '/connect.php';
require __DIR__ . '/functions.php';

$error = '';
$username = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    checkToken();

    $username = trim($_POST['username'] ?? '');
    $password = $_POST['password'] ?? '';

    $stmt = $pdo->prepare(
        'SELECT id, username, password FROM users WHERE username = ?'
    );
    $stmt->execute([$username]);

    $user = $stmt->fetch();

    if ($user && strlen($password) <= 72 &&
        password_verify($password, $user['password'])) {

        session_regenerate_id(true);

        $_SESSION['user_id'] = $user['id'];
        $_SESSION['username'] = $user['username'];

        header('Location: index.php');
        exit;
    }

    $error = 'Incorrect username or password.';
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>

<header>
    <h1>Learning Platform</h1>
</header>

<main class="form-page">
    <h2>Login</h2>

    <?php if ($error): ?>
        <p class="errors"><?= e($error) ?></p>
    <?php endif; ?>

    <form method="post">
        <?= csrfField() ?>

        <label>Username</label>
        <input type="text" name="username"
               value="<?= e($username) ?>" required>

        <label>Password</label>
        <input type="password" name="password"
               autocomplete="current-password" required>

        <button type="submit">Login</button>
    </form>

    <a href="register.php">Register</a>
    <a href="index.php">Home</a>
</main>

</body>
</html>