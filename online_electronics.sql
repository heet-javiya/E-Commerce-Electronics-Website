-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 21, 2024 at 03:56 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `online_electronics`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `categorieId` int(12) NOT NULL,
  `categorieName` varchar(255) NOT NULL,
  `categorieDesc` text NOT NULL,
  `categorieCreateDate` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`categorieId`, `categorieName`, `categorieDesc`, `categorieCreateDate`) VALUES
(2, 'Home Appliances', 'Elevate your home life with our range of innovative and reliable home appliances.', '2024-03-03 12:40:07'),
(6, 'Televisions & Accessories', 'Discover top-quality televisions and accessories for an immersive entertainment experience. ', '2024-03-10 16:47:15'),
(7, 'Phones & Wearables', 'Explore our curated collection of innovative devices for seamless communication and effortless style.', '2024-03-10 17:59:22');

-- --------------------------------------------------------

--
-- Table structure for table `contact`
--

CREATE TABLE `contact` (
  `contactId` int(21) NOT NULL,
  `userId` int(21) NOT NULL,
  `email` varchar(35) NOT NULL,
  `phoneNo` bigint(21) NOT NULL,
  `orderId` int(21) NOT NULL DEFAULT 0 COMMENT 'If problem is not related to the order then order id = 0',
  `message` text NOT NULL,
  `time` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contact`
--

INSERT INTO `contact` (`contactId`, `userId`, `email`, `phoneNo`, `orderId`, `message`, `time`) VALUES
(2, 3, 'paraskumar2340@gmail.com', 9954345852, 9, 'Damage piece. Can you please replace this damage piece? ', '2024-04-21 17:13:20');

-- --------------------------------------------------------

--
-- Table structure for table `contactreply`
--

CREATE TABLE `contactreply` (
  `id` int(21) NOT NULL,
  `contactId` int(21) NOT NULL,
  `userId` int(23) NOT NULL,
  `message` text NOT NULL,
  `datetime` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contactreply`
--

INSERT INTO `contactreply` (`id`, `contactId`, `userId`, `message`, `datetime`) VALUES
(3, 1, 1, 'Thank you so much...', '2024-03-11 14:40:53'),
(4, 2, 3, 'Yes, sure we have reviewed your feedback complaint. we are proceeding your refund request now', '2024-04-21 17:16:45');

-- --------------------------------------------------------

--
-- Table structure for table `deliverydetails`
--

CREATE TABLE `deliverydetails` (
  `id` int(21) NOT NULL,
  `orderId` int(21) NOT NULL,
  `deliveryBoyName` varchar(35) NOT NULL,
  `deliveryBoyPhoneNo` bigint(25) NOT NULL,
  `deliveryTime` int(200) NOT NULL COMMENT 'Time in hours',
  `dateTime` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `deliverydetails`
--

INSERT INTO `deliverydetails` (`id`, `orderId`, `deliveryBoyName`, `deliveryBoyPhoneNo`, `deliveryTime`, `dateTime`) VALUES
(1, 1, 'Raj patel', 9954638721, 30, '2024-03-11 14:48:11'),
(2, 6, 'Raj patel', 9954638721, 78, '2024-03-11 15:03:23'),
(3, 9, 'Hardik Patel ', 9954345852, 25, '2024-04-21 17:00:15');

-- --------------------------------------------------------

--
-- Table structure for table `electronics`
--

CREATE TABLE `electronics` (
  `electronicsId` int(12) NOT NULL,
  `electronicsName` varchar(255) NOT NULL,
  `electronicsPrice` int(12) NOT NULL,
  `electronicsDesc` text NOT NULL,
  `electronicsCategorieId` int(12) NOT NULL,
  `electronicsPubDate` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `electronics`
--

INSERT INTO `electronics` (`electronicsId`, `electronicsName`, `electronicsPrice`, `electronicsDesc`, `electronicsCategorieId`, `electronicsPubDate`) VALUES
(15, 'LG 80cm HD', 20000, 'Display: HD Ready, 1366 x 768\r\nRefresh Rate: 60 Hz\r\nConnectivity: 2 HDMI | 1 USB\r\nSound: 10 W Speaker, 2.0 Channel\r\nUSP: Dynamic Color Enhancer​, AI Features\r\nWarranty: 1 year Onsite Warranty​', 6, '2024-03-10 16:52:31'),
(18, 'Croma 109 cm ', 20000, 'Display: Full HD, 1920 x 1080 pixels, 60 Hz Refresh Rate\r\nConnectivity: 2 HDMI |1 USB\r\nOperating System: Linux\r\nApps: Zee5, Prime Video, SonyLiv, Youtube\r\nSound: 20 W Speaker\r\nUSP: Screen Mirroring |A Plus Grade Panel | Smart Remote Control', 6, '2024-03-10 16:58:37'),
(19, 'Croma 109 cm', 16999, 'Display: Full HD, 1920 x 1080 pixels, 60 Hz Refresh Rate\r\nConnectivity: 2 HDMI |1 USB\r\nOperating System: Linux\r\nApps: Zee5, Prime Video, SonyLiv, Youtube\r\nSound: 20 W Speaker\r\nUSP: Screen Mirroring |A Plus Grade Panel | Smart Remote Control', 6, '2024-03-10 17:02:31'),
(20, 'Croma 80 cm', 10999, 'Display: LED HD Ready, 1366 x 768 pixels, 60 Hz\r\nConnectivity: WiFi |2 x HDMI | 2 x USB\r\nOperating System: Google TV\r\nApps: Netflix, Prime Video, Youtube\r\nSound: 20 W Speaker\r\nUSP: Bezel Less Design | 1.5GB RAM | Hands-Free Voice Control with Google Assistant', 6, '2024-03-10 17:08:14'),
(21, 'SAMSUNG Series 4 80 cm', 13490, 'Display: LED HD Ready, 1366 x 768 pixels, 60 Hz Refresh Rate\r\nConnectivity: 2 HDMI | 1 USB | Wi-Fi\r\nOperating System: Tizen\r\nApps: Sony Liv, Eros Now, Jio Cinema, Gaana\r\nSound: 20 W Speaker, Dolby Digital Plus\r\nUSP: Mega Contrast Enhancer, Game Mode', 6, '2024-03-10 17:12:29'),
(22, 'Alexa Voice Remote', 3500, 'Functions: Video Streaming\r\nIdeal For: Televisions\r\nConnection Type: HDMI\r\n1 x Micro USB | 1 x HDMI\r\nQuad-core 1.7GHz Processor\r\n12 Months Warranty\r\n', 6, '2024-03-10 17:14:46'),
(23, 'Croma 1600 Watts Steam Iron ', 850, 'Steam Iron\r\n5 Modes\r\n360 Degree Swivel Cord\r\nNon-stick Teflon Coated Soleplate\r\nPower: 1600 Watts\r\n12 Months Warranty', 2, '2024-03-10 17:19:09'),
(24, 'Bajaj 2000 Watts Steam Iron', 1200, 'Steam Iron\r\n5 Modes\r\n360 Degree Swivel Cord\r\nNon-stick Teflon Coated Soleplate\r\nPower: 2000 Watts\r\n12 Months Warranty', 2, '2024-03-10 17:20:49'),
(25, 'Whirlpool Washing Machine ', 16500, '7.5kg, Top Load, Fully Automatic\r\nBEE 5 Star Rating\r\nIdeal for 6-8 Family Size\r\n12 Wash Programs\r\nPower Scrub Technology, Spiro Wash, Hard Water Wash Technology\r\n24 Months Warranty, 10 Years Motor Warranty', 2, '2024-03-10 17:25:50'),
(26, 'Croma Washing Machine ', 15000, '7.5kg, Top Load, Fully Automatic\r\nBEE 5 Star Rating\r\nIdeal for 6-8 Family Size\r\n10 Wash Programs​\r\nAdvanced Anti-Tangle Technology, Pulsator Wash, Air Dry Function\r\n24 Months Warranty, 10 Years Motor Warranty', 2, '2024-03-10 17:30:12'),
(27, 'LG 242 Litres 2 Star Refrigerator', 23999, '242 Litres, 2Star Rating\r\n\r\nSmart Inverter Compressor\r\n\r\nNo. of Doors: 2\r\nIdeal for Family of 3\r\nMulti-Air Flow Technology, Stabilizer Free Operation, Antibacterial Gasket\r\n1 Year Warranty on Product, 10 Years Warranty on Compressor', 2, '2024-03-10 18:04:48'),
(28, 'Whirlpool FP 263D Refrigerator', 25999, '240 Litres\r\nReciprocating Compressor\r\nNo. of Doors: 3\r\nIdeal for 3 Family Size\r\nZeolite Technology, MicroBlock Technology, Stabilizer Free Operation\r\n1 Year Warranty on Product, 10 Years Compressor Warranty', 2, '2024-03-10 18:08:11'),
(31, 'Redmi 13C 5G ', 11000, '6.74 inches (17.11 cm), Dot Drop Display\r\nMemory: 4GB RAM, 128GB ROM\r\nProcessor: Mediatek Helio MT6769Z G85, Octa Core\r\nCamera: 50 MP + 2 MP Dual Rear & 8MP Front Camera\r\nBattery: 5000 mAh\r\nUSP: Sleek Design,Android 13 OS', 7, '2024-03-10 20:35:23'),
(32, 'vivo Y28 5G ', 14000, 'Display: 6.56 inches (16.66 cm), LCD, 90 Hz Refresh Rate\r\nMemory: 4GB RAM, 128GB ROM, Memory Card upto 1TB\r\nProcessor: MediaTek Dimensity 6020, Octa Core, 2.2 GHz\r\nCamera: 50 MP + 2 MP Dual Rear and 8 MP Front Camera\r\nBattery: 5000 mAh\r\nUSP: Side-mounted Fingerprint Sensor, Capacitive Multi-touch Display', 7, '2024-03-10 20:39:58'),
(33, 'OnePlus Nord CE 3 Lite 5G', 20000, 'Display: 6.72 inches (17.07 cm), LCD, 120 Hz Refresh Rate\r\nMemory: 8GB RAM, 256GB ROM\r\nProcessor: Qualcomm Snapdragon 695 5G, Octa Core, 2.2 GHz\r\nCamera: 108 MP + 2 MP + 2 MP Triple Rear Camera + 16 MP Front Camera\r\nBattery: 5000 mAh with 67W Charging Power\r\nUSP: Dual Stereo Speakers, Face Unlock', 7, '2024-03-10 20:46:25'),
(34, 'Nothing Phone 2 5G ', 39000, 'Display: 6.7 inches (17.02 cm), AMOLED, 120 Hz Refresh Rate\r\nMemory: 12GB RAM, 512GB ROM\r\nProcessor: Snapdragon 8 Plus Gen 1, Octa Core, 3 GHz\r\nCamera: 50 MP + 50 MP Dual Rear & 32 MP Front Camera\r\nBattery: 4700 mAh with 45W Fast Charging\r\nUSP: In-display Fingerprint Sensor, Devised with Glyph Interface', 7, '2024-03-10 20:53:16'),
(35, 'boAt Ultima Call Smartwatch', 1100, 'Bluetooth Calling\r\n4.64 cms (1.83 Inches) HD Display\r\nCall & Text Function | Smart Notifications\r\n700 Plus Activity Modes | Heart Rate Monitor | SpO2 Monitor | Sleep Monitor\r\nUpto 7 Days Battery Life\r\nIP68 Dust & Splash Resistant | Sweatproof\r\n12 Months Warranty', 7, '2024-03-10 20:57:17'),
(36, 'SAMSUNG Galaxy Fit3 Smartwatch ', 5000, '4.00 cms (1.57 Inches) AMOLED 2.5D Curved Display\r\nCall & Text Function | Social Media Alerts\r\n100 Plus Sports Modes |Heart Rate | SpO2 Monitor | Sleep Monitor | Stress Monitor | Step Counting\r\nUpto 13 Days Battery Life\r\n5ATM and IP68 Dust and Water Resistant\r\n12 Months Warranty', 7, '2024-03-10 21:00:28'),
(37, 'FIRE-BOLTT Dream', 7300, '5.13 cms (2.02 Inches) HD Display\r\nWi-Fi+4G nano SIM\r\nAndroid OS\r\n2GB RAM, 16GB ROM\r\nCortex Quad Core CPU, Mali GPU\r\n800 mAh Battery\r\nTWS connection via Bluetooth, Data Transfer, IP67 Water Resistant\r\n12 Months Warranty', 7, '2024-03-10 21:03:46'),
(38, 'Redmi Watch 2 Lite', 1100, 'Activity Tracker\r\n3.94 cms (1.55 Inches) TFT Display\r\nMulti-System Standalone GPS | Social Media Alerts\r\n100+ Sports Mode | SPO2 Monitor | Heart Rate | Calorie Counter\r\nUpto 10 Days Battery Life\r\n5 ATM Water Resistant\r\n12 Months Warranty', 7, '2024-03-10 21:08:18'),
(39, 'Apple MacBook Air 2022', 91900, 'Processor : Apple M2\r\nDisplay : 34.46 cm (13.6 inches) IPS Screen\r\nMemory : 8GB Unified Memory RAM, 256GB SSD ROM\r\nOS : macOS\r\nWarranty : 1 Year Limited', 4, '2024-03-10 21:11:10'),
(40, 'Apple MacBook Air 2020', 80990, 'Processor: Apple M1\r\nDisplay: 33.78 cms (13.3 inches) LED-Backlit\r\nMemory: 8GB DDR4 RAM, 256GB SSD ROM\r\nOS: macOS Big Sur\r\nWarranty: 1 Year Onsite', 4, '2024-03-10 21:15:33'),
(41, 'ASUS TUF Gaming F15 ', 70990, 'Display: 39.62 cms (15.6 inches), FHD Display\r\nMemory: 16 GB DDR4 RAM, 512 GB SSD ROM\r\nProcessor: Intel Core i7-11800H, 11th Gen\r\nOS: Windows 11 Home\r\nGraphics: NVIDIA GeForce RTX 3050 Graphics\r\nWarranty: 1 Year warranty', 4, '2024-03-10 21:20:26');

-- --------------------------------------------------------

--
-- Table structure for table `orderitems`
--

CREATE TABLE `orderitems` (
  `id` int(21) NOT NULL,
  `orderId` int(21) NOT NULL,
  `electronicsId` int(21) NOT NULL,
  `itemQuantity` int(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orderitems`
--

INSERT INTO `orderitems` (`id`, `orderId`, `electronicsId`, `itemQuantity`) VALUES
(1, 1, 1, 3),
(2, 6, 32, 1),
(3, 7, 31, 1),
(4, 7, 23, 1),
(5, 8, 39, 1),
(6, 8, 23, 1),
(7, 9, 24, 1),
(8, 9, 23, 1);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `orderId` int(21) NOT NULL,
  `userId` int(21) NOT NULL,
  `address` varchar(255) NOT NULL,
  `zipCode` int(21) NOT NULL,
  `phoneNo` bigint(21) NOT NULL,
  `amount` int(200) NOT NULL,
  `paymentMode` enum('0','1') NOT NULL DEFAULT '0' COMMENT '0=cash on delivery, \r\n1=online ',
  `orderStatus` enum('0','1','2','3','4','5','6') NOT NULL DEFAULT '0' COMMENT '0=Order Placed.\r\n1=Order Confirmed.\r\n2=Preparing your Order.\r\n3=Your order is on the way!\r\n4=Order Delivered.\r\n5=Order Denied.\r\n6=Order Cancelled.',
  `orderDate` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`orderId`, `userId`, `address`, `zipCode`, `phoneNo`, `amount`, `paymentMode`, `orderStatus`, `orderDate`) VALUES
(6, 2, 'CA 37,24th Main, 1Phase, 5th Cross Street, Phase 1, J P Nagar, Karnataka,India', 556007, 9954345852, 14000, '0', '3', '2024-03-11 15:02:13'),
(7, 1, 'CA 37,24th Main, 1Phase, 5th Cross Street, Phase 1, J P Nagar, Karnataka,India', 320545, 9954345852, 11850, '0', '0', '2024-03-30 11:27:29'),
(8, 1, 'CA 37,24th Main, 1Phase, 5th Cross Street, Phase 1, J P Nagar, Karnataka,India', 380001, 9954345852, 92750, '0', '0', '2024-04-21 12:03:18'),
(9, 3, 'CA 37,24th Main, 1Phase, 5th Cross Street, Phase 1, J P Nagar, Karnataka,India', 380054, 9954638721, 2050, '0', '4', '2024-04-21 16:53:26');

-- --------------------------------------------------------

--
-- Table structure for table `sitedetail`
--

CREATE TABLE `sitedetail` (
  `tempId` int(11) NOT NULL,
  `systemName` varchar(21) NOT NULL,
  `email` varchar(35) NOT NULL,
  `contact1` bigint(21) NOT NULL,
  `contact2` bigint(21) DEFAULT NULL COMMENT 'Optional',
  `address` text NOT NULL,
  `dateTime` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sitedetail`
--

INSERT INTO `sitedetail` (`tempId`, `systemName`, `email`, `contact1`, `contact2`, `address`, `dateTime`) VALUES
(1, 'Online Electronics ', 'paraskumar234560@gmail.com', 9712485836, 9712586837, 'Ganpat Vidyanagar Mehsana-Gozaria, Highway, Kherva, Gujarat 384012', '2024-03-03 12:31:40');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(21) NOT NULL,
  `username` varchar(21) NOT NULL,
  `firstName` varchar(21) NOT NULL,
  `lastName` varchar(21) NOT NULL,
  `email` varchar(35) NOT NULL,
  `phone` bigint(20) NOT NULL,
  `userType` enum('0','1') NOT NULL DEFAULT '0' COMMENT '0=user\r\n1=admin',
  `password` varchar(255) NOT NULL,
  `joinDate` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `firstName`, `lastName`, `email`, `phone`, `userType`, `password`, `joinDate`) VALUES
(1, 'admin', 'admin', 'admin', 'admin@gmail.com', 1111111111, '1', '$2y$10$AAfxRFOYbl7FdN17rN3fgeiPu/xQrx6MnvRGzqjVHlGqHAM4d9T1i', '2021-04-11 11:40:58'),
(2, 'paras121', 'paras', 'patel', 'paraskumar2340@gmail.com', 9954345852, '0', '$2y$10$Na2EoqL1u9bS8wW7Ec88leu/qnNDjLCW47auh4b5Tb4zGxZDZ88T6', '2024-03-11 14:53:32'),
(3, 'Paras@121', 'Paras', 'Patel', 'paraskumar2340@gmail.com', 9954345852, '0', '$2y$10$YWzMuyAWVNwB3UZJamEeW.IMsOTrUrNnBoMgsYQKyEbUhLuUOcrDy', '2024-04-21 13:18:10');

-- --------------------------------------------------------

--
-- Table structure for table `viewcart`
--

CREATE TABLE `viewcart` (
  `cartItemId` int(11) NOT NULL,
  `electronicsId` int(11) NOT NULL,
  `itemQuantity` int(100) NOT NULL,
  `userId` int(11) NOT NULL,
  `addedDate` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `viewcart`
--

INSERT INTO `viewcart` (`cartItemId`, `electronicsId`, `itemQuantity`, `userId`, `addedDate`) VALUES
(11, 23, 1, 1, '2024-04-21 13:05:16'),
(14, 23, 1, 3, '2024-04-21 16:54:49'),
(15, 24, 1, 3, '2024-04-21 16:55:01');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`categorieId`);
ALTER TABLE `categories` ADD FULLTEXT KEY `categorieName` (`categorieName`,`categorieDesc`);

--
-- Indexes for table `contact`
--
ALTER TABLE `contact`
  ADD PRIMARY KEY (`contactId`);

--
-- Indexes for table `contactreply`
--
ALTER TABLE `contactreply`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `deliverydetails`
--
ALTER TABLE `deliverydetails`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `orderId` (`orderId`);

--
-- Indexes for table `electronics`
--
ALTER TABLE `electronics`
  ADD PRIMARY KEY (`electronicsId`);
ALTER TABLE `electronics` ADD FULLTEXT KEY `electronicsName` (`electronicsName`,`electronicsDesc`);

--
-- Indexes for table `orderitems`
--
ALTER TABLE `orderitems`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`orderId`);

--
-- Indexes for table `sitedetail`
--
ALTER TABLE `sitedetail`
  ADD PRIMARY KEY (`tempId`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`) USING BTREE,
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `viewcart`
--
ALTER TABLE `viewcart`
  ADD PRIMARY KEY (`cartItemId`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `categorieId` int(12) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `contact`
--
ALTER TABLE `contact`
  MODIFY `contactId` int(21) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `contactreply`
--
ALTER TABLE `contactreply`
  MODIFY `id` int(21) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `deliverydetails`
--
ALTER TABLE `deliverydetails`
  MODIFY `id` int(21) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `electronics`
--
ALTER TABLE `electronics`
  MODIFY `electronicsId` int(12) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT for table `orderitems`
--
ALTER TABLE `orderitems`
  MODIFY `id` int(21) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `orderId` int(21) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `sitedetail`
--
ALTER TABLE `sitedetail`
  MODIFY `tempId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(21) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `viewcart`
--
ALTER TABLE `viewcart`
  MODIFY `cartItemId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
