<?php
require_once __DIR__ . '/functions.php';

$featuredCourses = [
    [
        'title' => 'Web Development',
        'description' => 'Learn HTML, CSS, Flexbox and Grid.',
        'image' => 'second.png.avif',
        'alt' => 'Web development course',
        'category' => ['Name' => 'Web Development', 'Level' => 'Beginner', 'Length' => 6],
    ],
    [
        'title' => 'Java',
        'description' => 'Learn classes, objects and inheritance.',
        'image' => 'Third.png.png',
        'alt' => 'Java programming course',
        'category' => ['Name' => 'Programming', 'Level' => 'Intermediate', 'Length' => 8],
    ],
    [
        'title' => 'Python',
        'description' => 'Learn variables, loops and functions.',
        'image' => 'Fourth.png.jpg',
        'alt' => 'Python programming course',
        'category' => ['Name' => 'Programming', 'Level' => 'Beginner', 'Length' => 5],
    ],
];

$beginnerCourses = getCoursesByLevel($featuredCourses, 'Beginner');
$courseSummaries = getCourseSummaries($featuredCourses);
$totalWeeks = getTotalWeeks($featuredCourses);
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Learning Platform | Nitika</title>
    <link rel="stylesheet" type="text/css" href="styles.css">
</head>
<body>
    <header>
        <h1>Learning Platform</h1>
        <p>Created by Nitika Maharjan | Computing Student, Herald College</p>
    </header>
    <nav aria-label="Main navigation">
        <ul>
            <li><a href="#courses">Courses</a></li>
            <li><a href="#tutorials">Tutorials</a></li>
            <li><a href="#media">Media</a></li>
            <li><a href="#about">About Me</a></li>
        </ul>
    </nav>

    <div class="layout">
        <main>
            <section id="courses">
                <h2>Courses</h2>
                <div class="cards">
                    <?php foreach ($featuredCourses as $course): ?>
                        <article>
                            <img src="<?= htmlspecialchars($course['image'], ENT_QUOTES, 'UTF-8') ?>" alt="<?= htmlspecialchars($course['alt'], ENT_QUOTES, 'UTF-8') ?>">
                            <h3><?= htmlspecialchars($course['title'], ENT_QUOTES, 'UTF-8') ?></h3>
                            <p><?= htmlspecialchars($course['description'], ENT_QUOTES, 'UTF-8') ?></p>
                            <p class="course-meta"><?= htmlspecialchars($course['category']['Level'], ENT_QUOTES, 'UTF-8') ?> · <?= formatDuration($course['category']['Length']) ?></p>
                        </article>
                    <?php endforeach; ?>
                </div>
            </section>

            <section id="beginner-courses">
                <h2>Beginner Courses</h2>
                <div class="cards">
                    <?php foreach ($beginnerCourses as $course): ?>
                        <article>
                            <img src="<?= htmlspecialchars($course['image'], ENT_QUOTES, 'UTF-8') ?>" alt="<?= htmlspecialchars($course['alt'], ENT_QUOTES, 'UTF-8') ?>">
                            <h3><?= htmlspecialchars($course['title'], ENT_QUOTES, 'UTF-8') ?></h3>
                            <p><?= htmlspecialchars($course['description'], ENT_QUOTES, 'UTF-8') ?></p>
                        </article>
                    <?php endforeach; ?>
                </div>
            </section>

            <section id="course-summary">
                <h2>Course at a glance</h2>
                <ul>
                    <?php foreach ($courseSummaries as $summary): ?>
                        <li><?= htmlspecialchars($summary, ENT_QUOTES, 'UTF-8') ?></li>
                    <?php endforeach; ?>
                </ul>
                <p class="total-time">Total study time: <?= $totalWeeks ?> weeks</p>
            </section>

            <section id="tutorials">
                <h2>Tutorials</h2>
                <article>
                    <h3>How to build a web page</h3>
                    <ol>
                        <li>Write the HTML structure.</li>
                        <li>Style it with CSS.</li>
                        <li>Use Flexbox and Grid for layout.</li>
                        <li>Add media queries.</li>
                    </ol>
                </article>
            </section>

            <section id="media">
                <h2>Media</h2>
                <figure>
                    <img src="first.png.webp" alt="Students learning in a class">
                    <figcaption>Students learning together</figcaption>
                </figure>
                <video controls>
                    <source src="video.mp4.mp4" type="video/mp4">
                    Your browser does not support the video element.
                </video>
                <audio controls>
                    <source src="audio.mp3.mp3" type="audio/mpeg">
                    Your browser does not support the audio element.
                </audio>
            </section>

            <section id="about">
                <h2>About Me</h2>
                <p>Hi, I am Nitika, a computing student at Herald College. I made this Learning Platform to share the resources I use while studying Java, Python and web development.</p>
                <ul>
                    <li>Name: Nitika</li>
                    <li>College: Herald College</li>
                    <li>Student ID: 260032</li>
                    <li>Module: 5CS045 Full Stack Web Development</li>
                    <li>Tools: Eclipse, Sublime Text, Unity</li>
                </ul>
            </section>
        </main>

        <aside>
            <h2>Student Details</h2>
            <p>Nitika Maharjan<br>Herald College<br>ID: 260032</p>
            <h2>Announcements</h2>
            <ul>
                <li>33% Off In HTML Course</li>
                <li>23% Off In Python Course</li>
                <li>13% Off In JAVA Course</li>
            </ul>
        </aside>
    </div>

    <footer>
        <p>&copy; 2026 Learning Platform | Made by Nitika, Herald College (260032)</p>
    </footer>
</body>
</html>
