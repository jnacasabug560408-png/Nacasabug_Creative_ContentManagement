-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 09, 2026 at 04:55 AM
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
-- Database: `contentmanagement`
--

DELIMITER $$
--
-- Procedures
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_GetCategoryContentCount` (IN `cat_id` INT)   BEGIN
    SELECT COUNT(*) FROM contents WHERE category_id = cat_id;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_PublishPost` (IN `post_id` INT)   BEGIN
    UPDATE contents 
    SET status = 'published', published_at = NOW() 
    WHERE id = post_id;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_UpdateUserStatus` (IN `u_id` INT, IN `new_status` VARCHAR(50))   BEGIN
    UPDATE users SET status = new_status WHERE id = u_id;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel-cache-content_view_1_127.0.0.1', 'b:1;', 1778295948),
('laravel-cache-content_view_2_127.0.0.1', 'b:1;', 1778295871),
('laravel-cache-news_view_7_127.0.0.1', 'b:1;', 1778296073);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `description`, `created_at`, `updated_at`) VALUES
(1, 'Technology', 'technology', NULL, '2026-05-06 17:17:11', '2026-05-06 17:17:11'),
(2, 'Programming', 'programming', NULL, '2026-05-06 17:17:24', '2026-05-06 17:17:24'),
(3, 'Web Development', 'web-development', NULL, '2026-05-06 17:17:40', '2026-05-06 17:17:40'),
(4, 'Education', 'education', NULL, '2026-05-06 17:17:53', '2026-05-06 17:17:53'),
(5, 'News', 'news', NULL, '2026-05-06 17:18:07', '2026-05-06 17:18:07'),
(6, 'Business', 'business', NULL, '2026-05-06 17:24:27', '2026-05-06 17:24:27'),
(7, 'Lifestyle', 'lifestyle', NULL, '2026-05-06 17:24:47', '2026-05-06 17:24:47'),
(8, 'Entertainment', 'entertainment', NULL, '2026-05-06 17:25:14', '2026-05-06 17:25:14'),
(9, 'Sports', 'sports', NULL, '2026-05-06 17:25:31', '2026-05-06 17:25:31'),
(10, 'Health', 'health', NULL, '2026-05-06 17:25:48', '2026-05-06 17:25:48'),
(11, 'Science', 'science', NULL, '2026-05-06 17:26:41', '2026-05-06 17:26:41'),
(12, 'Gaming', 'gaming', NULL, '2026-05-06 17:28:10', '2026-05-06 17:28:10');

-- --------------------------------------------------------

--
-- Table structure for table `comments`
--

CREATE TABLE `comments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `author_name` varchar(255) NOT NULL,
  `author_email` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `post_id` bigint(20) UNSIGNED NOT NULL,
  `parent_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` enum('pending','approved','rejected','spam') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `comments`
--

