-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 29, 2025 at 09:33 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `node_cms`
--

-- --------------------------------------------------------

--
-- Table structure for table `about_us_settings`
--

CREATE TABLE `about_us_settings` (
  `id` int(11) NOT NULL,
  `about_me_image` varchar(255) DEFAULT NULL,
  `about_me_content` text DEFAULT NULL,
  `who_we_are_image` varchar(255) DEFAULT NULL,
  `who_we_are_content` text DEFAULT NULL,
  `video_url` varchar(255) DEFAULT NULL,
  `we_offer_image` varchar(255) DEFAULT NULL,
  `we_offer_content` text DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  `deletedAt` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `about_us_settings`
--

INSERT INTO `about_us_settings` (`id`, `about_me_image`, `about_me_content`, `who_we_are_image`, `who_we_are_content`, `video_url`, `we_offer_image`, `we_offer_content`, `createdAt`, `updatedAt`, `deletedAt`) VALUES
(1, '1765950723859_about-us.png', '<p><span style=\"background-color: rgb(255, 255, 255); color: rgb(102, 102, 102);\">lorem ipsum lorem ipsummm lorem ipsum lorem ipsum lorem ipsummm lorem ipsum lorem ipsum lorem ipsummm lorem ipsum</span></p><ol><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span><span style=\"background-color: rgb(255, 255, 255); color: rgb(33, 37, 41);\">	</span><span style=\"background-color: rgb(255, 255, 255); color: rgb(102, 102, 102);\">CHIROPRACTIC</span></li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span><span style=\"background-color: rgb(255, 255, 255); color: rgb(33, 37, 41);\">	</span><span style=\"background-color: rgb(255, 255, 255); color: rgb(102, 102, 102);\">MASSAGE</span></li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span><span style=\"background-color: rgb(255, 255, 255); color: rgb(33, 37, 41);\">	</span><span style=\"background-color: rgb(255, 255, 255); color: rgb(102, 102, 102);\">MEDITATION</span></li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span><span style=\"background-color: rgb(255, 255, 255); color: rgb(33, 37, 41);\">	</span><span style=\"background-color: rgb(255, 255, 255); color: rgb(102, 102, 102);\">HEALTH WORKSHOPS</span></li></ol><p><br></p>', '1765950723865_who-we-are.png', '<p><strong style=\"background-color: rgb(227, 253, 247); color: rgb(102, 102, 102);\">lorem ipsum lorem ipsummm lorem ipsum lorem ipsum lorem ipsummm lorem ipsum lorem ipsum lorem ipsummm lorem ipsum lorem ipsum lorem ipsummm lorem ipsum lorem ipsum</strong><span style=\"background-color: rgb(227, 253, 247); color: rgb(102, 102, 102);\">&nbsp;lorem ipsummm lorem ipsum lorem ipsum lorem ipsummm lorem ipsum</span></p><p><span style=\"background-color: rgb(227, 253, 247); color: rgb(102, 102, 102);\">lorem ipsum lorem ipsummm lorem ipsum lorem ipsum lorem ipsummm lorem ipsum lorem ipsum lorem ipsummm lorem ipsum lorem ipsum lorem ipsummm lorem ipsum&nbsp;</span><strong style=\"background-color: rgb(227, 253, 247); color: rgb(102, 102, 102);\">lorem ipsum lorem ipsummm lorem ipsum lorem ipsum lorem ipsummm lorem ipsum</strong></p><p><span style=\"background-color: rgb(227, 253, 247); color: rgb(102, 102, 102);\">lorem ipsum lorem ipsummm lorem ipsum lorem ipsum lorem ipsummm lorem ipsum lorem ipsum lorem ipsummm lorem ipsum</span></p><p><span style=\"background-color: rgb(227, 253, 247); color: rgb(102, 102, 102);\">lorem ipsum lorem ipsummm lorem ipsum lorem ipsum lorem ipsummm lorem ipsum lorem ipsum lorem ipsummm lorem ipsum</span></p><p><br></p>', 'https://www.youtube.com/embed/s5iDJc9k9SA?si=3_we5pXU947TiNGM', '1765950723870_what-we-offer.png', '<p><span style=\"background-color: rgb(255, 255, 255); color: rgb(102, 102, 102);\">lorem ipsum lorem ipsummm lorem ipsum lorem ipsum lorem ipsummm lorem ipsum</span></p>', '2025-12-10 17:36:17', '2025-12-17 07:05:54', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `role` varchar(255) NOT NULL DEFAULT 'admin',
  `Profile_img` varchar(255) DEFAULT 'default-avatar.png',
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `name`, `role`, `Profile_img`, `email`, `password`, `createdAt`, `updatedAt`) VALUES
(2, 'Quantum-Healing Admin', 'admin', '1766116746501_admin image.png', 'admin@quantumhealing.com', '$2y$10$CCyThS9WlAI6ZTGmU52Ym.4Do1KT2T.JBCOngVIFbGolf6zrQkN2.', '2025-12-18 04:41:25', '2025-12-23 06:52:22');

-- --------------------------------------------------------

--
-- Table structure for table `appointments`
--

CREATE TABLE `appointments` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `service` varchar(255) NOT NULL,
  `preferred_date` date NOT NULL,
  `preferred_time` time NOT NULL,
  `message` text DEFAULT NULL,
  `status` enum('Pending','Processing','Confirmed','Completed') NOT NULL DEFAULT 'Pending',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `appointments`
--

INSERT INTO `appointments` (`id`, `name`, `email`, `phone`, `service`, `preferred_date`, `preferred_time`, `message`, `status`, `createdAt`, `updatedAt`) VALUES
(1, 'Gaurav Yadav', 'garudyadav13n@gmail.com', '8233014846', 'CHIROPRACTIC', '2025-12-20', '12:53:00', 'I want to contact the team of CHIROPRACTIC', 'Completed', '2025-12-19 07:23:45', '2025-12-23 04:18:33'),
(3, 'Rohan Yadav', 'rohanyaduvanshii5@gmail.com', '7339876982', 'MASSAGE', '2025-12-22', '14:58:00', 'I want the best in this field', 'Completed', '2025-12-21 08:28:01', '2025-12-23 04:18:31'),
(4, 'Gaurav Rao', 'gauravyadav@gmail.com', '8529637412', 'CHIROPRACTIC', '2025-12-22', '17:34:00', 'I want the best in the field', 'Confirmed', '2025-12-21 11:03:32', '2025-12-26 06:18:20');

-- --------------------------------------------------------

--
-- Table structure for table `banners`
--

CREATE TABLE `banners` (
  `id` int(11) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  `title` varchar(255) NOT NULL,
  `subtitle` varchar(255) DEFAULT NULL,
  `order_no` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `banners`
--

INSERT INTO `banners` (`id`, `image`, `createdAt`, `updatedAt`, `title`, `subtitle`, `order_no`) VALUES
(7, '1765948383796_banner 1.png', '0000-00-00 00:00:00', '0000-00-00 00:00:00', 'Meditation', NULL, 1),
(8, '1765948393678_banner 2.png', '0000-00-00 00:00:00', '0000-00-00 00:00:00', ' CHIROPRACTIC ', NULL, 2),
(9, '1765948405048_banner 3.png', '0000-00-00 00:00:00', '0000-00-00 00:00:00', 'Your Problem our Solution', NULL, 3),
(10, '1765948417852_banner 4.png', '0000-00-00 00:00:00', '0000-00-00 00:00:00', 'Best in the field ', NULL, 4);

-- --------------------------------------------------------

--
-- Table structure for table `blogs`
--

CREATE TABLE `blogs` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `author` varchar(255) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `tags` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`tags`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `blogs`
--

INSERT INTO `blogs` (`id`, `title`, `content`, `author`, `image`, `created_at`, `tags`) VALUES
(16, 'The Path to Natural Healing1', '<p>Ever feel like your body is &quot;out of sync&quot;? As a <strong>Chiropractor</strong>, I focus on more than just back pain; I look at the relationship between your spine and nervous system. By performing precise spinal adjustments, we remove interference, allowing your body to heal itself naturally.</p>\r\n\r\n<p>Whether you&#39;re battling migraines, stiffness, or daily stress, chiropractic care offers a drug-free path to peak performance. Ready to restore your alignment and vitality?</p>\r\n', 'Gaurav Yadav', '1765944816188_blog1.png', NULL, '[\"CHIROPRACTIC\",\"Meditation\"]'),
(17, 'Finding Stillness in a Busy World', '<p>In the constant noise of modern life, <strong>meditation</strong> is your personal reset button. It isn&rsquo;t about &quot;emptying&quot; the mind, but rather observing your thoughts without judgment. Just five minutes of daily practice can lower cortisol levels, improve focus, and strengthen emotional resilience.</p>\r\n\r\n<p>By returning to your breath, you anchor yourself in the present moment. Start small, breathe deeply, and rediscover the clarity that lives within you.</p>\r\n', 'Gaurav Yadav', '1765944941101_blog2.png', NULL, '[\"meditation\",\"mindfulness\"]'),
(18, 'Align Your Body, Quiet Your Mind', '<p>True wellness is a partnership between physical alignment and mental clarity. While <strong>chiropractic adjustments</strong> ensure your nervous system functions without interference, <strong>meditation</strong> calms the &quot;fight-or-flight&quot; response that causes muscle tension.</p>\r\n\r\n<p>Together, they create a powerful synergy: a balanced spine supports a peaceful mind, and a relaxed mind prevents physical relapse. Align your body and soothe your soul for total health.</p>\r\n', 'Gaurav Yadav', '1765945106246_blog3.png', NULL, '[\"spiritual\",\"HolisticHealth\",\"SpineHealth\"]');

-- --------------------------------------------------------

--
-- Table structure for table `contactforms`
--

CREATE TABLE `contactforms` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contactforms`
--

INSERT INTO `contactforms` (`id`, `name`, `email`, `subject`, `message`, `createdAt`, `updatedAt`) VALUES
(1, 'Gaurav Yadav', 'gaurav@gmail.com', 'Didn\'t recvied my products after 11 days', 'Contact me at gaurav@gmail.com', '2025-12-11 16:50:09', '2025-12-11 16:50:09'),
(3, 'Gaurav Yadav', 'sainipiyush822@gmail.com', 'I have issue related message treatment', 'I want to contact the team', '2025-12-19 06:51:56', '2025-12-19 06:51:56');

-- --------------------------------------------------------

--
-- Table structure for table `contactsettings`
--

CREATE TABLE `contactsettings` (
  `id` int(11) NOT NULL,
  `location_image` varchar(255) DEFAULT NULL,
  `location_address` text DEFAULT NULL,
  `phone_image` varchar(255) DEFAULT NULL,
  `phone_number` varchar(255) DEFAULT NULL,
  `email_image` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `map_url` varchar(255) DEFAULT NULL,
  `video_url` varchar(255) DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contactsettings`
--

INSERT INTO `contactsettings` (`id`, `location_image`, `location_address`, `phone_image`, `phone_number`, `email_image`, `email`, `map_url`, `video_url`, `createdAt`, `updatedAt`) VALUES
(1, '1765469293609_map.svg', 'Engineer colony', '1765469293614_call-calling.svg', '8233014846', '1765469293615_sms-tracking.svg', 'gaurav@gmail.com', 'https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3579.9629237120727!2d75.79712431500891!3d26.912434983132234!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x396db5b36f1a3b35%3A0x1f8bf15ff8a1fb7a!2sJaipur%2C%20Rajasthan%2C%20India!5e0!3m2!1sen!2si', NULL, '2025-12-11 16:08:13', '2025-12-11 16:16:45');

-- --------------------------------------------------------

--
-- Table structure for table `home_page_settings`
--

CREATE TABLE `home_page_settings` (
  `id` int(11) NOT NULL,
  `section` enum('patient-treated','feature','chiropractor','special-offer') NOT NULL,
  `mediaType` enum('image','video') NOT NULL DEFAULT 'image',
  `mediaUrl` varchar(1000) NOT NULL DEFAULT '',
  `content` longtext NOT NULL DEFAULT '<p>Enter content here...</p>',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `home_page_settings`
--

INSERT INTO `home_page_settings` (`id`, `section`, `mediaType`, `mediaUrl`, `content`, `createdAt`, `updatedAt`) VALUES
(1, 'patient-treated', 'video', 'https://www.youtube.com/embed/s5iDJc9k9SA?si=3_we5pXU947TiNGM', '<h1>Since 1996 we have treated 12 million patients</h1>\r\n\r\n<p>lorem ipsum lorem ipsummm lorem ipsum lorem ipsum lorem ipsummm lorem ipsum lorem ipsum lorem ipsummm lorem ipsum lorem ipsum lorem ipsummm</p>', '2025-12-10 07:38:50', '2025-12-17 05:30:01'),
(2, 'feature', 'video', 'https://www.youtube.com/embed/AV8vrOhlG0I?si=dyLG3TgmelJ0NADx', '<h2>Top features for your convenience</h2>\r\n\r\n<ul>\r\n	<li>\r\n	<p><img alt=\"coach\" src=\"images/coach.svg\" /></p>\r\n\r\n	<p>Professional Trainer</p>\r\n\r\n	<p>lorem ipsum lorem ipsummm lorem ipsum</p>\r\n	</li>\r\n	<li>\r\n	<p><img alt=\"best-price\" src=\"images/best-price.svg\" /></p>\r\n\r\n	<p>Affordable Prices</p>\r\n\r\n	<p>lorem ipsum lorem ipsummm lorem ipsum</p>\r\n	</li>\r\n	<li>\r\n	<p><img alt=\"customer-service\" src=\"images/customer-service.svg\" /></p>\r\n\r\n	<p>Very Friendly Service</p>\r\n\r\n	<p>lorem ipsum lorem ipsummm lorem ipsum</p>\r\n	</li>\r\n</ul>', '2025-12-10 07:38:50', '2025-12-17 05:30:01'),
(7, 'chiropractor', 'image', '/uploads/1765949051933_service 1.png', '<h2>Find a Chiropractor who is right for you</h2>\r\n\r\n<p>lorem ipsum lorem ipsummm lorem ipsum lorem ipsum lorem ipsummm lorem ipsum lorem ipsum lorem ipsummm lorem ipsum</p>', '2025-12-10 07:50:02', '2025-12-17 05:30:01'),
(8, 'special-offer', 'image', '/uploads/1765949051942_special offer.png', '<h2>New Patient Special Offer</h2>\r\n\r\n<p>See if we can help today</p>\r\n\r\n<p>$125</p>\r\n\r\n<p>$21</p>\r\n\r\n<p>DISCOUNT</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<h3>83%</h3>', '2025-12-10 07:50:02', '2025-12-17 05:30:01');

-- --------------------------------------------------------

--
-- Table structure for table `images_logos`
--

CREATE TABLE `images_logos` (
  `id` int(11) NOT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `gallery_images` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`gallery_images`)),
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `images_logos`
--

INSERT INTO `images_logos` (`id`, `logo`, `gallery_images`, `createdAt`, `updatedAt`) VALUES
(1, '/uploads/1765862875433_Quantum-log.svg', '[\"/uploads/1766116566457_gallery img 6.png\",\"/uploads/1766116566469_gallery img 5.png\",\"/uploads/1766116566478_gallery img 4.png\",\"/uploads/1766116566485_gallery img 3.png\",\"/uploads/1766116566490_gallery img 2.png\",\"/uploads/1766116566495_gallery img 1.png\"]', '2025-12-16 03:54:38', '2025-12-19 03:56:06');

-- --------------------------------------------------------

--
-- Table structure for table `ratings`
--

CREATE TABLE `ratings` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `rating` int(11) NOT NULL,
  `message` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ratings`
--

INSERT INTO `ratings` (`id`, `name`, `email`, `rating`, `message`, `image`, `createdAt`, `updatedAt`) VALUES
(1, 'Gaurav Yadav', 'gaurav@gmail.com', 5, 'Good', '1765869664691_IMG_1754.JPG', '2025-12-16 07:21:04', '2025-12-16 07:21:04'),
(2, 'Piyush', 'piyush@gmail.com', 4, 'good', '1765870127064_IMG_1754.JPG', '2025-12-16 07:28:47', '2025-12-16 07:28:47'),
(3, 'Ankit Saini', 'ankit@gmail.com', 4, 'Great', '1765870161753_IMG_1754.JPG', '2025-12-16 07:29:09', '2025-12-16 07:29:21'),
(4, 'Rohan', 'QUANTUMHEALINGCHIROPRACTIC@GMAIL.COM', 5, 'Best', '1765870184734_IMG-20250303-WA0004.jpg', '2025-12-16 07:29:44', '2025-12-16 07:29:44'),
(5, 'Pro', 'cloud@gmial.com', 5, 'Great', '1765870210243_IMG-20250519-WA0010.jpg', '2025-12-16 07:30:10', '2025-12-17 03:33:10');

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `order_no` int(11) DEFAULT 0,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`id`, `title`, `description`, `icon`, `image`, `is_active`, `order_no`, `createdAt`, `updatedAt`) VALUES
(7, 'CHIROPRACTIC', 'Align Your Body, Quiet Your Mind', NULL, '1765948648569_service 1.png', 1, 1, '0000-00-00 00:00:00', '0000-00-00 00:00:00'),
(8, 'MASSAGE', 'Finding Stillness in a Busy World', NULL, '1765948698134_service 2.png', 1, 2, '0000-00-00 00:00:00', '0000-00-00 00:00:00'),
(9, 'MEDITATION', 'The Path to Natural Healing', NULL, '1765948783425_service 3.png', 1, 3, '0000-00-00 00:00:00', '0000-00-00 00:00:00'),
(10, 'HEALTH WORKSHOPS', 'Transform Your Life: Meditation & Health Workshops', NULL, '1765948855083_service 4.png', 1, 4, '0000-00-00 00:00:00', '0000-00-00 00:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` int(11) NOT NULL,
  `site_name` varchar(255) NOT NULL DEFAULT 'My CMS',
  `site_logo` varchar(255) DEFAULT NULL,
  `header_footer` varchar(255) DEFAULT NULL,
  `site_email` varchar(255) DEFAULT NULL,
  `site_address` text DEFAULT NULL,
  `contact_no` varchar(255) DEFAULT NULL,
  `site_insta_url` varchar(255) DEFAULT NULL,
  `site_fb_url` varchar(255) DEFAULT NULL,
  `site_linkedin_url` varchar(255) DEFAULT NULL,
  `site_x_url` varchar(255) DEFAULT NULL,
  `footer_copyright_text` text DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `site_name`, `site_logo`, `header_footer`, `site_email`, `site_address`, `contact_no`, `site_insta_url`, `site_fb_url`, `site_linkedin_url`, `site_x_url`, `footer_copyright_text`, `createdAt`, `updatedAt`) VALUES
(1, 'My Awesome CMS', '1764731589515_Screenshot 2025-12-02 113503.png', 'http://localhost/phpmyadmin/index.php?route=/sql&pos=0&db=node_cms&table=users', 'email@gmial.com', 'http://localhost/phpmyadmin/index.php?route=/sql&pos=0&db=node_cms&table=users', '123456789', 'http://localhost/phpmyadmin/index.php?route=/sql&pos=0&db=node_cms&table=users', 'http://localhost/phpmyadmin/index.php?route=/sql&pos=0&db=node_cms&table=users', 'http://localhost/phpmyadmin/index.php?route=/sql&pos=0&db=node_cms&table=users', 'http://localhost/phpmyadmin/index.php?route=/sql&pos=0&db=node_cms&table=users', 'http://localhost/phpmyadmin/index.php?route=/sql&pos=0&db=node_cms&table=users', '2025-12-03 02:51:24', '2025-12-03 03:29:12');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(255) NOT NULL,
  `Profile_img` varchar(255) NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`, `Profile_img`, `createdAt`, `updatedAt`) VALUES
(1, 'Gaurav Yadav', 'gauravyadav@gmail.com', '$2b$10$lPwsEDn0zHdgdgC7nbNjnu4.2EDtH.FTZTChx3xrxmsu8YqFG18.m', 'user', '/front-assets/images/default-user.jpg', '2025-12-21 10:26:20', '2025-12-21 11:04:58');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `about_us_settings`
--
ALTER TABLE `about_us_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `appointments`
--
ALTER TABLE `appointments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `banners`
--
ALTER TABLE `banners`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `blogs`
--
ALTER TABLE `blogs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contactforms`
--
ALTER TABLE `contactforms`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contactsettings`
--
ALTER TABLE `contactsettings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `home_page_settings`
--
ALTER TABLE `home_page_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `section` (`section`);

--
-- Indexes for table `images_logos`
--
ALTER TABLE `images_logos`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ratings`
--
ALTER TABLE `ratings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `email_2` (`email`),
  ADD UNIQUE KEY `email_3` (`email`),
  ADD UNIQUE KEY `email_4` (`email`),
  ADD UNIQUE KEY `email_5` (`email`),
  ADD UNIQUE KEY `email_6` (`email`),
  ADD UNIQUE KEY `email_7` (`email`),
  ADD UNIQUE KEY `email_8` (`email`),
  ADD UNIQUE KEY `email_9` (`email`),
  ADD UNIQUE KEY `email_10` (`email`),
  ADD UNIQUE KEY `email_11` (`email`),
  ADD UNIQUE KEY `email_12` (`email`),
  ADD UNIQUE KEY `email_13` (`email`),
  ADD UNIQUE KEY `email_14` (`email`),
  ADD UNIQUE KEY `email_15` (`email`),
  ADD UNIQUE KEY `email_16` (`email`),
  ADD UNIQUE KEY `email_17` (`email`),
  ADD UNIQUE KEY `email_18` (`email`),
  ADD UNIQUE KEY `email_19` (`email`),
  ADD UNIQUE KEY `email_20` (`email`),
  ADD UNIQUE KEY `email_21` (`email`),
  ADD UNIQUE KEY `email_22` (`email`),
  ADD UNIQUE KEY `email_23` (`email`),
  ADD UNIQUE KEY `email_24` (`email`),
  ADD UNIQUE KEY `email_25` (`email`),
  ADD UNIQUE KEY `email_26` (`email`),
  ADD UNIQUE KEY `email_27` (`email`),
  ADD UNIQUE KEY `email_28` (`email`),
  ADD UNIQUE KEY `email_29` (`email`),
  ADD UNIQUE KEY `email_30` (`email`),
  ADD UNIQUE KEY `email_31` (`email`),
  ADD UNIQUE KEY `email_32` (`email`),
  ADD UNIQUE KEY `email_33` (`email`),
  ADD UNIQUE KEY `email_34` (`email`),
  ADD UNIQUE KEY `email_35` (`email`),
  ADD UNIQUE KEY `email_36` (`email`),
  ADD UNIQUE KEY `email_37` (`email`),
  ADD UNIQUE KEY `email_38` (`email`),
  ADD UNIQUE KEY `email_39` (`email`),
  ADD UNIQUE KEY `email_40` (`email`),
  ADD UNIQUE KEY `email_41` (`email`),
  ADD UNIQUE KEY `email_42` (`email`),
  ADD UNIQUE KEY `email_43` (`email`),
  ADD UNIQUE KEY `email_44` (`email`),
  ADD UNIQUE KEY `email_45` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `about_us_settings`
--
ALTER TABLE `about_us_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `appointments`
--
ALTER TABLE `appointments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `banners`
--
ALTER TABLE `banners`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `blogs`
--
ALTER TABLE `blogs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `contactforms`
--
ALTER TABLE `contactforms`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `contactsettings`
--
ALTER TABLE `contactsettings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `home_page_settings`
--
ALTER TABLE `home_page_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `images_logos`
--
ALTER TABLE `images_logos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `ratings`
--
ALTER TABLE `ratings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
