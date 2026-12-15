CREATE TABLE CourseLevel (
    LevelID    INT         NOT NULL AUTO_INCREMENT,
    LevelName  VARCHAR(30) NOT NULL UNIQUE,
    PRIMARY KEY (LevelID)
);

CREATE TABLE Course (
    CourseID       INT          NOT NULL AUTO_INCREMENT,
    CourseName     VARCHAR(100) NOT NULL,
    Description    VARCHAR(255) NOT NULL,
    LevelID        INT          NOT NULL,
    DurationWeeks  INT          NOT NULL,
    ImageFile      VARCHAR(150) NULL,
    PRIMARY KEY (CourseID),
    CONSTRAINT fk_course_level
        FOREIGN KEY (LevelID) REFERENCES CourseLevel(LevelID)
);

CREATE TABLE Tutorial (
    TutorialID  INT          NOT NULL AUTO_INCREMENT,
    CourseID    INT          NOT NULL,
    Title       VARCHAR(150) NOT NULL,
    PRIMARY KEY (TutorialID),
    CONSTRAINT fk_tutorial_course
        FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

CREATE TABLE TutorialStep (
    StepID      INT          NOT NULL AUTO_INCREMENT,
    TutorialID  INT          NOT NULL,
    StepNumber  INT          NOT NULL,
    StepText    VARCHAR(255) NOT NULL,
    PRIMARY KEY (StepID),
    UNIQUE (TutorialID, StepNumber),
    CONSTRAINT fk_step_tutorial
        FOREIGN KEY (TutorialID) REFERENCES Tutorial(TutorialID)
);

CREATE TABLE Announcement (
    AnnouncementID   INT          NOT NULL AUTO_INCREMENT,
    CourseID         INT          NOT NULL,
    DiscountPercent  INT          NOT NULL,
    Message          VARCHAR(150) NOT NULL,
    PRIMARY KEY (AnnouncementID),
    CONSTRAINT fk_announcement_course
        FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);


INSERT INTO CourseLevel (LevelID, LevelName) VALUES
(1, 'Beginner'),
(2, 'Intermediate');

INSERT INTO Course (CourseID, CourseName, Description, LevelID, DurationWeeks, ImageFile) VALUES
(1, 'Web Development', 'Learn HTML, CSS, Flexbox and Grid.',       1, 6, 'second.png.avif'),
(2, 'Java',            'Learn classes, objects and inheritance.',  2, 8, 'Third.png.png'),
(3, 'Python',          'Learn variables, loops and functions.',    1, 5, 'Fourth.png.jpg');

-- Only Web Development has a tutorial. Java and Python have none yet,
-- which lets us demonstrate INNER JOIN vs LEFT JOIN.
INSERT INTO Tutorial (TutorialID, CourseID, Title) VALUES
(1, 1, 'How to build a web page');

INSERT INTO TutorialStep (StepID, TutorialID, StepNumber, StepText) VALUES
(1, 1, 1, 'Write the HTML structure.'),
(2, 1, 2, 'Style it with CSS.'),
(3, 1, 3, 'Use Flexbox and Grid for layout.'),
(4, 1, 4, 'Add media queries.');

INSERT INTO Announcement (AnnouncementID, CourseID, DiscountPercent, Message) VALUES
(1, 1, 33, '33% Off In HTML Course'),
(2, 3, 23, '23% Off In Python Course'),
(3, 2, 13, '13% Off In JAVA Course');



SELECT c.CourseName, l.LevelName, c.DurationWeeks
FROM Course c
INNER JOIN CourseLevel l ON c.LevelID = l.LevelID;

SELECT c.CourseName, t.Title AS TutorialTitle, s.StepNumber, s.StepText
FROM Course c
INNER JOIN Tutorial     t ON c.CourseID   = t.CourseID
INNER JOIN TutorialStep s ON t.TutorialID = s.TutorialID
ORDER BY s.StepNumber;

SELECT c.CourseName, t.Title AS TutorialTitle
FROM Course c
INNER JOIN Tutorial t ON c.CourseID = t.CourseID;

SELECT c.CourseName, t.Title AS TutorialTitle
FROM Course c
LEFT JOIN Tutorial t ON c.CourseID = t.CourseID;

SELECT c.CourseName, t.Title AS TutorialTitle, s.StepText
FROM Course c
LEFT JOIN Tutorial     t ON c.CourseID   = t.CourseID
LEFT JOIN TutorialStep s ON t.TutorialID = s.TutorialID
ORDER BY c.CourseID, s.StepNumber;

SELECT c.CourseName
FROM Course c
LEFT JOIN Tutorial t ON c.CourseID = t.CourseID
WHERE t.TutorialID IS NULL;
-- Expected: Java, Python


CREATE VIEW course_overview AS
SELECT c.CourseID,
       c.CourseName,
       l.LevelName,
       c.DurationWeeks,
       a.DiscountPercent
FROM Course c
INNER JOIN CourseLevel  l ON c.LevelID  = l.LevelID
INNER JOIN Announcement a ON c.CourseID = a.CourseID;

-- Test the view
SELECT * FROM course_overview;

SELECT CourseName, DurationWeeks
FROM course_overview
WHERE LevelName = 'Beginner';
-- Expected: Web Development, Python


SELECT c.CourseName, COUNT(t.TutorialID) AS TotalTutorials
FROM Course c
LEFT JOIN Tutorial t ON c.CourseID = t.CourseID
GROUP BY c.CourseID, c.CourseName
ORDER BY TotalTutorials DESC;

SELECT SUM(DurationWeeks) AS TotalWeeks
FROM Course;

SELECT l.LevelName, COUNT(*) AS NumCourses, SUM(c.DurationWeeks) AS TotalWeeks
FROM Course c
INNER JOIN CourseLevel l ON c.LevelID = l.LevelID
GROUP BY l.LevelID, l.LevelName;

SELECT l.LevelName, AVG(a.DiscountPercent) AS AvgDiscount
FROM Announcement a
INNER JOIN Course      c ON a.CourseID = c.CourseID
INNER JOIN CourseLevel l ON c.LevelID  = l.LevelID
GROUP BY l.LevelID, l.LevelName;

WITH StepCounts AS (
    SELECT t.CourseID, COUNT(s.StepID) AS StepCount
    FROM Tutorial t
    INNER JOIN TutorialStep s ON t.TutorialID = s.TutorialID
    GROUP BY t.CourseID
)
SELECT c.CourseName,
       COALESCE(sc.StepCount, 0) AS StepCount
FROM Course c
LEFT JOIN StepCounts sc ON c.CourseID = sc.CourseID
ORDER BY StepCount DESC;

WITH TutorialCounts AS (
    SELECT CourseID, COUNT(*) AS TutorialCount
    FROM Tutorial
    GROUP BY CourseID
)
SELECT * FROM TutorialCounts;
