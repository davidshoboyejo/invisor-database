-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: student.computing.dcu.ie
-- Generation Time: Apr 02, 2026 at 03:07 PM
-- Server version: 10.5.29-MariaDB-0+deb11u1-log
-- PHP Version: 8.3.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `2026_db_group_12`
--

-- --------------------------------------------------------

--
-- Table structure for table `content_ideas`
--

CREATE TABLE `content_ideas` (
  `idea_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `content_ideas`
--

INSERT INTO `content_ideas` (`idea_id`, `user_id`, `title`, `description`, `created_at`) VALUES
(1, 1, 'Fitness TikTok Idea', 'Quick workout tips for beginners', '2026-03-31 10:00:00'),
(2, 2, 'Study Reel Idea', '5 study hacks for university students', '2026-03-31 10:15:00'),
(3, 3, 'Motivation Post Idea', 'Daily motivation quote with caption', '2026-03-31 10:30:00'),
(5, 2, 'Study Reel Idea', '5 study hacks for university students', '2026-03-31 10:15:00'),
(6, 1, 'Gym Reel', 'Workout tips', '2026-04-02 15:56:12'),
(7, 2, 'Study Tips', 'Exam hacks', '2026-04-02 15:56:12'),
(8, 3, 'Motivation Clip', 'Daily quotes', '2026-04-02 15:56:12'),
(9, 4, 'Morning Routine', 'Healthy habits', '2026-04-02 15:56:12'),
(10, 5, 'Travel Vlog', 'Top destinations', '2026-04-02 15:56:12'),
(11, 6, 'Food Review', 'Best burgers', '2026-04-02 15:56:12'),
(12, 7, 'Tech Review', 'iPhone tips', '2026-04-02 15:56:12'),
(13, 8, 'Gaming Clip', 'Best plays', '2026-04-02 15:56:12'),
(14, 9, 'Finance Tips', 'Saving money', '2026-04-02 15:56:12'),
(15, 10, 'Fashion Reel', 'Outfit ideas', '2026-04-02 15:56:12'),
(16, 1, 'Home Workout', 'No equipment', '2026-04-02 15:56:12'),
(17, 2, 'Note Taking', 'Study methods', '2026-04-02 15:56:12'),
(18, 3, 'Mindset Tips', 'Stay focused', '2026-04-02 15:56:12'),
(19, 4, 'Productivity', 'Time hacks', '2026-04-02 15:56:12'),
(20, 5, 'Daily Routine', 'Morning habits', '2026-04-02 15:56:12');

-- --------------------------------------------------------

--
-- Table structure for table `content_idea_niches`
--

CREATE TABLE `content_idea_niches` (
  `idea_id` int(11) NOT NULL,
  `niche_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `content_idea_niches`
--

INSERT INTO `content_idea_niches` (`idea_id`, `niche_id`) VALUES
(1, 1),
(2, 2),
(3, 3),
(5, 1),
(6, 1),
(7, 1),
(8, 1),
(9, 1),
(10, 1),
(11, 1),
(12, 1),
(13, 1),
(14, 1),
(15, 1),
(16, 1),
(17, 1),
(18, 1),
(19, 1),
(20, 1);

-- --------------------------------------------------------

--
-- Table structure for table `content_idea_platforms`
--

CREATE TABLE `content_idea_platforms` (
  `idea_id` int(11) NOT NULL,
  `platform_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `content_idea_platforms`
--

INSERT INTO `content_idea_platforms` (`idea_id`, `platform_id`) VALUES
(1, 1),
(1, 2),
(2, 2),
(5, 1),
(6, 1),
(7, 1),
(8, 1),
(9, 1),
(10, 1),
(11, 1),
(12, 1),
(13, 1),
(14, 1),
(15, 1),
(16, 1),
(17, 1),
(18, 1),
(19, 1),
(20, 1);

-- --------------------------------------------------------

--
-- Table structure for table `content_niches`
--

CREATE TABLE `content_niches` (
  `niche_id` int(11) NOT NULL,
  `niche_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `content_niches`
--

INSERT INTO `content_niches` (`niche_id`, `niche_name`) VALUES
(1, 'Fitness'),
(2, 'Education'),
(3, 'Motivation');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `payment_id` int(11) NOT NULL,
  `subscription_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `payment_amount` decimal(10,2) NOT NULL,
  `payment_date` date NOT NULL,
  `payment_method` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`payment_id`, `subscription_id`, `user_id`, `payment_amount`, `payment_date`, `payment_method`) VALUES
(13, 1, 1, 9.99, '2026-03-01', 'card'),
(14, 1, 1, 9.99, '2026-04-01', 'card'),
(15, 2, 2, 19.99, '2026-03-02', 'card'),
(16, 2, 2, 19.99, '2026-04-02', 'card'),
(17, 3, 3, 99.99, '2026-01-01', 'card'),
(18, 3, 3, 99.99, '2026-02-01', 'card'),
(19, 1, 4, 9.99, '2026-03-05', 'card'),
(20, 2, 5, 19.99, '2026-03-06', 'card'),
(21, 1, 6, 9.99, '2026-03-07', 'card'),
(22, 2, 7, 19.99, '2026-03-08', 'card'),
(23, 1, 8, 9.99, '2026-03-09', 'card'),
(24, 2, 9, 19.99, '2026-03-10', 'card'),
(25, 1, 10, 9.99, '2026-03-11', 'card'),
(26, 2, 11, 19.99, '2026-03-12', 'card'),
(27, 1, 12, 9.99, '2026-03-13', 'card');

-- --------------------------------------------------------

--
-- Table structure for table `social_media_platforms`
--

CREATE TABLE `social_media_platforms` (
  `platform_id` int(11) NOT NULL,
  `platform_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `social_media_platforms`
--

INSERT INTO `social_media_platforms` (`platform_id`, `platform_name`) VALUES
(1, 'YouTube'),
(2, 'Instagram'),
(3, 'TikTok');

-- --------------------------------------------------------

--
-- Table structure for table `subscriptions`
--

CREATE TABLE `subscriptions` (
  `subscription_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `plan_id` int(11) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `status` enum('active','cancelled','expired') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `subscriptions`
--

INSERT INTO `subscriptions` (`subscription_id`, `user_id`, `plan_id`, `start_date`, `end_date`, `status`) VALUES
(1, 1, 1, '2026-03-01', '2026-04-01', 'active'),
(2, 2, 2, '2026-03-01', '2026-04-01', 'active'),
(3, 3, 3, '2026-01-01', '2027-01-01', 'active');

-- --------------------------------------------------------

--
-- Table structure for table `subscription_plans`
--

CREATE TABLE `subscription_plans` (
  `plan_id` int(11) NOT NULL,
  `plan_name` varchar(100) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `billing_cycle` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `subscription_plans`
--

INSERT INTO `subscription_plans` (`plan_id`, `plan_name`, `price`, `billing_cycle`) VALUES
(1, 'Basic', 9.99, 'monthly'),
(2, 'Pro', 19.99, 'monthly'),
(3, 'Premium', 99.99, 'yearly');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `name`, `email`, `created_at`) VALUES
(1, 'Xiaochen Liu', 'xiaochen.liu2@mail.dcu.ie', '2026-03-09 19:36:58'),
(2, 'Dolapo Lammed', 'Lameeddolapoadebayo.2@mail.dcu.ie', '2026-03-09 19:36:58'),
(3, 'Nelson adowyo', 'nelsonadowyo.2@mail.dcu.ie', '2026-03-09 19:36:58'),
(4, 'David Shoboyejo Alakija', 'david.shoboyejoalakija2@mail.dcu.ie', '2026-04-02 13:53:33'),
(5, 'John Smith', 'john1@mail.com', '2026-04-02 15:49:27'),
(6, 'Sarah Khan', 'sarah2@mail.com', '2026-04-02 15:49:27'),
(7, 'Alex Byrne', 'alex3@mail.com', '2026-04-02 15:49:27'),
(8, 'Emma Walsh', 'emma4@mail.com', '2026-04-02 15:49:27'),
(9, 'Liam Murphy', 'liam5@mail.com', '2026-04-02 15:49:27'),
(10, 'Noah Kelly', 'noah6@mail.com', '2026-04-02 15:49:27'),
(11, 'Mia Doyle', 'mia7@mail.com', '2026-04-02 15:49:27'),
(12, 'Jack Ryan', 'jack8@mail.com', '2026-04-02 15:49:27'),
(13, 'Sophie Nolan', 'sophie9@mail.com', '2026-04-02 15:49:27'),
(14, 'Daniel O\'Brien', 'daniel10@mail.com', '2026-04-02 15:49:27');

-- --------------------------------------------------------

--
-- Table structure for table `user_niches`
--

CREATE TABLE `user_niches` (
  `user_id` int(11) NOT NULL,
  `niche_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_niches`
--

INSERT INTO `user_niches` (`user_id`, `niche_id`) VALUES
(1, 1),
(1, 2),
(2, 1),
(3, 3),
(4, 1),
(5, 2),
(6, 3),
(7, 1),
(8, 2),
(9, 3),
(10, 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `content_ideas`
--
ALTER TABLE `content_ideas`
  ADD PRIMARY KEY (`idea_id`),
  ADD KEY `fk_content_user` (`user_id`);

--
-- Indexes for table `content_idea_niches`
--
ALTER TABLE `content_idea_niches`
  ADD PRIMARY KEY (`idea_id`,`niche_id`),
  ADD KEY `niche_id` (`niche_id`);

--
-- Indexes for table `content_idea_platforms`
--
ALTER TABLE `content_idea_platforms`
  ADD PRIMARY KEY (`idea_id`,`platform_id`),
  ADD KEY `platform_id` (`platform_id`);

--
-- Indexes for table `content_niches`
--
ALTER TABLE `content_niches`
  ADD PRIMARY KEY (`niche_id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`payment_id`),
  ADD KEY `subscription_id` (`subscription_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `social_media_platforms`
--
ALTER TABLE `social_media_platforms`
  ADD PRIMARY KEY (`platform_id`);

--
-- Indexes for table `subscriptions`
--
ALTER TABLE `subscriptions`
  ADD PRIMARY KEY (`subscription_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `plan_id` (`plan_id`);

--
-- Indexes for table `subscription_plans`
--
ALTER TABLE `subscription_plans`
  ADD PRIMARY KEY (`plan_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `user_niches`
--
ALTER TABLE `user_niches`
  ADD PRIMARY KEY (`user_id`,`niche_id`),
  ADD KEY `niche_id` (`niche_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `content_ideas`
--
ALTER TABLE `content_ideas`
  MODIFY `idea_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `content_niches`
--
ALTER TABLE `content_niches`
  MODIFY `niche_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `payment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `social_media_platforms`
--
ALTER TABLE `social_media_platforms`
  MODIFY `platform_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `subscriptions`
--
ALTER TABLE `subscriptions`
  MODIFY `subscription_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `subscription_plans`
--
ALTER TABLE `subscription_plans`
  MODIFY `plan_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `content_ideas`
--
ALTER TABLE `content_ideas`
  ADD CONSTRAINT `fk_content_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `content_idea_niches`
--
ALTER TABLE `content_idea_niches`
  ADD CONSTRAINT `content_idea_niches_ibfk_1` FOREIGN KEY (`idea_id`) REFERENCES `content_ideas` (`idea_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `content_idea_niches_ibfk_2` FOREIGN KEY (`niche_id`) REFERENCES `content_niches` (`niche_id`);

--
-- Constraints for table `content_idea_platforms`
--
ALTER TABLE `content_idea_platforms`
  ADD CONSTRAINT `content_idea_platforms_ibfk_1` FOREIGN KEY (`idea_id`) REFERENCES `content_ideas` (`idea_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `content_idea_platforms_ibfk_2` FOREIGN KEY (`platform_id`) REFERENCES `social_media_platforms` (`platform_id`);

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`subscription_id`) REFERENCES `subscriptions` (`subscription_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `payments_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `subscriptions`
--
ALTER TABLE `subscriptions`
  ADD CONSTRAINT `subscriptions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `subscriptions_ibfk_2` FOREIGN KEY (`plan_id`) REFERENCES `subscription_plans` (`plan_id`);

--
-- Constraints for table `user_niches`
--
ALTER TABLE `user_niches`
  ADD CONSTRAINT `user_niches_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_niches_ibfk_2` FOREIGN KEY (`niche_id`) REFERENCES `content_niches` (`niche_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
