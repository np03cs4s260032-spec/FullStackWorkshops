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

    if ($username === '' || mb_strlen($username) > 50) {
        $error = 'Enter a valid username.';
    } elseif (strlen($password) < 8 || strlen($password) > 72) {
        $error = 'Password must be between 8 and 72 bytes.';
    } else {
        $stmt = $pdo->prepare(
            'SELECT id FROM users WHERE username = ?'
        );
        $stmt->execute([$username]);

        if ($stmt->fetch()) {
            $error = 'Username already exists.';
        } else {
            try {
                $hash = password_hash($password, PASSWORD_DEFAULT);

                $stmt = $pdo->prepare(
                    'INSERT INTO users (username, password) VALUES (?, ?)'
                );
                $stmt->execute([$username, $hash]);

                header('Location: login.php');
                exit;
            } catch (PDOException $e) {
                error_log($e->getMessage());
                $error = 'Registration failed. Please try again.';
            }
        }
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Register</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>

<header>
    <h1>Learning Platform</h1>
</header>

<main class="form-page">
    <h2>Register</h2>

    <?php if ($error): ?>
        <p class="errors"><?= e($error) ?></p>
    <?php endif; ?>

    <form method="post">
        <?= csrfField() ?>

        <label>Username</label>
        <input type="text" name="username"
               maxlength="50" value="<?= e($username) ?>" required>

        <label>Password</label>
        <input type="password" name="password"
               minlength="8" autocomplete="new-password" required>

        <button type="submit">Register</button>
    </form>

    <a href="login.php">Login</a>
    <a href="index.php">Home</a>
</main>

</body>
</html>