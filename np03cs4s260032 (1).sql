-- phpMyAdmin SQL Dump
-- version 5.2.3deb1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 15, 2026 at 05:36 AM
-- Server version: 11.8.6-MariaDB-5ubuntu0.1 from Ubuntu
-- PHP Version: 8.5.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `np03cs4s260032`
--

-- --------------------------------------------------------

--
-- Table structure for table `Announcement`
--

CREATE TABLE `Announcement` (
  `AnnouncementID` int(11) NOT NULL,
  `CourseID` int(11) NOT NULL,
  `DiscountPercent` int(11) NOT NULL,
  `Message` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `Announcement`
--

INSERT INTO `Announcement` (`AnnouncementID`, `CourseID`, `DiscountPercent`, `Message`) VALUES
(1, 1, 33, '33% Off In HTML Course'),
(2, 3, 23, '23% Off In Python Course'),
(3, 2, 13, '13% Off In JAVA Course');

-- --------------------------------------------------------

--
-- Table structure for table `Course`
--

CREATE TABLE `Course` (
  `CourseID` int(11) NOT NULL,
  `CourseName` varchar(100) NOT NULL,
  `Description` varchar(255) NOT NULL,
  `LevelID` int(11) NOT NULL,
  `DurationWeeks` int(11) NOT NULL,
  `ImageFile` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `Course`
--

INSERT INTO `Course` (`CourseID`, `CourseName`, `Description`, `LevelID`, `DurationWeeks`, `ImageFile`) VALUES
(1, 'Web Development', 'Learn HTML, CSS, Flexbox and Grid.', 1, 6, 'second.png.avif'),
(2, 'Java', 'Learn classes, objects and inheritance.', 2, 8, 'Third.png.png'),
(3, 'Python', 'Learn variables, loops and functions.', 1, 5, 'Fourth.png.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `CourseLevel`
--

CREATE TABLE `CourseLevel` (
  `LevelID` int(11) NOT NULL,
  `LevelName` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `CourseLevel`
--

INSERT INTO `CourseLevel` (`LevelID`, `LevelName`) VALUES
(1, 'Beginner'),
(2, 'Intermediate');

-- --------------------------------------------------------

--
-- Stand-in structure for view `course_overview`
-- (See below for the actual view)
--
CREATE TABLE `course_overview` (
`CourseID` int(11)
,`CourseName` varchar(100)
,`LevelName` varchar(30)
,`DurationWeeks` int(11)
,`DiscountPercent` int(11)
);

-- --------------------------------------------------------

--
-- Table structure for table `Tutorial`
--

CREATE TABLE `Tutorial` (
  `TutorialID` int(11) NOT NULL,
  `CourseID` int(11) NOT NULL,
  `Title` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `Tutorial`
--

INSERT INTO `Tutorial` (`TutorialID`, `CourseID`, `Title`) VALUES
(1, 1, 'How to build a web page');

-- --------------------------------------------------------

--
-- Table structure for table `TutorialStep`
--

CREATE TABLE `TutorialStep` (
  `StepID` int(11) NOT NULL,
  `TutorialID` int(11) NOT NULL,
  `StepNumber` int(11) NOT NULL,
  `StepText` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `TutorialStep`
--

INSERT INTO `TutorialStep` (`StepID`, `TutorialID`, `StepNumber`, `StepText`) VALUES
(1, 1, 1, 'Write the HTML structure.'),
(2, 1, 2, 'Style it with CSS.'),
(3, 1, 3, 'Use Flexbox and Grid for layout.'),
(4, 1, 4, 'Add media queries.');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `Announcement`
--
ALTER TABLE `Announcement`
  ADD PRIMARY KEY (`AnnouncementID`),
  ADD KEY `fk_announcement_course` (`CourseID`);

--
-- Indexes for table `Course`
--
ALTER TABLE `Course`
  ADD PRIMARY KEY (`CourseID`),
  ADD KEY `fk_course_level` (`LevelID`);

--
-- Indexes for table `CourseLevel`
--
ALTER TABLE `CourseLevel`
  ADD PRIMARY KEY (`LevelID`),
  ADD UNIQUE KEY `LevelName` (`LevelName`);

--
-- Indexes for table `Tutorial`
--
ALTER TABLE `Tutorial`
  ADD PRIMARY KEY (`TutorialID`),
  ADD KEY `fk_tutorial_course` (`CourseID`);

--
-- Indexes for table `TutorialStep`
--
ALTER TABLE `TutorialStep`
  ADD PRIMARY KEY (`StepID`),
  ADD UNIQUE KEY `TutorialID` (`TutorialID`,`StepNumber`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `Announcement`
--
ALTER TABLE `Announcement`
  MODIFY `AnnouncementID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `Course`
--
ALTER TABLE `Course`
  MODIFY `CourseID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `CourseLevel`
--
ALTER TABLE `CourseLevel`
  MODIFY `LevelID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `Tutorial`
--
ALTER TABLE `Tutorial`
  MODIFY `TutorialID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `TutorialStep`
--
ALTER TABLE `TutorialStep`
  MODIFY `StepID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

-- --------------------------------------------------------

--
-- Structure for view `course_overview`
--
DROP TABLE IF EXISTS `course_overview`;

CREATE ALGORITHM=UNDEFINED DEFINER=`np03cs4s260032`@`localhost` SQL SECURITY DEFINER VIEW `course_overview`  AS SELECT `c`.`CourseID` AS `CourseID`, `c`.`CourseName` AS `CourseName`, `l`.`LevelName` AS `LevelName`, `c`.`DurationWeeks` AS `DurationWeeks`, `a`.`DiscountPercent` AS `DiscountPercent` FROM ((`Course` `c` join `CourseLevel` `l` on(`c`.`LevelID` = `l`.`LevelID`)) join `Announcement` `a` on(`c`.`CourseID` = `a`.`CourseID`)) ;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `Announcement`
--
ALTER TABLE `Announcement`
  ADD CONSTRAINT `fk_announcement_course` FOREIGN KEY (`CourseID`) REFERENCES `Course` (`CourseID`);

--
-- Constraints for table `Course`
--
ALTER TABLE `Course`
  ADD CONSTRAINT `fk_course_level` FOREIGN KEY (`LevelID`) REFERENCES `CourseLevel` (`LevelID`);

--
-- Constraints for table `Tutorial`
--
ALTER TABLE `Tutorial`
  ADD CONSTRAINT `fk_tutorial_course` FOREIGN KEY (`CourseID`) REFERENCES `Course` (`CourseID`);

--
-- Constraints for table `TutorialStep`
--
ALTER TABLE `TutorialStep`
  ADD CONSTRAINT `fk_step_tutorial` FOREIGN KEY (`TutorialID`) REFERENCES `Tutorial` (`TutorialID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
