<main class="form-page">
    <h2><?= $editing ? 'Edit Course' : 'Add Course' ?></h2>
    <?php if ($errors): ?>
        <ul class="errors">
            <?php foreach ($errors as $error): ?>
                <li><?= e($error) ?></li>
            <?php endforeach; ?>
        </ul>
    <?php endif; ?>

    <form method="post" enctype="multipart/form-data">
        <?= csrfField() ?>

        <label for="name">Course name</label>
        <input id="name" name="name" maxlength="100" value="<?= e($course['CourseName']) ?>" required>

        <label for="description">Description</label>
        <textarea id="description" name="description" maxlength="255" required><?= e($course['Description']) ?></textarea>

        <label for="level">Level</label>
        <select id="level" name="level" required>
            <option value="">Choose a level</option>
            <?php foreach ($levels as $level): ?>
                <option value="<?= e($level['LevelID']) ?>" <?= (string)$course['LevelID'] === (string)$level['LevelID'] ? 'selected' : '' ?>>
                    Level <?= e($level['LevelID']) ?>
                </option>
            <?php endforeach; ?>
        </select>

        <label for="weeks">Duration in weeks</label>
        <input type="number" id="weeks" name="weeks" min="1" value="<?= e($course['DurationWeeks']) ?>" required>

        <label for="file">Image (JPG, PNG or WEBP, maximum 2 MB)</label>
        <input type="file" id="file" name="file" accept="image/jpeg,image/png,image/webp">

        <button type="submit"><?= $editing ? 'Save changes' : 'Add' ?></button>
        <a href="index.php">Cancel</a>
    </form>
</main>
