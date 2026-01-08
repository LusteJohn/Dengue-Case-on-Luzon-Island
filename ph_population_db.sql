-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3308
-- Generation Time: Apr 08, 2025 at 01:52 PM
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
-- Database: `ph_population_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `dengue_cases`
--

CREATE TABLE `dengue_cases` (
  `cases_id` int(11) NOT NULL,
  `id` int(11) DEFAULT NULL,
  `dengue_cases` int(11) NOT NULL,
  `dengue_deaths` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dengue_cases`
--

INSERT INTO `dengue_cases` (`cases_id`, `id`, `dengue_cases`, `dengue_deaths`) VALUES
(22, 4, 12, 6),
(24, 41, 45, 19),
(25, 69, 76, 19),
(26, 13, 72, 34),
(27, 61, 76, 21),
(28, 23, 101, 29),
(29, 15, 25, 20);

-- --------------------------------------------------------

--
-- Table structure for table `ph_population`
--

CREATE TABLE `ph_population` (
  `id` int(11) NOT NULL,
  `province` varchar(255) NOT NULL,
  `capital` varchar(255) NOT NULL,
  `region` varchar(50) NOT NULL,
  `island_group` varchar(50) NOT NULL,
  `year_2020` decimal(15,2) NOT NULL,
  `year_2000` decimal(15,2) NOT NULL,
  `year_2010` decimal(15,2) NOT NULL,
  `year_2015` decimal(15,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ph_population`
--

INSERT INTO `ph_population` (`id`, `province`, `capital`, `region`, `island_group`, `year_2020`, `year_2000`, `year_2010`, `year_2015`) VALUES
(1, 'Metro Manila', 'Manila', 'NCR', 'Luzon', 13484462.00, 9932560.00, 11855975.00, 12877253.00),
(2, 'Cebu', 'Cebu City', 'VII', 'Visayas', 5151274.00, 3356137.00, 4167320.00, 4632359.00),
(3, 'Cavite', 'Imus', 'IV-A', 'Luzon', 4344829.00, 2063161.00, 3090691.00, 3678301.00),
(4, 'Bulacan', 'Malolos', 'III', 'Luzon', 3708890.00, 2234088.00, 2924433.00, 3292071.00),
(5, 'Laguna', 'Santa Cruz', 'IV-A', 'Luzon', 3382193.00, 1965872.00, 2669847.00, 3035081.00),
(6, 'Rizal', 'Antipolo', 'IV-A', 'Luzon', 3330143.00, 1707218.00, 2484840.00, 2884227.00),
(7, 'Negros Occidental', 'Bacolod', 'VI', 'Visayas', 3223955.00, 2565723.00, 2907859.00, 3059136.00),
(8, 'Pangasinan', 'Lingayen', 'I', 'Luzon', 3163190.00, 2434086.00, 2779862.00, 2956726.00),
(9, 'Batangas', 'Batangas City', 'IV-A', 'Luzon', 2908494.00, 1905348.00, 2377395.00, 2694335.00),
(10, 'Pampanga', 'San Fernando', 'III', 'Luzon', 2900637.00, 1882730.00, 2340355.00, 2609744.00),
(11, 'Iloilo', 'Iloilo City', 'VI', 'Visayas', 2509525.00, 1925573.00, 2230195.00, 2384415.00),
(12, 'Davao del Sur', 'Digos', 'XI', 'Mindanao', 2457430.00, 1651405.00, 2024206.00, 2265579.00),
(13, 'Nueva Ecija', 'Palayan', 'III', 'Luzon', 2310134.00, 1659883.00, 1955373.00, 2151461.00),
(14, 'Quezon', 'Lucena', 'IV-A', 'Luzon', 2229383.00, 1679030.00, 1987030.00, 2122830.00),
(15, 'Camarines Sur', 'Pili', 'V', 'Luzon', 2068244.00, 1551549.00, 1822371.00, 1952544.00),
(16, 'Leyte', 'Tacloban', 'VIII', 'Visayas', 2028728.00, 1592336.00, 1789158.00, 1966768.00),
(17, 'Zamboanga del Sur', 'Pagadian', 'IX', 'Mindanao', 2027902.00, 1438011.00, 1766814.00, 1872473.00),
(18, 'Isabela', 'Ilagan', 'II', 'Luzon', 1697050.00, 1287575.00, 1489645.00, 1593566.00),
(19, 'Misamis Oriental', 'Cagayan de Oro', 'X', 'Mindanao', 1685302.00, 1126215.00, 1415944.00, 1564459.00),
(20, 'South Cotabato', 'Koronadal', 'XII', 'Mindanao', 1672791.00, 1102550.00, 1365286.00, 1509735.00),
(21, 'Maguindanao', 'Datu Odin Sinsuat / Buluan', 'BARMM', 'Mindanao', 1667258.00, 964951.00, 1216504.00, 1473371.00),
(22, 'Bukidnon', 'Malaybalay', 'X', 'Mindanao', 1541308.00, 1060415.00, 1299192.00, 1415.00),
(23, 'Tarlac', 'Tarlac City', 'III', 'Luzon', 1503456.00, 1068783.00, 1273240.00, 1366027.00),
(24, 'Cotabato', 'Kidapawan', 'XII', 'Mindanao', 1490618.00, 958643.00, 1226508.00, 1379747.00),
(25, 'Negros Oriental', 'Dumaguete', 'VII', 'Visayas', 1432990.00, 1130088.00, 1286666.00, 1354995.00),
(26, 'Bohol', 'Tagbilaran', 'VII', 'Visayas', 1394329.00, 1139130.00, 1255128.00, 1313560.00),
(27, 'Albay', 'Legazpi', 'V', 'Luzon', 1374768.00, 1090907.00, 1233432.00, 1314826.00),
(28, 'Cagayan', 'Tuguegarao', 'II', 'Luzon', 1268603.00, 993580.00, 1124773.00, 1199320.00),
(29, 'Palawan', 'Puerto Princesa', 'Mimaropa', 'Luzon', 1246673.00, 755412.00, 994340.00, 1104585.00),
(30, 'Lanao del Sur', 'Marawi', 'BARMM', 'Mindanao', 1195518.00, 800162.00, 933260.00, 1045429.00),
(31, 'Davao del Norte', 'Tagum', 'XI', 'Mindanao', 1125057.00, 743811.00, 945764.00, 1016332.00),
(32, 'Lanao del Norte', 'Tubod', 'X', 'Mindanao', 1086017.00, 758123.00, 930738.00, 1019013.00),
(33, 'Zamboanga del Norte', 'Dipolog', 'IX', 'Mindanao', 1047455.00, 823130.00, 957997.00, 1011393.00),
(34, 'Sulu', 'Jolo', 'BARMM', 'Mindanao', 1000108.00, 619668.00, 718290.00, 824731.00),
(35, 'Zambales', 'Iba', 'III', 'Luzon', 909932.00, 627802.00, 755621.00, 823888.00),
(36, 'Masbate', 'Masbate City', 'V', 'Luzon', 908920.00, 707668.00, 834650.00, 892393.00),
(37, 'Oriental Mindoro', 'Calapan', 'Mimaropa', 'Luzon', 908339.00, 681818.00, 785602.00, 844059.00),
(38, 'Sultan Kudarat', 'Isulan', 'XII', 'Mindanao', 854052.00, 586505.00, 747087.00, 812095.00),
(39, 'Bataan', 'Balanga', 'III', 'Luzon', 853373.00, 557659.00, 687482.00, 760650.00),
(40, 'Sorsogon', 'Sorsogon City', 'V', 'Luzon', 828655.00, 650535.00, 740743.00, 792949.00),
(41, 'Benguet', 'La Trinidad', 'CAR', 'Luzon', 827041.00, 582515.00, 722620.00, 791590.00),
(42, 'La Union', 'San Fernando', 'I', 'Luzon', 822352.00, 657945.00, 741906.00, 786653.00),
(43, 'Capiz', 'Roxas', 'VI', 'Visayas', 804952.00, 654156.00, 719685.00, 761384.00),
(44, 'Samar', 'Catbalogan', 'VIII', 'Visayas', 793183.00, 641124.00, 733377.00, 780481.00),
(45, 'Compostela Valley', 'Nabunturan', 'XI', 'Mindanao', 767547.00, 580244.00, 687195.00, 736107.00),
(46, 'Agusan del Norte', 'Cabadbaran', 'XIII', 'Mindanao', 760413.00, 552849.00, 642196.00, 691566.00),
(47, 'Agusan del Sur', 'Prosperidad', 'XIII', 'Mindanao', 739367.00, 559294.00, 656418.00, 700653.00),
(48, 'Ilocos Sur', 'Vigan', 'I', 'Luzon', 706009.00, 594206.00, 658587.00, 689668.00),
(49, 'Zamboanga Sibugay', 'Ipil', 'IX', 'Mindanao', 669840.00, 497239.00, 584685.00, 633129.00),
(50, 'Surigao del Sur', 'Tandag', 'XIII', 'Mindanao', 642255.00, 501808.00, 561219.00, 592250.00),
(51, 'Northern Samar', 'Catarman', 'VIII', 'Visayas', 639186.00, 500639.00, 589013.00, 632379.00),
(52, 'Camarines Norte', 'Daet', 'V', 'Luzon', 629699.00, 470654.00, 542915.00, 583313.00),
(53, 'Misamis Occidental', 'Oroquieta', 'X', 'Mindanao', 617333.00, 486723.00, 567642.00, 602126.00),
(54, 'Aklan', 'Kalibo', 'VI', 'Visayas', 615475.00, 451314.00, 535725.00, 574823.00),
(55, 'Antique', 'San Jose de Buenavista', 'VI', 'Visayas', 612974.00, 472822.00, 546031.00, 582012.00),
(56, 'Ilocos Norte', 'Laoag', 'I', 'Luzon', 609588.00, 514241.00, 568017.00, 593081.00),
(57, 'Davao Oriental', 'Mati', 'XI', 'Mindanao', 576343.00, 446191.00, 517618.00, 558958.00),
(58, 'Sarangani', 'Alabel', 'XII', 'Mindanao', 558946.00, 410622.00, 498904.00, 544261.00),
(59, 'Basilan', 'Lamitan', 'BARMM', 'Mindanao', 556586.00, 332828.00, 391179.00, 459367.00),
(60, 'Surigao del Norte', 'Surigao City', 'XIII', 'Mindanao', 534636.00, 374465.00, 442588.00, 485088.00),
(61, 'Occidental Mindoro', 'Mamburao', 'Mimaropa', 'Luzon', 525354.00, 380250.00, 452971.00, 487414.00),
(62, 'Nueva Vizcaya', 'Bayombong', 'II', 'Luzon', 497432.00, 366962.00, 421355.00, 452287.00),
(63, 'Eastern Samar', 'Borongan', 'VIII', 'Visayas', 477168.00, 375822.00, 428877.00, 467160.00),
(64, 'Tawi-Tawi', 'Bongao', 'BARMM', 'Mindanao', 440276.00, 322317.00, 366550.00, 390715.00),
(65, 'Southern Leyte', 'Maasin', 'VIII', 'Visayas', 429573.00, 360160.00, 399137.00, 421750.00),
(66, 'Davao Occidental', 'Malita', 'XI', 'Mindanao', 317159.00, 254512.00, 293780.00, 316342.00),
(67, 'Romblon', 'Romblon', 'Mimaropa', 'Luzon', 308985.00, 264357.00, 283930.00, 292781.00),
(68, 'Catanduanes', 'Virac', 'V', 'Luzon', 271879.00, 215356.00, 246300.00, 260964.00),
(69, 'Abra', 'Bangued', 'CAR', 'Luzon', 250985.00, 209491.00, 234733.00, 241160.00),
(70, 'Marinduque', 'Boac', 'Mimaropa', 'Luzon', 239207.00, 217392.00, 227828.00, 234521.00),
(71, 'Aurora', 'Baler', 'III', 'Luzon', 235750.00, 173797.00, 201233.00, 214336.00),
(72, 'Kalinga', 'Tabuk', 'CAR', 'Luzon', 229570.00, 174023.00, 201613.00, 212680.00),
(73, 'Ifugao', 'Lagawe', 'CAR', 'Luzon', 207498.00, 161623.00, 191078.00, 202802.00),
(74, 'Quirino', 'Cabarroguis', 'II', 'Luzon', 203828.00, 148575.00, 176786.00, 188991.00),
(75, 'Guimaras', 'Jordan', 'VI', 'Visayas', 187842.00, 141450.00, 162943.00, 174613.00),
(76, 'Biliran', 'Naval', 'VIII', 'Visayas', 179312.00, 140274.00, 161760.00, 171612.00),
(77, 'Mountain Province', 'Bontoc', 'CAR', 'Luzon', 158200.00, 140631.00, 154187.00, 154590.00),
(78, 'Dinagat Islands', 'San Jose', 'XIII', 'Mindanao', 128117.00, 106951.00, 126803.00, 127152.00),
(79, 'Apayao', 'Kabugao', 'CAR', 'Luzon', 124366.00, 97129.00, 112636.00, 119184.00),
(80, 'Siquijor', 'Siquijor', 'VII', 'Visayas', 103395.00, 81598.00, 91066.00, 95984.00),
(81, 'Camiguin', 'Mambajao', 'X', 'Mindanao', 92808.00, 74232.00, 83807.00, 88478.00),
(82, 'Batanes', 'Basco', 'II', 'Luzon', 18831.00, 16467.00, 16604.00, 17246.00);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `dengue_cases`
--
ALTER TABLE `dengue_cases`
  ADD PRIMARY KEY (`cases_id`),
  ADD KEY `id` (`id`);

--
-- Indexes for table `ph_population`
--
ALTER TABLE `ph_population`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `dengue_cases`
--
ALTER TABLE `dengue_cases`
  MODIFY `cases_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `ph_population`
--
ALTER TABLE `ph_population`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=83;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `dengue_cases`
--
ALTER TABLE `dengue_cases`
  ADD CONSTRAINT `dengue_cases_ibfk_1` FOREIGN KEY (`id`) REFERENCES `ph_population` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