INSERT INTO `comments` (`id`, `author_name`, `author_email`, `content`, `user_id`, `post_id`, `parent_id`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Jannelle Jean', 'nelle@gmail.com', 'Amazing', 3, 1, NULL, 'approved', '2026-05-06 18:25:39', '2026-05-06 18:25:39'),
(2, 'Jannelle Jean', 'nelle@gmail.com', 'solid! congrats de la salle', 3, 2, NULL, 'approved', '2026-05-06 19:55:41', '2026-05-06 19:55:41'),
(3, 'Kaye Balestramon', 'kaye@gmail.com', 'grabi nato solid!', 1, 2, NULL, 'approved', '2026-05-06 19:57:04', '2026-05-06 19:57:04');

-- --------------------------------------------------------

--
-- Table structure for table `contents`
--

CREATE TABLE `contents` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `body` longtext NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` enum('draft','published','hidden') NOT NULL DEFAULT 'draft',
  `published_at` timestamp NULL DEFAULT NULL,
  `views` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `contents`
--

INSERT INTO `contents` (`id`, `title`, `slug`, `body`, `user_id`, `category_id`, `status`, `published_at`, `views`, `created_at`, `updated_at`) VALUES
(1, 'A New Solar Drone Stays Airborne for as Long as the Sun Shines', 'a-new-solar-drone-stays-airborne-for-as-long-as-the-sun-shines', 'A solar drone created by a father and son\r\nThe Icarus comparison doesn’t end with the concept of flight. In the Greek myth it was Daedalus who built the wings that allowed him and his son to escape from Crete. In the case of the new solar drone, there is again a father-and-son duo behind it. Mike Bell and his son Andy were already responsible for developing the fastest drone in the world, the Peregreen 2, which reached 480 km/h in 2024, a record they surpassed with the Peregreen 3 in 2025, reaching a top speed of 585 km/h.\r\n\r\nOn this occasion, however, the pair have opted to prioritise sustainability over speed. Their solar drone uses an X-shaped carbon-fibre frame designed to house three rows of nine ultra-thin solar panels and four rotors equipped with 18-inch propellers.\r\n\r\n\r\nAlongside the frame and the rotors, the aircraft includes cameras and wireless transmission systems for remote control. Thanks to the 150 watts of power it generates, it doesn’t require batteries or capacitors to fly.\r\n\r\nThe Bell family’s photovoltaic drone has already completed its maiden flight, demonstrating its operational efficiency. Fortunately, the result was rather less dramatic than Icarus’s own attempt, as can be seen in this video:\r\n\r\nOther examples of solar drones and aircraft\r\nSolar-powered flights have been a reality for several years. One example was the AtlantikSolar initiative, which in 2017 kept an unmanned aerial vehicle in the air for several hours. More recently, we’ve seen examples such as these:\r\n\r\n \r\n\r\nSkydweller. One of the most ambitious initiatives in the field of solar aviation. Closer to a satellite than anything else, this unmanned aircraft, designed to remain airborne for months, has a wingspan greater than that of a Boeing 747 and more than 17,000 photovoltaic cells. Its goal is ambitious: to demonstrate that surveillance, communications and Earth observation can be maintained from the stratosphere, where the sun never sets, without consuming a single drop of fuel.\r\nKea Atmos. Developed in New Zealand, it represents a new generation of lightweight solar aircraft for scientific missions and environmental monitoring. In 2025 it reached 17,160 metres during an eight-hour flight, an achievement for an aircraft weighing just 40 kilos with a wingspan of 12.5 metres. The project has a clear aim: long-duration stratospheric flights capable of covering natural disasters or assessing remote ecosystems without the need to refuel.\r\nRA 2.0. A solar-powered technology demonstrator developed by the university project Team ICARUS (a somewhat questionable naming choice, it has to be said). Its design focuses on full energy autonomy and the optimisation of ultra-light structures, a key approach for the next generation of solar UAVs.\r\nSolar-sail probes. Strictly speaking, these are not aircraft because they will travel through the vacuum of space, but theoretical models already propose probes with enormous sails measuring hundreds of square metres and only nanometres thick. These would capture solar photons to propel themselves through outer space. So far, prototypes such as LightSail have already demonstrated their viability in Earth orbit.', 2, 1, 'published', '2026-05-06 18:08:34', 0, '2026-05-06 18:01:40', '2026-05-06 18:08:34'),
(2, 'UAAP: La Salle reasserts mastery of National U, inches closer to Season 88 crown', 'uaap-la-salle-reasserts-mastery-of-national-u-inches-closer-to-season-88-crown', 'MANILA (UPDATED) — De La Salle University reasserted its mastery over National University to inch closer to clinching the UAAP Season 88 women\'s volleyball crown and completing a season sweep.\r\n\r\nThe Lady Spikers swept the Lady Bulldogs, 25-23, 25-18, 25-18, in Game 1 of their best-of-three Finals series in front of 15,056 fans on Wednesday at the Mall of Asia Arena in Pasay.\r\n\r\n\r\nAngel Canino led La Salle with 17 points, nine digs, and five receptions, while Shane Reterta was just as solid with 11 markers, 23 receptions, and nine digs as they moved a step towards winning their 13th championship.\r\n\r\n\"Mabagal yung start namin, pero naka-adjust naman yung team at na-handle na nila yung pressure,\" said La Salle head coach Ramil de Jesus. \"Merong disadvantage at advantage yung pahinga namin. Nung stepladder, nama-master ng ibang teams yung pressure. Tapos kami sa tuneup lang, so sinabi ko sa kanila, kailangan naming masabayan yung kalaban.\"\r\n\r\n\r\nThe Taft-based hitters will look to sustain this approach as they gun for the sweep on Saturday at 5:00 p.m. at the same Pasay venue, where maintaining their composure in crucial stretches will be key.\r\n\r\nAs La Salle trailed 14-15 in the third set, the Lady Spikers unleashed nine straight points in a surge that was halted by an Amie Provido block, giving them a 23-15 advantage.\r\n\r\nThe Lady Bulldogs scored two straight points to show signs of life, but Reterta responded with a block, while Arah Panique\'s attack went long, sealing the victory for the Lady Spikers.\r\n\r\nEarlier, after facing a 9-14 deficit in the opening set, La Salle mounted a 16-to-nine run to take the frame and build momentum that carried them through most of the match.\r\n\r\nAlthough the Lady Bulldogs opened the third set with four unanswered points, the Lady Spikers regained control and took a 16-15 lead off a net fault by Vange Alinsug—an edge they would not relinquish.\r\n\r\n\r\nProvido finished with 12 points, including four blocks, while Shevana Laput added 11 markers. Eshana Nunag orchestrated the offense with 19 excellent sets and one point in the win.\r\n\r\nOn the other hand, Panique led the three-peat-seeking Lady Bulldogs with 18 points, but their title hopes took a hit due to costly errors.\r\n\r\nAlinsug had 12 markers and five digs, while rookie Sam Cantada was limited to two points, converting just one of her 18 attack attempts.', 1, 9, 'published', '2026-05-06 19:51:57', 0, '2026-05-06 19:51:57', '2026-05-06 19:53:17');

--
-- Triggers `contents`
--
DELIMITER $$
CREATE TRIGGER `trg_auto_format_slug` BEFORE INSERT ON `contents` FOR EACH ROW BEGIN
    SET NEW.slug = LOWER(REPLACE(NEW.slug, ' ', '-'));
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_cleanup_media_on_delete` AFTER DELETE ON `contents` FOR EACH ROW BEGIN
    UPDATE media 
    SET content_id = NULL 
    WHERE content_id = OLD.id;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_validate_view_count` BEFORE UPDATE ON `contents` FOR EACH ROW BEGIN
    IF NEW.views < 0 THEN
        SET NEW.views = 0;
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `content_tag`
--

CREATE TABLE `content_tag` (
  `content_id` bigint(20) UNSIGNED NOT NULL,
  `tag_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `content_tag`
--

INSERT INTO `content_tag` (`content_id`, `tag_id`) VALUES
(1, 5),
(2, 5);

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `media`
--

CREATE TABLE `media` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `filename` varchar(255) NOT NULL,
  `original_name` varchar(255) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `mime_type` varchar(255) NOT NULL,
  `file_size` int(11) NOT NULL,
  `url` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `content_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_04_27_092326_create_categories_table', 1),
(5, '2026_04_27_092512_create_tags_table', 1),
(6, '2026_04_27_092532_create_contents_table', 1),
(7, '2026_04_27_092559_create_content_tag_table', 1),
(8, '2026_04_27_092613_create_media_table', 1),
(9, '2026_04_27_092629_create_comments_table', 1),
(10, '2026_04_29_115657_add_file_path_to_media_table', 1),
(11, '2026_05_01_183742_create_sessions_table', 1),
(12, '2026_05_02_044602_create-news-table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `news`
--

CREATE TABLE `news` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `body` text NOT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `category` varchar(255) NOT NULL DEFAULT 'General',
  `likes_count` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `news`
--

INSERT INTO `news` (`id`, `user_id`, `title`, `body`, `photo`, `category`, `likes_count`, `created_at`, `updated_at`) VALUES
(4, 2, 'Albert delos Santos rules men’s 71kg at IWF Junior Championships', 'MANILA – Filipino Albert delos Santos secured the men’s 71kg gold medal Tuesday morning (Philippine time) at the IWF World Junior Championships in Ismailia, Egypt.\r\n\r\nThe 19-year-old delos Santos lifted 175kg in the clean and jerk to secure the title, then jumped 12kg to better his own junior world record to finish 17kg clear on 139-187-326.\r\n\r\nAt the end of the 71kg session, delos Santos ran off the platform to hug his mother, Diwa, who produced a photo of her late husband, Alvin, a former national player who died of liver cancer two months ago.\r\n\r\nDelos Santos kissed the photo, saying, “I did it for him! I did it for him!”\r\n\r\n“Last-minute clutch because a week before we left, I injured my lower back, so I had to stay focused in recovery and not lose hope,” he said in an online interview.\r\n\r\n“The world record is for my papa,” added the second-year financial management student from Universidad de Zamboanga.\r\n\r\nYash Khandagale of India pocketed the silver in snatch (140), bronze in clean and jerk (169), and silver on total (309).\r\n\r\nJimmy Lopez of Ecuador ranked third on total despite being eighth in snatch and fourth in clean and jerk. He made 134-167-301.', 'https://res.cloudinary.com/dtc3jr6gg/image/upload/v1778075149/news-photos/qyvradnhgtczi5eewywe.png', 'Sports', 1, '2026-05-06 05:46:05', '2026-05-06 18:27:02'),
(6, 2, 'BINI \'overwhelmed\' at Senate recognition: \'Malaking bagay ito sa amin\'', 'MANILA -- The members of BINI were \"overwhelmed\" to be recognized by the Philippine Senate for their historic performance at music festival Coachella last month.\r\n\r\nAll eight members appeared at the Senate on Wednesday as the upper house adopted Senate Resolution 370, sponsored by Senator Bam Aquino.\r\n\r\nIn his sponsorship speech, Aquino hailed BINI for showcasing the talent of Filipinos on the global stage.\r\n\r\n\"Sa kauna-unahang pagkakataon, isang Filipino group ang nagtanghal sa isa sa pinakamalaki at pinakasikat na music festivals sa buong mundo. Masasabi natin na ang tagumpay na ito ay isang Salamin ng galing at talento ng Pilipino sa pandaigdigang entablado,\" he said.\r\n\r\n\"Ang tagumpay ng BINI ay isang panalong dapat ipagdiwang sa gitna ng mga hamon at krisis na kinakaharap ng ating bansa.\"\r\n\r\nThe Nation\'s Girl Group were also praised by Senators Joel Villanueva, Erwin and Raffy Tulfo, Risa Hontiveros, Jinggoy Estrada, Loren Legarda and Kiko Pangilinan, who delivered their own manifestations.\r\n\r\n\"Sobrang overwhelming po ng ano sa loob, kasi parang yun nga’ng Sinabi ni Senator Loren Legarda kanina na sanay kaming makita na sobrang serious nila, and kanina nagbibiruan sila,\" BINI Jhoanna said afterward.\r\n\r\n\"And also sobrang grateful kami kasi di namin inexpect na mangyayari to, na makakatungtong kami sa ibang stage, sa Senate naman. So thank you po sa pagkilala. Parang navalidate din lahat ng hardwork, malaking bagay ito sa amin,\" she added.\r\n\r\n\"Laging joke namin, kaninong panaginip to? Kasi hindi namin akalain na marerecognize yung hardwork namin,\" said BINI Colet.\r\n\r\n\"Sobrang swerte namin kasi meron kaming means ma-put into reality yung mga creative juices namin,\" said BINI Maloi. \"Pero I believe na hindi lang siya dapat na-aapply sa amin.\r\n\r\n\"I believe na dapat ma-share ito to all of the artists, hindi lang mga OPM artists kungdi pati lahat ng mga creatives out there na walang means, walang outlet, walang platform for it,\" she stressed.\r\n\r\n\"Naniniwala po kaming lahat na malaki ang potential ng mga Pilipino artists, ang dami pang kayang ipakita, ibigay out there globally,\" added BINI Gwen.\r\n\r\n\"Now is the time na tayong mga Pinoy talents, mga Pinoy creativity, Pinoy culture ay makilala din internationally, Kasi kung kaya ng ibang lahi, kayang-kaya rin nating makipagsabayan kaya now is the time, mag-go tayo sa global stage,\" BINI Stacey said.\r\n\r\nAfter Coachella, BINI will kick off their \"Signals\" world tour and take part at the 2026 Summer Sonic Festival in Japan in August.', 'https://res.cloudinary.com/dtc3jr6gg/image/upload/v1778120467/news-photos/zr0xuxlnkwdlinokj4kc.png', 'Entertainment', 1, '2026-05-06 18:24:07', '2026-05-06 18:26:12'),
(7, 1, 'AI coding tools write more code, but developers carry the risk', 'OpenAI president Greg Brockman said AI coding tools are taking on a larger share of software development work, according to Business Insider, which reported his remarks from a Sequoia Capital talk.\r\n\r\nDuring the talk, Brockman said agentic coding tools had changed quickly over a short period. The tools went from writing about 20% of code to writing 80% of code over the course of December, he said.\r\n\r\nBrockman said that the level of use changes the role of AI in software development. Rather than serving as a side tool, he said AI-generated code has become a central part of the work developers are doing.', 'https://res.cloudinary.com/dtc3jr6gg/image/upload/v1778202703/news-photos/ljp7qdmpxasmvr7hvqnu.png', 'Technology', 0, '2026-05-07 17:12:11', '2026-05-07 17:12:11');

-- --------------------------------------------------------

--
-- Table structure for table `news_comments`
--

CREATE TABLE `news_comments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `news_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `body` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `news_comments`
--

INSERT INTO `news_comments` (`id`, `news_id`, `user_id`, `body`, `created_at`, `updated_at`) VALUES
(1, 6, 3, 'Congrats bini! so proud of you guys', '2026-05-06 18:26:32', '2026-05-06 18:26:32'),
(2, 4, 3, 'proud being a filipino', '2026-05-06 18:27:27', '2026-05-06 18:27:27');

-- --------------------------------------------------------

--
-- Table structure for table `news_likes`
--

CREATE TABLE `news_likes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `news_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `news_likes`
--

INSERT INTO `news_likes` (`id`, `news_id`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 6, 3, '2026-05-06 18:26:12', '2026-05-06 18:26:12'),
(2, 4, 3, '2026-05-06 18:27:02', '2026-05-06 18:27:02');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('B7vYxnLMySRmxUpmY1YOXxg5MY8danp4d0wU0sdw', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 OPR/130.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic1lnekNPSVNBSWhQQkRGeUZlWWdzOVFpemJSYXRxUVBtc1hPNXg5MyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1778292214),
('nRUoGwIr8bl1ptng8tBWjaZroymLjeFrBVx6PrCh', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiY3IwTjZLR3d5aTVKMnlheUtUa0dpUTZyRnUzSEczRVQwR3A1aW9jSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9wb3N0cyI7czo1OiJyb3V0ZSI7czoxODoicG9zdHMucHVibGljLmluZGV4Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTt9', 1778295039);

-- --------------------------------------------------------

--
-- Table structure for table `tags`
--

CREATE TABLE `tags` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tags`
--

INSERT INTO `tags` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES
(1, 'Laravel', 'laravel', '2026-05-06 17:18:26', '2026-05-06 17:18:26'),
(2, 'PHP', 'php', '2026-05-06 17:18:41', '2026-05-06 17:18:41'),
(3, 'Tutorial', 'tutorial', '2026-05-06 17:18:53', '2026-05-06 17:18:53'),
(4, 'Tips', 'tips', '2026-05-06 17:19:00', '2026-05-06 17:19:00'),
(5, 'Breaking News', 'breaking-news', '2026-05-06 17:19:07', '2026-05-06 17:19:07');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','editor','author','creator','subscriber') NOT NULL DEFAULT 'subscriber',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `name`, `password`, `role`, `is_active`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Kaye', 'kaye@gmail.com', 'Kaye Balestramon', '$2y$12$.x.us6L1L17QvyMhdcA2eOus8z/IsSyTcPlNcAOOoSwjep7a.VAb.', 'admin', 1, NULL, '2026-05-06 02:24:13', '2026-05-06 02:24:13'),
(2, 'Jillian', 'jillian@gmail.com', 'Jillian Grace', '$2y$12$HIgWcwiz0unK1kPSGUbxDea1E4QQ5lI5eKU3mbKXiKkI/Mkk.M6Fu', 'author', 1, NULL, '2026-05-06 02:25:19', '2026-05-06 02:25:19'),
(3, 'Nelle', 'nelle@gmail.com', 'Jannelle Jean', '$2y$12$AldTS6dGuG3gpNKRIfrJTOi432N9cgBYR1wffHPaDoDgZHJe7DwZS', 'subscriber', 1, NULL, '2026-05-06 02:26:00', '2026-05-06 02:26:00');

