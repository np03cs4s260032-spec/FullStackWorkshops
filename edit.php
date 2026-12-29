<?php
require __DIR__ . '/auth_check.php';
require __DIR__ . '/connect.php';
require __DIR__ . '/functions.php';

$id = courseId();
$course = findCourse($pdo, $id);
$levels = $pdo->query('SELECT LevelID FROM CourseLevel ORDER BY LevelID')->fetchAll();
$errors = [];
$editing = true;

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    checkToken();
    $input = courseInput($pdo, $errors);
    $course['CourseName'] = $input['name'];
    $course['Description'] = $input['description'];
    $course['LevelID'] = $input['level'];
    $course['DurationWeeks'] = $input['weeks'];

    if (!$errors) {
        $image = uploadImage($errors);
        if (!$errors) {
            try {
                $stmt = $pdo->prepare(
                    'UPDATE Courses SET CourseName = ?, Description = ?, LevelID = ?,
                     DurationWeeks = ?, ImageFile = COALESCE(?, ImageFile) WHERE CourseID = ?'
                );
                $stmt->execute([$input['name'], $input['description'], $input['level'], $input['weeks'], $image, $id]);
                if ($image !== null) {
                    removeUpload($course['ImageFile']);
                }
                header('Location: index.php');
                exit;
            } catch (PDOException $e) {
                removeUpload($image);
                error_log($e->getMessage());
                $errors[] = 'The course could not be saved.';
            }
        }
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Learning Platform | Nitika</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
<header>
    <h1>Learning Platform</h1>
    <p>Created by Nitika Maharjan | Computing Student, Herald College</p>
</header>
<nav>
    <ul>
        <li><a href="index.php#courses">Courses</a></li>
        <li><a href="index.php#tutorials">Tutorials</a></li>
        <li><a href="index.php#media">Media</a></li>
        <li><a href="index.php#about">About Me</a></li>
        <?php if (isset($_SESSION['user_id'])): ?>
            <li><a href="add.php">Add Course</a></li>
            <li><?= e($_SESSION['username']) ?></li>
            <li>
                <form method="post" action="logout.php" class="logout-form">
                    <?= csrfField() ?>
                    <button type="submit">Logout</button>
                </form>
            </li>
        <?php else: ?>
            <li><a href="login.php">Login</a></li>
            <li><a href="register.php">Register</a></li>
        <?php endif; ?>
    </ul>
</nav>
<?php require __DIR__ . '/course-form.php'; ?>
<footer>
    <p>&copy; 2026 Learning Platform | Made by Nitika, Herald College (260032)</p>
</footer>
</body>
</html>