-- --------------------------------------------------------

--
-- Stand-in structure for view `view_admin_content_control`
-- (See below for the actual view)
--
CREATE TABLE `view_admin_content_control` (
`id` bigint(20) unsigned
,`title` varchar(255)
,`status` enum('draft','published','hidden')
,`created_at` timestamp
,`author_name` varchar(255)
,`author_role` enum('admin','editor','author','creator','subscriber')
,`category_name` varchar(255)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `view_category_stats`
-- (See below for the actual view)
--
CREATE TABLE `view_category_stats` (
`id` bigint(20) unsigned
,`category_name` varchar(255)
,`total_contents` bigint(21)
,`published_count` decimal(22,0)
,`draft_count` decimal(22,0)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `view_published_posts`
-- (See below for the actual view)
--
CREATE TABLE `view_published_posts` (
`id` bigint(20) unsigned
,`title` varchar(255)
,`slug` varchar(255)
,`body` longtext
,`created_at` timestamp
,`published_at` timestamp
,`author_name` varchar(255)
,`category_name` varchar(255)
);

-- --------------------------------------------------------

--
-- Structure for view `view_admin_content_control`
--
DROP TABLE IF EXISTS `view_admin_content_control`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_admin_content_control`  AS SELECT `c`.`id` AS `id`, `c`.`title` AS `title`, `c`.`status` AS `status`, `c`.`created_at` AS `created_at`, `u`.`name` AS `author_name`, `u`.`role` AS `author_role`, `cat`.`name` AS `category_name` FROM ((`contents` `c` left join `users` `u` on(`c`.`user_id` = `u`.`id`)) left join `categories` `cat` on(`c`.`category_id` = `cat`.`id`)) ;

-- --------------------------------------------------------

--
-- Structure for view `view_category_stats`
--
DROP TABLE IF EXISTS `view_category_stats`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_category_stats`  AS SELECT `cat`.`id` AS `id`, `cat`.`name` AS `category_name`, count(`c`.`id`) AS `total_contents`, sum(case when `c`.`status` = 'published' then 1 else 0 end) AS `published_count`, sum(case when `c`.`status` = 'draft' then 1 else 0 end) AS `draft_count` FROM (`categories` `cat` left join `contents` `c` on(`cat`.`id` = `c`.`category_id`)) GROUP BY `cat`.`id`, `cat`.`name` ;

-- --------------------------------------------------------

--
-- Structure for view `view_published_posts`
--
DROP TABLE IF EXISTS `view_published_posts`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_published_posts`  AS SELECT `c`.`id` AS `id`, `c`.`title` AS `title`, `c`.`slug` AS `slug`, `c`.`body` AS `body`, `c`.`created_at` AS `created_at`, `c`.`published_at` AS `published_at`, `u`.`name` AS `author_name`, `cat`.`name` AS `category_name` FROM ((`contents` `c` left join `users` `u` on(`c`.`user_id` = `u`.`id`)) left join `categories` `cat` on(`c`.`category_id` = `cat`.`id`)) WHERE `c`.`status` = 'published' ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `comments_user_id_foreign` (`user_id`),
  ADD KEY `comments_post_id_foreign` (`post_id`),
  ADD KEY `comments_parent_id_foreign` (`parent_id`);

--
-- Indexes for table `contents`
--
ALTER TABLE `contents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `contents_user_id_foreign` (`user_id`),
  ADD KEY `contents_category_id_foreign` (`category_id`);

--
-- Indexes for table `content_tag`
--
ALTER TABLE `content_tag`
  ADD UNIQUE KEY `content_tag_content_id_tag_id_unique` (`content_id`,`tag_id`),
  ADD KEY `content_tag_tag_id_foreign` (`tag_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `media`
--
ALTER TABLE `media`
  ADD PRIMARY KEY (`id`),
  ADD KEY `media_user_id_foreign` (`user_id`),
  ADD KEY `media_content_id_foreign` (`content_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `news`
--
ALTER TABLE `news`
  ADD PRIMARY KEY (`id`),
  ADD KEY `news_user_id_foreign` (`user_id`);

--
-- Indexes for table `news_comments`
--
ALTER TABLE `news_comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `news_comments_news_id_foreign` (`news_id`),
  ADD KEY `news_comments_user_id_foreign` (`user_id`);

--
-- Indexes for table `news_likes`
--
ALTER TABLE `news_likes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `news_likes_news_id_user_id_unique` (`news_id`,`user_id`),
  ADD KEY `news_likes_user_id_foreign` (`user_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `tags`
--
ALTER TABLE `tags`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tags_name_unique` (`name`),
  ADD UNIQUE KEY `tags_slug_unique` (`slug`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_username_unique` (`username`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `comments`
--
ALTER TABLE `comments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `contents`
--
ALTER TABLE `contents`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `media`
--
ALTER TABLE `media`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `news`
--
ALTER TABLE `news`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `news_comments`
--
ALTER TABLE `news_comments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `news_likes`
--
ALTER TABLE `news_likes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tags`
--
ALTER TABLE `tags`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `comments`
--
ALTER TABLE `comments`
  ADD CONSTRAINT `comments_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `comments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `comments_post_id_foreign` FOREIGN KEY (`post_id`) REFERENCES `contents` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `comments_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `contents`
--
ALTER TABLE `contents`
  ADD CONSTRAINT `contents_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `contents_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `content_tag`
--
ALTER TABLE `content_tag`
  ADD CONSTRAINT `content_tag_content_id_foreign` FOREIGN KEY (`content_id`) REFERENCES `contents` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `content_tag_tag_id_foreign` FOREIGN KEY (`tag_id`) REFERENCES `tags` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `media`
--
ALTER TABLE `media`
  ADD CONSTRAINT `media_content_id_foreign` FOREIGN KEY (`content_id`) REFERENCES `contents` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `media_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `news`
--
ALTER TABLE `news`
  ADD CONSTRAINT `news_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `news_comments`
--
ALTER TABLE `news_comments`
  ADD CONSTRAINT `news_comments_news_id_foreign` FOREIGN KEY (`news_id`) REFERENCES `news` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `news_comments_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `news_likes`
--
ALTER TABLE `news_likes`
  ADD CONSTRAINT `news_likes_news_id_foreign` FOREIGN KEY (`news_id`) REFERENCES `news` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `news_likes_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
