-- phpMyAdmin SQL Dump
-- version 3.1.1
-- http://www.phpmyadmin.net
--
-- Host: localhost
-- Generation Time: Nov 23, 2026 at 08:14 PM
-- Server version: 5.1.30
-- PHP Version: 5.2.8

SET SQL_MODE="NO_AUTO_VALUE_ON_ZERO";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

--
-- Database: `hr_mysql`
--

-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_attendance`
--

CREATE TABLE IF NOT EXISTS `hs_hr_attendance` (
  `attendance_id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `punchin_time` datetime DEFAULT NULL,
  `punchout_time` datetime DEFAULT NULL,
  `in_note` varchar(250) DEFAULT NULL,
  `out_note` varchar(250) DEFAULT NULL,
  `timestamp_diff` int(11) NOT NULL,
  `status` enum('0','1') DEFAULT NULL,
  PRIMARY KEY (`attendance_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_attendance`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_compstructtree`
--

CREATE TABLE IF NOT EXISTS `hs_hr_compstructtree` (
  `title` tinytext NOT NULL,
  `description` text NOT NULL,
  `loc_code` varchar(13) DEFAULT NULL,
  `lft` int(4) NOT NULL DEFAULT '0',
  `rgt` int(4) NOT NULL DEFAULT '0',
  `id` int(6) NOT NULL,
  `parnt` int(6) NOT NULL DEFAULT '0',
  `dept_id` varchar(32) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `loc_code` (`loc_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_compstructtree`
--

INSERT INTO `hs_hr_compstructtree` (`title`, `description`, `loc_code`, `lft`, `rgt`, `id`, `parnt`, `dept_id`) VALUES
('', 'Parent Company', NULL, 1, 2, 1, 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_comp_property`
--

CREATE TABLE IF NOT EXISTS `hs_hr_comp_property` (
  `prop_id` int(11) NOT NULL AUTO_INCREMENT,
  `prop_name` varchar(250) NOT NULL,
  `emp_id` int(7) DEFAULT NULL,
  PRIMARY KEY (`prop_id`),
  KEY `emp_id` (`emp_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 AUTO_INCREMENT=1 ;

--
-- Dumping data for table `hs_hr_comp_property`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_config`
--

CREATE TABLE IF NOT EXISTS `hs_hr_config` (
  `key` varchar(100) NOT NULL DEFAULT '',
  `value` varchar(100) NOT NULL DEFAULT '',
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_config`
--

INSERT INTO `hs_hr_config` (`key`, `value`) VALUES
('attendanceEmpChangeTime', 'No'),
('attendanceEmpEditSubmitted', 'No'),
('attendanceSupEditSubmitted', 'No'),
('hsp_accrued_last_updated', '0000-00-00'),
('hsp_current_plan', '0'),
('hsp_used_last_updated', '0000-00-00'),
('ldap_domain_name', ''),
('ldap_port', ''),
('ldap_server', ''),
('ldap_status', '');

-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_country`
--

CREATE TABLE IF NOT EXISTS `hs_hr_country` (
  `cou_code` char(2) NOT NULL DEFAULT '',
  `name` varchar(80) NOT NULL DEFAULT '',
  `cou_name` varchar(80) NOT NULL DEFAULT '',
  `iso3` char(3) DEFAULT NULL,
  `numcode` smallint(6) DEFAULT NULL,
  PRIMARY KEY (`cou_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_country`
--

INSERT INTO `hs_hr_country` (`cou_code`, `name`, `cou_name`, `iso3`, `numcode`) VALUES
('AD', 'ANDORRA', 'Andorra', 'AND', 20),
('AE', 'UNITED ARAB EMIRATES', 'United Arab Emirates', 'ARE', 784),
('AF', 'AFGHANISTAN', 'Afghanistan', 'AFG', 4),
('AG', 'ANTIGUA AND BARBUDA', 'Antigua and Barbuda', 'ATG', 28),
('AI', 'ANGUILLA', 'Anguilla', 'AIA', 660),
('AL', 'ALBANIA', 'Albania', 'ALB', 8),
('AM', 'ARMENIA', 'Armenia', 'ARM', 51),
('AN', 'NETHERLANDS ANTILLES', 'Netherlands Antilles', 'ANT', 530),
('AO', 'ANGOLA', 'Angola', 'AGO', 24),
('AQ', 'ANTARCTICA', 'Antarctica', NULL, NULL),
('AR', 'ARGENTINA', 'Argentina', 'ARG', 32),
('AS', 'AMERICAN SAMOA', 'American Samoa', 'ASM', 16),
('AT', 'AUSTRIA', 'Austria', 'AUT', 40),
('AU', 'AUSTRALIA', 'Australia', 'AUS', 36),
('AW', 'ARUBA', 'Aruba', 'ABW', 533),
('AZ', 'AZERBAIJAN', 'Azerbaijan', 'AZE', 31),
('BA', 'BOSNIA AND HERZEGOVINA', 'Bosnia and Herzegovina', 'BIH', 70),
('BB', 'BARBADOS', 'Barbados', 'BRB', 52),
('BD', 'BANGLADESH', 'Bangladesh', 'BGD', 50),
('BE', 'BELGIUM', 'Belgium', 'BEL', 56),
('BF', 'BURKINA FASO', 'Burkina Faso', 'BFA', 854),
('BG', 'BULGARIA', 'Bulgaria', 'BGR', 100),
('BH', 'BAHRAIN', 'Bahrain', 'BHR', 48),
('BI', 'BURUNDI', 'Burundi', 'BDI', 108),
('BJ', 'BENIN', 'Benin', 'BEN', 204),
('BM', 'BERMUDA', 'Bermuda', 'BMU', 60),
('BN', 'BRUNEI DARUSSALAM', 'Brunei Darussalam', 'BRN', 96),
('BO', 'BOLIVIA', 'Bolivia', 'BOL', 68),
('BR', 'BRAZIL', 'Brazil', 'BRA', 76),
('BS', 'BAHAMAS', 'Bahamas', 'BHS', 44),
('BT', 'BHUTAN', 'Bhutan', 'BTN', 64),
('BV', 'BOUVET ISLAND', 'Bouvet Island', NULL, NULL),
('BW', 'BOTSWANA', 'Botswana', 'BWA', 72),
('BY', 'BELARUS', 'Belarus', 'BLR', 112),
('BZ', 'BELIZE', 'Belize', 'BLZ', 84),
('CA', 'CANADA', 'Canada', 'CAN', 124),
('CC', 'COCOS (KEELING) ISLANDS', 'Cocos (Keeling) Islands', NULL, NULL),
('CD', 'CONGO, THE DEMOCRATIC REPUBLIC OF THE', 'Congo, the Democratic Republic of the', 'COD', 180),
('CF', 'CENTRAL AFRICAN REPUBLIC', 'Central African Republic', 'CAF', 140),
('CG', 'CONGO', 'Congo', 'COG', 178),
('CH', 'SWITZERLAND', 'Switzerland', 'CHE', 756),
('CI', 'COTE D''IVOIRE', 'Cote D''Ivoire', 'CIV', 384),
('CK', 'COOK ISLANDS', 'Cook Islands', 'COK', 184),
('CL', 'CHILE', 'Chile', 'CHL', 152),
('CM', 'CAMEROON', 'Cameroon', 'CMR', 120),
('CN', 'CHINA', 'China', 'CHN', 156),
('CO', 'COLOMBIA', 'Colombia', 'COL', 170),
('CR', 'COSTA RICA', 'Costa Rica', 'CRI', 188),
('CS', 'SERBIA AND MONTENEGRO', 'Serbia and Montenegro', NULL, NULL),
('CU', 'CUBA', 'Cuba', 'CUB', 192),
('CV', 'CAPE VERDE', 'Cape Verde', 'CPV', 132),
('CX', 'CHRISTMAS ISLAND', 'Christmas Island', NULL, NULL),
('CY', 'CYPRUS', 'Cyprus', 'CYP', 196),
('CZ', 'CZECH REPUBLIC', 'Czech Republic', 'CZE', 203),
('DE', 'GERMANY', 'Germany', 'DEU', 276),
('DJ', 'DJIBOUTI', 'Djibouti', 'DJI', 262),
('DK', 'DENMARK', 'Denmark', 'DNK', 208),
('DM', 'DOMINICA', 'Dominica', 'DMA', 212),
('DO', 'DOMINICAN REPUBLIC', 'Dominican Republic', 'DOM', 214),
('DZ', 'ALGERIA', 'Algeria', 'DZA', 12),
('EC', 'ECUADOR', 'Ecuador', 'ECU', 218),
('EE', 'ESTONIA', 'Estonia', 'EST', 233),
('EG', 'EGYPT', 'Egypt', 'EGY', 818),
('EH', 'WESTERN SAHARA', 'Western Sahara', 'ESH', 732),
('ER', 'ERITREA', 'Eritrea', 'ERI', 232),
('ES', 'SPAIN', 'Spain', 'ESP', 724),
('ET', 'ETHIOPIA', 'Ethiopia', 'ETH', 231),
('FI', 'FINLAND', 'Finland', 'FIN', 246),
('FJ', 'FIJI', 'Fiji', 'FJI', 242),
('FK', 'FALKLAND ISLANDS (MALVINAS)', 'Falkland Islands (Malvinas)', 'FLK', 238),
('FM', 'MICRONESIA, FEDERATED STATES OF', 'Micronesia, Federated States of', 'FSM', 583),
('FO', 'FAROE ISLANDS', 'Faroe Islands', 'FRO', 234),
('FR', 'FRANCE', 'France', 'FRA', 250),
('GA', 'GABON', 'Gabon', 'GAB', 266),
('GB', 'UNITED KINGDOM', 'United Kingdom', 'GBR', 826),
('GD', 'GRENADA', 'Grenada', 'GRD', 308),
('GE', 'GEORGIA', 'Georgia', 'GEO', 268),
('GF', 'FRENCH GUIANA', 'French Guiana', 'GUF', 254),
('GH', 'GHANA', 'Ghana', 'GHA', 288),
('GI', 'GIBRALTAR', 'Gibraltar', 'GIB', 292),
('GL', 'GREENLAND', 'Greenland', 'GRL', 304),
('GM', 'GAMBIA', 'Gambia', 'GMB', 270),
('GN', 'GUINEA', 'Guinea', 'GIN', 324),
('GP', 'GUADELOUPE', 'Guadeloupe', 'GLP', 312),
('GQ', 'EQUATORIAL GUINEA', 'Equatorial Guinea', 'GNQ', 226),
('GR', 'GREECE', 'Greece', 'GRC', 300),
('GS', 'SOUTH GEORGIA AND THE SOUTH SANDWICH ISLANDS', 'South Georgia and the South Sandwich Islands', NULL, NULL),
('GT', 'GUATEMALA', 'Guatemala', 'GTM', 320),
('GU', 'GUAM', 'Guam', 'GUM', 316),
('GW', 'GUINEA-BISSAU', 'Guinea-Bissau', 'GNB', 624),
('GY', 'GUYANA', 'Guyana', 'GUY', 328),
('HK', 'HONG KONG', 'Hong Kong', 'HKG', 344),
('HM', 'HEARD ISLAND AND MCDONALD ISLANDS', 'Heard Island and Mcdonald Islands', NULL, NULL),
('HN', 'HONDURAS', 'Honduras', 'HND', 340),
('HR', 'CROATIA', 'Croatia', 'HRV', 191),
('HT', 'HAITI', 'Haiti', 'HTI', 332),
('HU', 'HUNGARY', 'Hungary', 'HUN', 348),
('ID', 'INDONESIA', 'Indonesia', 'IDN', 360),
('IE', 'IRELAND', 'Ireland', 'IRL', 372),
('IL', 'ISRAEL', 'Israel', 'ISR', 376),
('IN', 'INDIA', 'India', 'IND', 356),
('IO', 'BRITISH INDIAN OCEAN TERRITORY', 'British Indian Ocean Territory', NULL, NULL),
('IQ', 'IRAQ', 'Iraq', 'IRQ', 368),
('IR', 'IRAN, ISLAMIC REPUBLIC OF', 'Iran, Islamic Republic of', 'IRN', 364),
('IS', 'ICELAND', 'Iceland', 'ISL', 352),
('IT', 'ITALY', 'Italy', 'ITA', 380),
('JM', 'JAMAICA', 'Jamaica', 'JAM', 388),
('JO', 'JORDAN', 'Jordan', 'JOR', 400),
('JP', 'JAPAN', 'Japan', 'JPN', 392),
('KE', 'KENYA', 'Kenya', 'KEN', 404),
('KG', 'KYRGYZSTAN', 'Kyrgyzstan', 'KGZ', 417),
('KH', 'CAMBODIA', 'Cambodia', 'KHM', 116),
('KI', 'KIRIBATI', 'Kiribati', 'KIR', 296),
('KM', 'COMOROS', 'Comoros', 'COM', 174),
('KN', 'SAINT KITTS AND NEVIS', 'Saint Kitts and Nevis', 'KNA', 659),
('KP', 'KOREA, DEMOCRATIC PEOPLE''S REPUBLIC OF', 'Korea, Democratic People''s Republic of', 'PRK', 408),
('KR', 'KOREA, REPUBLIC OF', 'Korea, Republic of', 'KOR', 410),
('KW', 'KUWAIT', 'Kuwait', 'KWT', 414),
('KY', 'CAYMAN ISLANDS', 'Cayman Islands', 'CYM', 136),
('KZ', 'KAZAKHSTAN', 'Kazakhstan', 'KAZ', 398),
('LA', 'LAO PEOPLE''S DEMOCRATIC REPUBLIC', 'Lao People''s Democratic Republic', 'LAO', 418),
('LB', 'LEBANON', 'Lebanon', 'LBN', 422),
('LC', 'SAINT LUCIA', 'Saint Lucia', 'LCA', 662),
('LI', 'LIECHTENSTEIN', 'Liechtenstein', 'LIE', 438),
('LK', 'SRI LANKA', 'Sri Lanka', 'LKA', 144),
('LR', 'LIBERIA', 'Liberia', 'LBR', 430),
('LS', 'LESOTHO', 'Lesotho', 'LSO', 426),
('LT', 'LITHUANIA', 'Lithuania', 'LTU', 440),
('LU', 'LUXEMBOURG', 'Luxembourg', 'LUX', 442),
('LV', 'LATVIA', 'Latvia', 'LVA', 428),
('LY', 'LIBYAN ARAB JAMAHIRIYA', 'Libyan Arab Jamahiriya', 'LBY', 434),
('MA', 'MOROCCO', 'Morocco', 'MAR', 504),
('MC', 'MONACO', 'Monaco', 'MCO', 492),
('MD', 'MOLDOVA, REPUBLIC OF', 'Moldova, Republic of', 'MDA', 498),
('MG', 'MADAGASCAR', 'Madagascar', 'MDG', 450),
('MH', 'MARSHALL ISLANDS', 'Marshall Islands', 'MHL', 584),
('MK', 'MACEDONIA, THE FORMER YUGOSLAV REPUBLIC OF', 'Macedonia, the Former Yugoslav Republic of', 'MKD', 807),
('ML', 'MALI', 'Mali', 'MLI', 466),
('MM', 'MYANMAR', 'Myanmar', 'MMR', 104),
('MN', 'MONGOLIA', 'Mongolia', 'MNG', 496),
('MO', 'MACAO', 'Macao', 'MAC', 446),
('MP', 'NORTHERN MARIANA ISLANDS', 'Northern Mariana Islands', 'MNP', 580),
('MQ', 'MARTINIQUE', 'Martinique', 'MTQ', 474),
('MR', 'MAURITANIA', 'Mauritania', 'MRT', 478),
('MS', 'MONTSERRAT', 'Montserrat', 'MSR', 500),
('MT', 'MALTA', 'Malta', 'MLT', 470),
('MU', 'MAURITIUS', 'Mauritius', 'MUS', 480),
('MV', 'MALDIVES', 'Maldives', 'MDV', 462),
('MW', 'MALAWI', 'Malawi', 'MWI', 454),
('MX', 'MEXICO', 'Mexico', 'MEX', 484),
('MY', 'MALAYSIA', 'Malaysia', 'MYS', 458),
('MZ', 'MOZAMBIQUE', 'Mozambique', 'MOZ', 508),
('NA', 'NAMIBIA', 'Namibia', 'NAM', 516),
('NC', 'NEW CALEDONIA', 'New Caledonia', 'NCL', 540),
('NE', 'NIGER', 'Niger', 'NER', 562),
('NF', 'NORFOLK ISLAND', 'Norfolk Island', 'NFK', 574),
('NG', 'NIGERIA', 'Nigeria', 'NGA', 566),
('NI', 'NICARAGUA', 'Nicaragua', 'NIC', 558),
('NL', 'NETHERLANDS', 'Netherlands', 'NLD', 528),
('NO', 'NORWAY', 'Norway', 'NOR', 578),
('NP', 'NEPAL', 'Nepal', 'NPL', 524),
('NR', 'NAURU', 'Nauru', 'NRU', 520),
('NU', 'NIUE', 'Niue', 'NIU', 570),
('NZ', 'NEW ZEALAND', 'New Zealand', 'NZL', 554),
('OM', 'OMAN', 'Oman', 'OMN', 512),
('PA', 'PANAMA', 'Panama', 'PAN', 591),
('PE', 'PERU', 'Peru', 'PER', 604),
('PF', 'FRENCH POLYNESIA', 'French Polynesia', 'PYF', 258),
('PG', 'PAPUA NEW GUINEA', 'Papua New Guinea', 'PNG', 598),
('PH', 'PHILIPPINES', 'Philippines', 'PHL', 608),
('PK', 'PAKISTAN', 'Pakistan', 'PAK', 586),
('PL', 'POLAND', 'Poland', 'POL', 616),
('PM', 'SAINT PIERRE AND MIQUELON', 'Saint Pierre and Miquelon', 'SPM', 666),
('PN', 'PITCAIRN', 'Pitcairn', 'PCN', 612),
('PR', 'PUERTO RICO', 'Puerto Rico', 'PRI', 630),
('PS', 'PALESTINIAN TERRITORY, OCCUPIED', 'Palestinian Territory, Occupied', NULL, NULL),
('PT', 'PORTUGAL', 'Portugal', 'PRT', 620),
('PW', 'PALAU', 'Palau', 'PLW', 585),
('PY', 'PARAGUAY', 'Paraguay', 'PRY', 600),
('QA', 'QATAR', 'Qatar', 'QAT', 634),
('RE', 'REUNION', 'Reunion', 'REU', 638),
('RO', 'ROMANIA', 'Romania', 'ROM', 642),
('RU', 'RUSSIAN FEDERATION', 'Russian Federation', 'RUS', 643),
('RW', 'RWANDA', 'Rwanda', 'RWA', 646),
('SA', 'SAUDI ARABIA', 'Saudi Arabia', 'SAU', 682),
('SB', 'SOLOMON ISLANDS', 'Solomon Islands', 'SLB', 90),
('SC', 'SEYCHELLES', 'Seychelles', 'SYC', 690),
('SD', 'SUDAN', 'Sudan', 'SDN', 736),
('SE', 'SWEDEN', 'Sweden', 'SWE', 752),
('SG', 'SINGAPORE', 'Singapore', 'SGP', 702),
('SH', 'SAINT HELENA', 'Saint Helena', 'SHN', 654),
('SI', 'SLOVENIA', 'Slovenia', 'SVN', 705),
('SJ', 'SVALBARD AND JAN MAYEN', 'Svalbard and Jan Mayen', 'SJM', 744),
('SK', 'SLOVAKIA', 'Slovakia', 'SVK', 703),
('SL', 'SIERRA LEONE', 'Sierra Leone', 'SLE', 694),
('SM', 'SAN MARINO', 'San Marino', 'SMR', 674),
('SN', 'SENEGAL', 'Senegal', 'SEN', 686),
('SO', 'SOMALIA', 'Somalia', 'SOM', 706),
('SR', 'SURINAME', 'Suriname', 'SUR', 740),
('ST', 'SAO TOME AND PRINCIPE', 'Sao Tome and Principe', 'STP', 678),
('SV', 'EL SALVADOR', 'El Salvador', 'SLV', 222),
('SY', 'SYRIAN ARAB REPUBLIC', 'Syrian Arab Republic', 'SYR', 760),
('SZ', 'SWAZILAND', 'Swaziland', 'SWZ', 748),
('TC', 'TURKS AND CAICOS ISLANDS', 'Turks and Caicos Islands', 'TCA', 796),
('TD', 'CHAD', 'Chad', 'TCD', 148),
('TF', 'FRENCH SOUTHERN TERRITORIES', 'French Southern Territories', NULL, NULL),
('TG', 'TOGO', 'Togo', 'TGO', 768),
('TH', 'THAILAND', 'Thailand', 'THA', 764),
('TJ', 'TAJIKISTAN', 'Tajikistan', 'TJK', 762),
('TK', 'TOKELAU', 'Tokelau', 'TKL', 772),
('TL', 'TIMOR-LESTE', 'Timor-Leste', NULL, NULL),
('TM', 'TURKMENISTAN', 'Turkmenistan', 'TKM', 795),
('TN', 'TUNISIA', 'Tunisia', 'TUN', 788),
('TO', 'TONGA', 'Tonga', 'TON', 776),
('TR', 'TURKEY', 'Turkey', 'TUR', 792),
('TT', 'TRINIDAD AND TOBAGO', 'Trinidad and Tobago', 'TTO', 780),
('TV', 'TUVALU', 'Tuvalu', 'TUV', 798),
('TW', 'TAIWAN, PROVINCE OF CHINA', 'Taiwan', 'TWN', 158),
('TZ', 'TANZANIA, UNITED REPUBLIC OF', 'Tanzania, United Republic of', 'TZA', 834),
('UA', 'UKRAINE', 'Ukraine', 'UKR', 804),
('UG', 'UGANDA', 'Uganda', 'UGA', 800),
('UM', 'UNITED STATES MINOR OUTLYING ISLANDS', 'United States Minor Outlying Islands', NULL, NULL),
('US', 'UNITED STATES', 'United States', 'USA', 840),
('UY', 'URUGUAY', 'Uruguay', 'URY', 858),
('UZ', 'UZBEKISTAN', 'Uzbekistan', 'UZB', 860),
('VA', 'HOLY SEE (VATICAN CITY STATE)', 'Holy See (Vatican City State)', 'VAT', 336),
('VC', 'SAINT VINCENT AND THE GRENADINES', 'Saint Vincent and the Grenadines', 'VCT', 670),
('VE', 'VENEZUELA', 'Venezuela', 'VEN', 862),
('VG', 'VIRGIN ISLANDS, BRITISH', 'Virgin Islands, British', 'VGB', 92),
('VI', 'VIRGIN ISLANDS, U.S.', 'Virgin Islands, U.s.', 'VIR', 850),
('VN', 'VIET NAM', 'Viet Nam', 'VNM', 704),
('VU', 'VANUATU', 'Vanuatu', 'VUT', 548),
('WF', 'WALLIS AND FUTUNA', 'Wallis and Futuna', 'WLF', 876),
('WS', 'SAMOA', 'Samoa', 'WSM', 882),
('YE', 'YEMEN', 'Yemen', 'YEM', 887),
('YT', 'MAYOTTE', 'Mayotte', NULL, NULL),
('ZA', 'SOUTH AFRICA', 'South Africa', 'ZAF', 710),
('ZM', 'ZAMBIA', 'Zambia', 'ZMB', 894),
('ZW', 'ZIMBABWE', 'Zimbabwe', 'ZWE', 716);

-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_currency_type`
--

CREATE TABLE IF NOT EXISTS `hs_hr_currency_type` (
  `code` int(11) NOT NULL DEFAULT '0',
  `currency_id` char(3) NOT NULL DEFAULT '',
  `currency_name` varchar(70) NOT NULL DEFAULT '',
  PRIMARY KEY (`currency_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_currency_type`
--

INSERT INTO `hs_hr_currency_type` (`code`, `currency_id`, `currency_name`) VALUES
(3, 'AED', 'Utd. Arab Emir. Dirham'),
(4, 'AFN', 'Afghanistan Afghani'),
(5, 'ALL', 'Albanian Lek'),
(6, 'ANG', 'NL Antillian Guilder'),
(7, 'AOR', 'Angolan New Kwanza'),
(177, 'ARP', 'Argentina Pesos'),
(8, 'ARS', 'Argentine Peso'),
(10, 'AUD', 'Australian Dollar'),
(11, 'AWG', 'Aruban Florin'),
(12, 'BBD', 'Barbados Dollar'),
(13, 'BDT', 'Bangladeshi Taka'),
(15, 'BGL', 'Bulgarian Lev'),
(16, 'BHD', 'Bahraini Dinar'),
(17, 'BIF', 'Burundi Franc'),
(18, 'BMD', 'Bermudian Dollar'),
(19, 'BND', 'Brunei Dollar'),
(20, 'BOB', 'Bolivian Boliviano'),
(21, 'BRL', 'Brazilian Real'),
(22, 'BSD', 'Bahamian Dollar'),
(23, 'BTN', 'Bhutan Ngultrum'),
(24, 'BWP', 'Botswana Pula'),
(25, 'BZD', 'Belize Dollar'),
(26, 'CAD', 'Canadian Dollar'),
(27, 'CHF', 'Swiss Franc'),
(28, 'CLP', 'Chilean Peso'),
(29, 'CNY', 'Chinese Yuan Renminbi'),
(30, 'COP', 'Colombian Peso'),
(31, 'CRC', 'Costa Rican Colon'),
(32, 'CUP', 'Cuban Peso'),
(33, 'CVE', 'Cape Verde Escudo'),
(34, 'CYP', 'Cyprus Pound'),
(171, 'CZK', 'Czech Koruna'),
(37, 'DJF', 'Djibouti Franc'),
(38, 'DKK', 'Danish Krona'),
(39, 'DOP', 'Dominican Peso'),
(40, 'DZD', 'Algerian Dinar'),
(41, 'ECS', 'Ecuador Sucre'),
(43, 'EEK', 'Estonian Krona'),
(44, 'EGP', 'Egyptian Pound'),
(46, 'ETB', 'Ethiopian Birr'),
(42, 'EUR', 'Euro'),
(48, 'FJD', 'Fiji Dollar'),
(49, 'FKP', 'Falkland Islands Pound'),
(51, 'GBP', 'Pound Sterling'),
(52, 'GHC', 'Ghanaian Cedi'),
(53, 'GIP', 'Gibraltar Pound'),
(54, 'GMD', 'Gambian Dalasi'),
(55, 'GNF', 'Guinea Franc'),
(57, 'GTQ', 'Guatemalan Quetzal'),
(58, 'GYD', 'Guyanan Dollar'),
(59, 'HKD', 'Hong Kong Dollar'),
(60, 'HNL', 'Honduran Lempira'),
(61, 'HRK', 'Croatian Kuna'),
(62, 'HTG', 'Haitian Gourde'),
(63, 'HUF', 'Hungarian Forint'),
(64, 'IDR', 'Indonesian Rupiah'),
(66, 'ILS', 'Israeli New Shekel'),
(67, 'INR', 'Indian Rupee'),
(68, 'IQD', 'Iraqi Dinar'),
(69, 'IRR', 'Iranian Rial'),
(70, 'ISK', 'Iceland Krona'),
(72, 'JMD', 'Jamaican Dollar'),
(73, 'JOD', 'Jordanian Dinar'),
(74, 'JPY', 'Japanese Yen'),
(75, 'KES', 'Kenyan Shilling'),
(76, 'KHR', 'Kampuchean Riel'),
(77, 'KMF', 'Comoros Franc'),
(78, 'KPW', 'North Korean Won'),
(79, 'KRW', 'Korean Won'),
(80, 'KWD', 'Kuwaiti Dinar'),
(81, 'KYD', 'Cayman Islands Dollar'),
(82, 'KZT', 'Kazakhstan Tenge'),
(83, 'LAK', 'Lao Kip'),
(84, 'LBP', 'Lebanese Pound'),
(85, 'LKR', 'Sri Lanka Rupee'),
(86, 'LRD', 'Liberian Dollar'),
(87, 'LSL', 'Lesotho Loti'),
(88, 'LTL', 'Lithuanian Litas'),
(90, 'LVL', 'Latvian Lats'),
(91, 'LYD', 'Libyan Dinar'),
(92, 'MAD', 'Moroccan Dirham'),
(93, 'MGF', 'Malagasy Franc'),
(94, 'MMK', 'Myanmar Kyat'),
(95, 'MNT', 'Mongolian Tugrik'),
(96, 'MOP', 'Macau Pataca'),
(97, 'MRO', 'Mauritanian Ouguiya'),
(98, 'MTL', 'Maltese Lira'),
(99, 'MUR', 'Mauritius Rupee'),
(100, 'MVR', 'Maldive Rufiyaa'),
(101, 'MWK', 'Malawi Kwacha'),
(102, 'MXN', 'Mexican New Peso'),
(172, 'MXP', 'Mexican Peso'),
(103, 'MYR', 'Malaysian Ringgit'),
(104, 'MZM', 'Mozambique Metical'),
(105, 'NAD', 'Namibia Dollar'),
(106, 'NGN', 'Nigerian Naira'),
(107, 'NIO', 'Nicaraguan Cordoba Oro'),
(109, 'NOK', 'Norwegian Krona'),
(110, 'NPR', 'Nepalese Rupee'),
(111, 'NZD', 'New Zealand Dollar'),
(112, 'OMR', 'Omani Rial'),
(113, 'PAB', 'Panamanian Balboa'),
(114, 'PEN', 'Peruvian Nuevo Sol'),
(115, 'PGK', 'Papua New Guinea Kina'),
(116, 'PHP', 'Philippine Peso'),
(117, 'PKR', 'Pakistan Rupee'),
(118, 'PLN', 'Polish Zloty'),
(120, 'PYG', 'Paraguay Guarani'),
(121, 'QAR', 'Qatari Rial'),
(122, 'ROL', 'Romanian Leu'),
(123, 'RUB', 'Russian Rouble'),
(180, 'RUR', 'Russia Rubles'),
(124, 'SAR', 'South African Rand'),
(125, 'SBD', 'Solomon Islands Dollar'),
(126, 'SCR', 'Seychelles Rupee'),
(127, 'SDD', 'Sudanese Dinar'),
(128, 'SDP', 'Sudanese Pound'),
(129, 'SEK', 'Swedish Krona'),
(131, 'SGD', 'Singapore Dollar'),
(132, 'SHP', 'St. Helena Pound'),
(130, 'SKK', 'Slovak Koruna'),
(135, 'SLL', 'Sierra Leone Leone'),
(136, 'SOS', 'Somali Shilling'),
(137, 'SRG', 'Suriname Guilder'),
(138, 'STD', 'Sao Tome/Principe Dobra'),
(139, 'SVC', 'El Salvador Colon'),
(140, 'SYP', 'Syrian Pound'),
(141, 'SZL', 'Swaziland Lilangeni'),
(142, 'THB', 'Thai Baht'),
(143, 'TND', 'Tunisian Dinar'),
(144, 'TOP', 'Tongan Pa''anga'),
(145, 'TRL', 'Turkish Lira'),
(146, 'TTD', 'Trinidad/Tobago Dollar'),
(147, 'TWD', 'Taiwan Dollar'),
(148, 'TZS', 'Tanzanian Shilling'),
(149, 'UAH', 'Ukraine Hryvnia'),
(150, 'UGX', 'Uganda Shilling'),
(151, 'USD', 'United States Dollar'),
(152, 'UYP', 'Uruguayan Peso'),
(153, 'VEB', 'Venezuelan Bolivar'),
(154, 'VND', 'Vietnamese Dong'),
(155, 'VUV', 'Vanuatu Vatu'),
(156, 'WST', 'Samoan Tala'),
(158, 'XAF', 'CFA Franc BEAC'),
(159, 'XAG', 'Silver (oz.)'),
(160, 'XAU', 'Gold (oz.)'),
(161, 'XCD', 'Eastern Caribbean Dollars'),
(179, 'XDR', 'IMF Special Drawing Right'),
(162, 'XOF', 'CFA Franc BCEAO'),
(163, 'XPD', 'Palladium (oz.)'),
(164, 'XPF', 'Franc des Comptoirs franÃ§ais du Pacifique'),
(165, 'XPT', 'Platinum (oz.)'),
(166, 'YER', 'Yemeni Riyal'),
(167, 'YUM', 'Yugoslavian Dinar'),
(175, 'YUN', 'Yugoslav Dinar'),
(168, 'ZAR', 'South African Rand'),
(176, 'ZMK', 'Zambian Kwacha'),
(169, 'ZRN', 'New Zaire'),
(170, 'ZWD', 'Zimbabwe Dollar');

-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_customer`
--

CREATE TABLE IF NOT EXISTS `hs_hr_customer` (
  `customer_id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `description` varchar(250) DEFAULT NULL,
  `deleted` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`customer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_customer`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_custom_export`
--

CREATE TABLE IF NOT EXISTS `hs_hr_custom_export` (
  `export_id` int(11) NOT NULL,
  `name` varchar(250) NOT NULL,
  `fields` text,
  `headings` text,
  PRIMARY KEY (`export_id`),
  KEY `emp_number` (`export_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_custom_export`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_custom_fields`
--

CREATE TABLE IF NOT EXISTS `hs_hr_custom_fields` (
  `field_num` int(11) NOT NULL,
  `name` varchar(250) NOT NULL,
  `type` int(11) NOT NULL,
  `extra_data` varchar(250) DEFAULT NULL,
  PRIMARY KEY (`field_num`),
  KEY `emp_number` (`field_num`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_custom_fields`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_custom_import`
--

CREATE TABLE IF NOT EXISTS `hs_hr_custom_import` (
  `import_id` int(11) NOT NULL,
  `name` varchar(250) NOT NULL,
  `fields` text,
  `has_heading` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`import_id`),
  KEY `emp_number` (`import_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_custom_import`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_db_version`
--

CREATE TABLE IF NOT EXISTS `hs_hr_db_version` (
  `id` varchar(36) NOT NULL DEFAULT '',
  `name` varchar(45) DEFAULT NULL,
  `description` varchar(100) DEFAULT NULL,
  `entered_date` datetime DEFAULT NULL,
  `modified_date` datetime DEFAULT NULL,
  `entered_by` varchar(36) DEFAULT NULL,
  `modified_by` varchar(36) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `entered_by` (`entered_by`),
  KEY `modified_by` (`modified_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_db_version`
--

INSERT INTO `hs_hr_db_version` (`id`, `name`, `description`, `entered_date`, `modified_date`, `entered_by`, `modified_by`) VALUES
('DVR001', 'mysql4.1', 'initial DB', '2005-10-10 00:00:00', '2005-12-20 00:00:00', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_developer`
--

CREATE TABLE IF NOT EXISTS `hs_hr_developer` (
  `id` varchar(36) NOT NULL DEFAULT '',
  `first_name` varchar(45) DEFAULT NULL,
  `last_name` varchar(45) DEFAULT NULL,
  `reports_to_id` varchar(45) DEFAULT NULL,
  `description` varchar(200) DEFAULT NULL,
  `department` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_developer`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_district`
--

CREATE TABLE IF NOT EXISTS `hs_hr_district` (
  `district_code` varchar(13) NOT NULL DEFAULT '',
  `district_name` varchar(50) DEFAULT NULL,
  `province_code` varchar(13) DEFAULT NULL,
  PRIMARY KEY (`district_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_district`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_education`
--

CREATE TABLE IF NOT EXISTS `hs_hr_education` (
  `edu_code` varchar(13) NOT NULL DEFAULT '',
  `edu_uni` varchar(100) DEFAULT NULL,
  `edu_deg` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`edu_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_education`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_eec`
--

CREATE TABLE IF NOT EXISTS `hs_hr_eec` (
  `eec_code` varchar(13) NOT NULL DEFAULT '',
  `eec_desc` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`eec_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_eec`
--

INSERT INTO `hs_hr_eec` (`eec_code`, `eec_desc`) VALUES
('EEC001', 'OFFICIALS AND ADMINISTRATORS'),
('EEC002', 'PROFESSIONALS'),
('EEC003', 'TECHNICIANS'),
('EEC004', 'PROTECTIVE SERVICE WORKERS'),
('EEC005', 'PARAPROFESSIONALS'),
('EEC006', 'ADMINISTRATIVE SUPPORT'),
('EEC007', 'SKILLED CRAFT WORKERS'),
('EEC008', 'SERVICE-MAINTENANCE');

-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_employee`
--

CREATE TABLE IF NOT EXISTS `hs_hr_employee` (
  `emp_number` int(7) NOT NULL DEFAULT '0',
  `employee_id` varchar(50) DEFAULT NULL,
  `emp_lastname` varchar(100) NOT NULL DEFAULT '',
  `emp_firstname` varchar(100) NOT NULL DEFAULT '',
  `emp_middle_name` varchar(100) NOT NULL DEFAULT '',
  `emp_nick_name` varchar(100) DEFAULT '',
  `emp_smoker` smallint(6) DEFAULT '0',
  `ethnic_race_code` varchar(13) DEFAULT NULL,
  `emp_birthday` date DEFAULT NULL,
  `nation_code` varchar(13) DEFAULT NULL,
  `emp_gender` smallint(6) DEFAULT NULL,
  `emp_marital_status` varchar(20) DEFAULT NULL,
  `emp_ssn_num` varchar(100) CHARACTER SET latin1 DEFAULT '',
  `emp_sin_num` varchar(100) DEFAULT '',
  `emp_other_id` varchar(100) DEFAULT '',
  `emp_dri_lice_num` varchar(100) DEFAULT '',
  `emp_dri_lice_exp_date` date DEFAULT NULL,
  `emp_military_service` varchar(100) DEFAULT '',
  `emp_status` varchar(13) DEFAULT NULL,
  `job_title_code` varchar(13) DEFAULT NULL,
  `eeo_cat_code` varchar(13) DEFAULT NULL,
  `work_station` int(6) DEFAULT NULL,
  `emp_street1` varchar(100) DEFAULT '',
  `emp_street2` varchar(100) DEFAULT '',
  `city_code` varchar(100) DEFAULT '',
  `coun_code` varchar(100) DEFAULT '',
  `provin_code` varchar(100) DEFAULT '',
  `emp_zipcode` varchar(20) DEFAULT NULL,
  `emp_hm_telephone` varchar(50) DEFAULT NULL,
  `emp_mobile` varchar(50) DEFAULT NULL,
  `emp_work_telephone` varchar(50) DEFAULT NULL,
  `emp_work_email` varchar(50) DEFAULT NULL,
  `sal_grd_code` varchar(13) DEFAULT NULL,
  `joined_date` date DEFAULT NULL,
  `emp_oth_email` varchar(50) DEFAULT NULL,
  `terminated_date` date DEFAULT NULL,
  `termination_reason` varchar(256) DEFAULT NULL,
  `custom1` varchar(250) DEFAULT NULL,
  `custom2` varchar(250) DEFAULT NULL,
  `custom3` varchar(250) DEFAULT NULL,
  `custom4` varchar(250) DEFAULT NULL,
  `custom5` varchar(250) DEFAULT NULL,
  `custom6` varchar(250) DEFAULT NULL,
  `custom7` varchar(250) DEFAULT NULL,
  `custom8` varchar(250) DEFAULT NULL,
  `custom9` varchar(250) DEFAULT NULL,
  `custom10` varchar(250) DEFAULT NULL,
  PRIMARY KEY (`emp_number`),
  UNIQUE KEY `employee_id` (`employee_id`),
  KEY `work_station` (`work_station`),
  KEY `ethnic_race_code` (`ethnic_race_code`),
  KEY `nation_code` (`nation_code`),
  KEY `job_title_code` (`job_title_code`),
  KEY `emp_status` (`emp_status`),
  KEY `eeo_cat_code` (`eeo_cat_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_employee`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_employee_leave_quota`
--

CREATE TABLE IF NOT EXISTS `hs_hr_employee_leave_quota` (
  `year` year(4) NOT NULL,
  `leave_type_id` varchar(13) NOT NULL,
  `employee_id` int(7) NOT NULL,
  `no_of_days_allotted` decimal(6,2) DEFAULT NULL,
  `leave_taken` decimal(6,2) DEFAULT '0.00',
  `leave_brought_forward` decimal(6,2) DEFAULT '0.00',
  PRIMARY KEY (`leave_type_id`,`employee_id`,`year`),
  KEY `employee_id` (`employee_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_employee_leave_quota`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_employee_timesheet_period`
--

CREATE TABLE IF NOT EXISTS `hs_hr_employee_timesheet_period` (
  `timesheet_period_id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL,
  PRIMARY KEY (`timesheet_period_id`,`employee_id`),
  KEY `employee_id` (`employee_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_employee_timesheet_period`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_employee_workshift`
--

CREATE TABLE IF NOT EXISTS `hs_hr_employee_workshift` (
  `workshift_id` int(11) NOT NULL,
  `emp_number` int(11) NOT NULL,
  PRIMARY KEY (`workshift_id`,`emp_number`),
  KEY `emp_number` (`emp_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_employee_workshift`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_empreport`
--

CREATE TABLE IF NOT EXISTS `hs_hr_empreport` (
  `rep_code` varchar(13) NOT NULL DEFAULT '',
  `rep_name` varchar(60) DEFAULT NULL,
  `rep_cridef_str` varchar(200) DEFAULT NULL,
  `rep_flddef_str` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`rep_code`),
  UNIQUE KEY `rep_name` (`rep_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_empreport`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_emprep_usergroup`
--

CREATE TABLE IF NOT EXISTS `hs_hr_emprep_usergroup` (
  `userg_id` varchar(13) NOT NULL DEFAULT '',
  `rep_code` varchar(13) NOT NULL DEFAULT '',
  PRIMARY KEY (`userg_id`,`rep_code`),
  KEY `rep_code` (`rep_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_emprep_usergroup`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_empstat`
--

CREATE TABLE IF NOT EXISTS `hs_hr_empstat` (
  `estat_code` varchar(13) NOT NULL DEFAULT '',
  `estat_name` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`estat_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_empstat`
--

INSERT INTO `hs_hr_empstat` (`estat_code`, `estat_name`) VALUES
('EST000', 'Terminated'),
('EST001', 'Full Time Contract'),
('EST002', 'Full Time Internship'),
('EST003', 'Full Time Permanent'),
('EST004', 'Part Time Contract'),
('EST005', 'Part Time Internship'),
('EST006', 'Part Time Permanent');

-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_emp_attachment`
--

CREATE TABLE IF NOT EXISTS `hs_hr_emp_attachment` (
  `emp_number` int(7) NOT NULL DEFAULT '0',
  `eattach_id` decimal(10,0) NOT NULL DEFAULT '0',
  `eattach_desc` varchar(200) DEFAULT NULL,
  `eattach_filename` varchar(100) DEFAULT NULL,
  `eattach_size` int(11) DEFAULT '0',
  `eattach_attachment` mediumblob,
  `eattach_type` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`emp_number`,`eattach_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_emp_attachment`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_emp_basicsalary`
--

CREATE TABLE IF NOT EXISTS `hs_hr_emp_basicsalary` (
  `emp_number` int(7) NOT NULL DEFAULT '0',
  `sal_grd_code` varchar(13) NOT NULL DEFAULT '',
  `currency_id` varchar(6) NOT NULL DEFAULT '',
  `ebsal_basic_salary` varchar(100) CHARACTER SET latin1 DEFAULT NULL,
  `payperiod_code` varchar(13) DEFAULT NULL,
  PRIMARY KEY (`emp_number`,`sal_grd_code`,`currency_id`),
  KEY `sal_grd_code` (`sal_grd_code`),
  KEY `currency_id` (`currency_id`),
  KEY `payperiod_code` (`payperiod_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_emp_basicsalary`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_emp_children`
--

CREATE TABLE IF NOT EXISTS `hs_hr_emp_children` (
  `emp_number` int(7) NOT NULL DEFAULT '0',
  `ec_seqno` decimal(2,0) NOT NULL DEFAULT '0',
  `ec_name` varchar(100) DEFAULT '',
  `ec_date_of_birth` date DEFAULT NULL,
  PRIMARY KEY (`emp_number`,`ec_seqno`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_emp_children`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_emp_contract_extend`
--

CREATE TABLE IF NOT EXISTS `hs_hr_emp_contract_extend` (
  `emp_number` int(7) NOT NULL DEFAULT '0',
  `econ_extend_id` decimal(10,0) NOT NULL DEFAULT '0',
  `econ_extend_start_date` datetime DEFAULT NULL,
  `econ_extend_end_date` datetime DEFAULT NULL,
  PRIMARY KEY (`emp_number`,`econ_extend_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_emp_contract_extend`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_emp_dependents`
--

CREATE TABLE IF NOT EXISTS `hs_hr_emp_dependents` (
  `emp_number` int(7) NOT NULL DEFAULT '0',
  `ed_seqno` decimal(2,0) NOT NULL DEFAULT '0',
  `ed_name` varchar(100) DEFAULT '',
  `ed_relationship` varchar(100) DEFAULT '',
  PRIMARY KEY (`emp_number`,`ed_seqno`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_emp_dependents`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_emp_directdebit`
--

CREATE TABLE IF NOT EXISTS `hs_hr_emp_directdebit` (
  `emp_number` int(7) NOT NULL DEFAULT '0',
  `dd_seqno` decimal(2,0) NOT NULL DEFAULT '0',
  `dd_routing_num` int(9) NOT NULL,
  `dd_account` varchar(100) NOT NULL DEFAULT '',
  `dd_amount` decimal(11,2) NOT NULL,
  `dd_account_type` varchar(20) NOT NULL DEFAULT '' COMMENT 'CHECKING, SAVINGS',
  `dd_transaction_type` varchar(20) NOT NULL DEFAULT '' COMMENT 'BLANK, PERC, FLAT, FLATMINUS',
  PRIMARY KEY (`emp_number`,`dd_seqno`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_emp_directdebit`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_emp_education`
--

CREATE TABLE IF NOT EXISTS `hs_hr_emp_education` (
  `emp_number` int(7) NOT NULL DEFAULT '0',
  `edu_code` varchar(13) NOT NULL DEFAULT '',
  `edu_major` varchar(100) DEFAULT NULL,
  `edu_year` decimal(4,0) DEFAULT NULL,
  `edu_gpa` varchar(25) DEFAULT NULL,
  `edu_start_date` datetime DEFAULT NULL,
  `edu_end_date` datetime DEFAULT NULL,
  PRIMARY KEY (`edu_code`,`emp_number`),
  KEY `emp_number` (`emp_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_emp_education`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_emp_emergency_contacts`
--

CREATE TABLE IF NOT EXISTS `hs_hr_emp_emergency_contacts` (
  `emp_number` int(7) NOT NULL DEFAULT '0',
  `eec_seqno` decimal(2,0) NOT NULL DEFAULT '0',
  `eec_name` varchar(100) DEFAULT '',
  `eec_relationship` varchar(100) DEFAULT '',
  `eec_home_no` varchar(100) DEFAULT '',
  `eec_mobile_no` varchar(100) DEFAULT '',
  `eec_office_no` varchar(100) DEFAULT '',
  PRIMARY KEY (`emp_number`,`eec_seqno`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_emp_emergency_contacts`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_emp_history_of_ealier_pos`
--

CREATE TABLE IF NOT EXISTS `hs_hr_emp_history_of_ealier_pos` (
  `emp_number` int(7) NOT NULL DEFAULT '0',
  `emp_seqno` decimal(2,0) NOT NULL DEFAULT '0',
  `ehoep_job_title` varchar(100) DEFAULT '',
  `ehoep_years` varchar(100) DEFAULT '',
  PRIMARY KEY (`emp_number`,`emp_seqno`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_emp_history_of_ealier_pos`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_emp_jobtitle_history`
--

CREATE TABLE IF NOT EXISTS `hs_hr_emp_jobtitle_history` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `emp_number` int(7) NOT NULL,
  `code` varchar(15) NOT NULL,
  `name` varchar(250) DEFAULT NULL,
  `start_date` datetime DEFAULT NULL,
  `end_date` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `emp_number` (`emp_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 AUTO_INCREMENT=1 ;

--
-- Dumping data for table `hs_hr_emp_jobtitle_history`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_emp_language`
--

CREATE TABLE IF NOT EXISTS `hs_hr_emp_language` (
  `emp_number` int(7) NOT NULL DEFAULT '0',
  `lang_code` varchar(13) NOT NULL DEFAULT '',
  `elang_type` smallint(6) NOT NULL DEFAULT '0',
  `competency` smallint(6) DEFAULT '0',
  PRIMARY KEY (`emp_number`,`lang_code`,`elang_type`),
  KEY `lang_code` (`lang_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_emp_language`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_emp_licenses`
--

CREATE TABLE IF NOT EXISTS `hs_hr_emp_licenses` (
  `emp_number` int(7) NOT NULL DEFAULT '0',
  `licenses_code` varchar(100) NOT NULL DEFAULT '',
  `licenses_date` date DEFAULT NULL,
  `licenses_renewal_date` date DEFAULT NULL,
  PRIMARY KEY (`emp_number`,`licenses_code`),
  KEY `licenses_code` (`licenses_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_emp_licenses`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_emp_locations`
--

CREATE TABLE IF NOT EXISTS `hs_hr_emp_locations` (
  `emp_number` int(7) NOT NULL,
  `loc_code` varchar(13) NOT NULL,
  PRIMARY KEY (`emp_number`,`loc_code`),
  KEY `loc_code` (`loc_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_emp_locations`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_emp_location_history`
--

CREATE TABLE IF NOT EXISTS `hs_hr_emp_location_history` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `emp_number` int(7) NOT NULL,
  `code` varchar(15) NOT NULL,
  `name` varchar(250) DEFAULT NULL,
  `start_date` datetime DEFAULT NULL,
  `end_date` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `emp_number` (`emp_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 AUTO_INCREMENT=1 ;

--
-- Dumping data for table `hs_hr_emp_location_history`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_emp_member_detail`
--

CREATE TABLE IF NOT EXISTS `hs_hr_emp_member_detail` (
  `emp_number` int(7) NOT NULL DEFAULT '0',
  `membship_code` varchar(13) NOT NULL DEFAULT '',
  `membtype_code` varchar(13) NOT NULL DEFAULT '',
  `ememb_subscript_ownership` varchar(20) DEFAULT NULL,
  `ememb_subscript_amount` decimal(15,2) DEFAULT NULL,
  `ememb_commence_date` datetime DEFAULT NULL,
  `ememb_renewal_date` datetime DEFAULT NULL,
  PRIMARY KEY (`emp_number`,`membship_code`,`membtype_code`),
  KEY `membtype_code` (`membtype_code`),
  KEY `membship_code` (`membship_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_emp_member_detail`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_emp_passport`
--

CREATE TABLE IF NOT EXISTS `hs_hr_emp_passport` (
  `emp_number` int(7) NOT NULL DEFAULT '0',
  `ep_seqno` decimal(2,0) NOT NULL DEFAULT '0',
  `ep_passport_num` varchar(100) NOT NULL DEFAULT '',
  `ep_passportissueddate` datetime DEFAULT NULL,
  `ep_passportexpiredate` datetime DEFAULT NULL,
  `ep_comments` varchar(255) DEFAULT NULL,
  `ep_passport_type_flg` smallint(6) DEFAULT NULL,
  `ep_i9_status` varchar(100) DEFAULT '',
  `ep_i9_review_date` date DEFAULT NULL,
  `cou_code` varchar(6) DEFAULT NULL,
  PRIMARY KEY (`emp_number`,`ep_seqno`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_emp_passport`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_emp_picture`
--

CREATE TABLE IF NOT EXISTS `hs_hr_emp_picture` (
  `emp_number` int(7) NOT NULL DEFAULT '0',
  `epic_picture` mediumblob,
  `epic_filename` varchar(100) DEFAULT NULL,
  `epic_type` varchar(50) DEFAULT NULL,
  `epic_file_size` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`emp_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_emp_picture`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_emp_reportto`
--

CREATE TABLE IF NOT EXISTS `hs_hr_emp_reportto` (
  `erep_sup_emp_number` int(7) NOT NULL DEFAULT '0',
  `erep_sub_emp_number` int(7) NOT NULL DEFAULT '0',
  `erep_reporting_mode` smallint(6) NOT NULL DEFAULT '0',
  PRIMARY KEY (`erep_sup_emp_number`,`erep_sub_emp_number`,`erep_reporting_mode`),
  KEY `erep_sub_emp_number` (`erep_sub_emp_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_emp_reportto`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_emp_skill`
--

CREATE TABLE IF NOT EXISTS `hs_hr_emp_skill` (
  `emp_number` int(7) NOT NULL DEFAULT '0',
  `skill_code` varchar(13) NOT NULL DEFAULT '',
  `years_of_exp` decimal(2,0) NOT NULL DEFAULT '0',
  `comments` varchar(100) NOT NULL DEFAULT '',
  KEY `emp_number` (`emp_number`),
  KEY `skill_code` (`skill_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_emp_skill`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_emp_subdivision_history`
--

CREATE TABLE IF NOT EXISTS `hs_hr_emp_subdivision_history` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `emp_number` int(7) NOT NULL,
  `code` varchar(15) NOT NULL,
  `name` varchar(250) DEFAULT NULL,
  `start_date` datetime DEFAULT NULL,
  `end_date` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `emp_number` (`emp_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 AUTO_INCREMENT=1 ;

--
-- Dumping data for table `hs_hr_emp_subdivision_history`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_emp_us_tax`
--

CREATE TABLE IF NOT EXISTS `hs_hr_emp_us_tax` (
  `emp_number` int(7) NOT NULL DEFAULT '0',
  `tax_federal_status` varchar(13) DEFAULT NULL,
  `tax_federal_exceptions` int(2) DEFAULT '0',
  `tax_state` varchar(13) DEFAULT NULL,
  `tax_state_status` varchar(13) DEFAULT NULL,
  `tax_state_exceptions` int(2) DEFAULT '0',
  `tax_unemp_state` varchar(13) DEFAULT NULL,
  `tax_work_state` varchar(13) DEFAULT NULL,
  PRIMARY KEY (`emp_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_emp_us_tax`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_emp_work_experience`
--

CREATE TABLE IF NOT EXISTS `hs_hr_emp_work_experience` (
  `emp_number` int(7) NOT NULL DEFAULT '0',
  `eexp_seqno` decimal(10,0) NOT NULL DEFAULT '0',
  `eexp_employer` varchar(100) DEFAULT NULL,
  `eexp_jobtit` varchar(120) DEFAULT NULL,
  `eexp_from_date` datetime DEFAULT NULL,
  `eexp_to_date` datetime DEFAULT NULL,
  `eexp_comments` varchar(200) DEFAULT NULL,
  `eexp_internal` int(1) DEFAULT NULL,
  PRIMARY KEY (`emp_number`,`eexp_seqno`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_emp_work_experience`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_ethnic_race`
--

CREATE TABLE IF NOT EXISTS `hs_hr_ethnic_race` (
  `ethnic_race_code` varchar(13) NOT NULL DEFAULT '',
  `ethnic_race_desc` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`ethnic_race_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_ethnic_race`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_file_version`
--

CREATE TABLE IF NOT EXISTS `hs_hr_file_version` (
  `id` varchar(36) NOT NULL DEFAULT '',
  `altered_module` varchar(36) DEFAULT NULL,
  `description` varchar(200) DEFAULT NULL,
  `entered_date` datetime DEFAULT NULL,
  `modified_date` datetime DEFAULT NULL,
  `entered_by` varchar(36) DEFAULT NULL,
  `modified_by` varchar(36) DEFAULT NULL,
  `name` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `altered_module` (`altered_module`),
  KEY `entered_by` (`entered_by`),
  KEY `modified_by` (`modified_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_file_version`
--

INSERT INTO `hs_hr_file_version` (`id`, `altered_module`, `description`, `entered_date`, `modified_date`, `entered_by`, `modified_by`, `name`) VALUES
('FVR001', NULL, 'Release 1', '2006-03-15 00:00:00', '2006-03-15 00:00:00', NULL, NULL, 'file_ver_01');

-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_geninfo`
--

CREATE TABLE IF NOT EXISTS `hs_hr_geninfo` (
  `code` varchar(13) NOT NULL DEFAULT '',
  `geninfo_keys` varchar(200) DEFAULT NULL,
  `geninfo_values` varchar(800) DEFAULT NULL,
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_geninfo`
--

INSERT INTO `hs_hr_geninfo` (`code`, `geninfo_keys`, `geninfo_values`) VALUES
('001', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_holidays`
--

CREATE TABLE IF NOT EXISTS `hs_hr_holidays` (
  `holiday_id` int(11) NOT NULL,
  `description` text,
  `date` date DEFAULT NULL,
  `recurring` tinyint(1) DEFAULT '0',
  `length` int(2) DEFAULT NULL,
  UNIQUE KEY `holiday_id` (`holiday_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_holidays`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_hsp`
--

CREATE TABLE IF NOT EXISTS `hs_hr_hsp` (
  `id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `benefit_year` date DEFAULT NULL,
  `hsp_value` decimal(10,2) NOT NULL,
  `total_acrued` decimal(10,2) NOT NULL,
  `accrued_last_updated` date DEFAULT NULL,
  `amount_per_day` decimal(10,2) NOT NULL,
  `edited_status` tinyint(4) DEFAULT '0',
  `termination_date` date DEFAULT NULL,
  `halted` tinyint(4) DEFAULT '0',
  `halted_date` date DEFAULT NULL,
  `terminated` tinyint(4) DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `employee_id` (`employee_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_hsp`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_hsp_payment_request`
--

CREATE TABLE IF NOT EXISTS `hs_hr_hsp_payment_request` (
  `id` int(11) NOT NULL,
  `hsp_id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `date_incurred` date NOT NULL,
  `provider_name` varchar(100) DEFAULT NULL,
  `person_incurring_expense` varchar(100) DEFAULT NULL,
  `expense_description` varchar(250) DEFAULT NULL,
  `expense_amount` decimal(10,2) NOT NULL,
  `payment_made_to` varchar(100) DEFAULT NULL,
  `third_party_account_number` varchar(50) DEFAULT NULL,
  `mail_address` varchar(250) DEFAULT NULL,
  `comments` varchar(250) DEFAULT NULL,
  `date_paid` date DEFAULT NULL,
  `check_number` varchar(50) DEFAULT NULL,
  `status` tinyint(4) DEFAULT '0',
  `hr_notes` varchar(250) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `employee_id` (`employee_id`),
  KEY `hsp_id` (`hsp_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_hsp_payment_request`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_hsp_summary`
--

CREATE TABLE IF NOT EXISTS `hs_hr_hsp_summary` (
  `summary_id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `hsp_plan_id` tinyint(2) NOT NULL,
  `hsp_plan_year` int(6) NOT NULL,
  `hsp_plan_status` tinyint(2) NOT NULL DEFAULT '0',
  `annual_limit` decimal(10,2) NOT NULL DEFAULT '0.00',
  `employer_amount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `employee_amount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `total_accrued` decimal(10,2) NOT NULL DEFAULT '0.00',
  `total_used` decimal(10,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`summary_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_hsp_summary`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_jobtit_empstat`
--

CREATE TABLE IF NOT EXISTS `hs_hr_jobtit_empstat` (
  `jobtit_code` varchar(13) NOT NULL DEFAULT '',
  `estat_code` varchar(13) NOT NULL DEFAULT '',
  PRIMARY KEY (`jobtit_code`,`estat_code`),
  KEY `estat_code` (`estat_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_jobtit_empstat`
--

INSERT INTO `hs_hr_jobtit_empstat` (`jobtit_code`, `estat_code`) VALUES
('JOB001', 'EST000'),
('JOB002', 'EST000'),
('JOB002', 'EST001'),
('JOB002', 'EST003'),
('JOB002', 'EST004');

-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_job_application`
--

CREATE TABLE IF NOT EXISTS `hs_hr_job_application` (
  `application_id` int(11) NOT NULL,
  `vacancy_id` int(11) NOT NULL,
  `lastname` varchar(100) NOT NULL DEFAULT '',
  `firstname` varchar(100) NOT NULL DEFAULT '',
  `middlename` varchar(100) NOT NULL DEFAULT '',
  `street1` varchar(100) DEFAULT '',
  `street2` varchar(100) DEFAULT '',
  `city` varchar(100) DEFAULT '',
  `country_code` varchar(100) DEFAULT '',
  `province` varchar(100) DEFAULT '',
  `zip` varchar(20) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `mobile` varchar(50) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `qualifications` text,
  `status` smallint(2) DEFAULT '0',
  `applied_datetime` datetime DEFAULT NULL,
  `emp_number` int(7) DEFAULT NULL,
  `resume_name` varchar(100) DEFAULT NULL,
  `resume_data` mediumblob,
  PRIMARY KEY (`application_id`),
  KEY `vacancy_id` (`vacancy_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_job_application`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_job_application_events`
--

CREATE TABLE IF NOT EXISTS `hs_hr_job_application_events` (
  `id` int(11) NOT NULL,
  `application_id` int(11) NOT NULL,
  `created_time` datetime DEFAULT NULL,
  `created_by` varchar(36) DEFAULT NULL,
  `owner` int(7) DEFAULT NULL,
  `event_time` datetime DEFAULT NULL,
  `event_type` smallint(2) DEFAULT NULL,
  `status` smallint(2) DEFAULT '0',
  `notes` text,
  PRIMARY KEY (`id`),
  KEY `application_id` (`application_id`),
  KEY `created_by` (`created_by`),
  KEY `owner` (`owner`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_job_application_events`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_job_spec`
--

CREATE TABLE IF NOT EXISTS `hs_hr_job_spec` (
  `jobspec_id` int(11) NOT NULL DEFAULT '0',
  `jobspec_name` varchar(50) DEFAULT NULL,
  `jobspec_desc` text,
  `jobspec_duties` text,
  PRIMARY KEY (`jobspec_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_job_spec`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_job_title`
--

CREATE TABLE IF NOT EXISTS `hs_hr_job_title` (
  `jobtit_code` varchar(13) NOT NULL DEFAULT '',
  `jobtit_name` varchar(50) DEFAULT NULL,
  `jobtit_desc` varchar(200) DEFAULT NULL,
  `jobtit_comm` varchar(400) DEFAULT NULL,
  `sal_grd_code` varchar(13) DEFAULT NULL,
  `jobspec_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`jobtit_code`),
  KEY `sal_grd_code` (`sal_grd_code`),
  KEY `jobspec_id` (`jobspec_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_job_title`
--

INSERT INTO `hs_hr_job_title` (`jobtit_code`, `jobtit_name`, `jobtit_desc`, `jobtit_comm`, `sal_grd_code`, `jobspec_id`) VALUES
('JOB001', 'Product Manager', 'Manager', '', NULL, NULL),
('JOB002', 'Product Manager', 'Manager', '', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_job_vacancy`
--

CREATE TABLE IF NOT EXISTS `hs_hr_job_vacancy` (
  `vacancy_id` int(11) NOT NULL,
  `jobtit_code` varchar(13) DEFAULT NULL,
  `manager_id` int(7) DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '0',
  `description` text,
  PRIMARY KEY (`vacancy_id`),
  KEY `jobtit_code` (`jobtit_code`),
  KEY `manager_id` (`manager_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_job_vacancy`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_language`
--

CREATE TABLE IF NOT EXISTS `hs_hr_language` (
  `lang_code` varchar(13) NOT NULL DEFAULT '',
  `lang_name` varchar(120) DEFAULT NULL,
  PRIMARY KEY (`lang_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_language`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_leave`
--

CREATE TABLE IF NOT EXISTS `hs_hr_leave` (
  `leave_id` int(11) NOT NULL,
  `leave_date` date DEFAULT NULL,
  `leave_length_hours` decimal(6,2) unsigned DEFAULT NULL,
  `leave_length_days` decimal(4,2) unsigned DEFAULT NULL,
  `leave_status` smallint(6) DEFAULT NULL,
  `leave_comments` varchar(256) DEFAULT NULL,
  `leave_request_id` int(11) NOT NULL,
  `leave_type_id` varchar(13) NOT NULL,
  `employee_id` int(7) NOT NULL,
  `start_time` time DEFAULT NULL,
  `end_time` time DEFAULT NULL,
  PRIMARY KEY (`leave_id`,`leave_request_id`,`leave_type_id`,`employee_id`),
  KEY `leave_request_id` (`leave_request_id`,`leave_type_id`,`employee_id`),
  KEY `leave_type_id` (`leave_type_id`),
  KEY `employee_id` (`employee_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_leave`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_leavetype`
--

CREATE TABLE IF NOT EXISTS `hs_hr_leavetype` (
  `leave_type_id` varchar(13) NOT NULL,
  `leave_type_name` varchar(20) DEFAULT NULL,
  `available_flag` smallint(6) DEFAULT NULL,
  PRIMARY KEY (`leave_type_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_leavetype`
--

INSERT INTO `hs_hr_leavetype` (`leave_type_id`, `leave_type_name`, `available_flag`) VALUES
('LTY001', 'Casual', 1),
('LTY002', 'Medical', 1);

-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_leave_requests`
--

CREATE TABLE IF NOT EXISTS `hs_hr_leave_requests` (
  `leave_request_id` int(11) NOT NULL,
  `leave_type_id` varchar(13) NOT NULL,
  `leave_type_name` char(20) DEFAULT NULL,
  `date_applied` date NOT NULL,
  `employee_id` int(7) NOT NULL,
  PRIMARY KEY (`leave_request_id`,`leave_type_id`,`employee_id`),
  KEY `employee_id` (`employee_id`),
  KEY `leave_type_id` (`leave_type_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_leave_requests`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_licenses`
--

CREATE TABLE IF NOT EXISTS `hs_hr_licenses` (
  `licenses_code` varchar(13) NOT NULL DEFAULT '',
  `licenses_desc` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`licenses_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_licenses`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_location`
--

CREATE TABLE IF NOT EXISTS `hs_hr_location` (
  `loc_code` varchar(13) NOT NULL DEFAULT '',
  `loc_name` varchar(100) DEFAULT NULL,
  `loc_country` varchar(3) DEFAULT NULL,
  `loc_state` varchar(50) DEFAULT NULL,
  `loc_city` varchar(50) DEFAULT NULL,
  `loc_add` varchar(100) DEFAULT NULL,
  `loc_zip` varchar(10) DEFAULT NULL,
  `loc_phone` varchar(30) DEFAULT NULL,
  `loc_fax` varchar(30) DEFAULT NULL,
  `loc_comments` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`loc_code`),
  KEY `loc_country` (`loc_country`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_location`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_mailnotifications`
--

CREATE TABLE IF NOT EXISTS `hs_hr_mailnotifications` (
  `user_id` varchar(36) NOT NULL,
  `notification_type_id` int(11) NOT NULL,
  `status` int(2) NOT NULL,
  KEY `user_id` (`user_id`),
  KEY `notification_type_id` (`notification_type_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_mailnotifications`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_membership`
--

CREATE TABLE IF NOT EXISTS `hs_hr_membership` (
  `membship_code` varchar(13) NOT NULL DEFAULT '',
  `membtype_code` varchar(13) DEFAULT NULL,
  `membship_name` varchar(120) DEFAULT NULL,
  PRIMARY KEY (`membship_code`),
  KEY `membtype_code` (`membtype_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_membership`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_membership_type`
--

CREATE TABLE IF NOT EXISTS `hs_hr_membership_type` (
  `membtype_code` varchar(13) NOT NULL DEFAULT '',
  `membtype_name` varchar(120) DEFAULT NULL,
  PRIMARY KEY (`membtype_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_membership_type`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_module`
--

CREATE TABLE IF NOT EXISTS `hs_hr_module` (
  `mod_id` varchar(36) NOT NULL DEFAULT '',
  `name` varchar(45) DEFAULT NULL,
  `owner` varchar(45) DEFAULT NULL,
  `owner_email` varchar(100) DEFAULT NULL,
  `version` varchar(36) DEFAULT NULL,
  `description` text,
  PRIMARY KEY (`mod_id`),
  KEY `version` (`version`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_module`
--

INSERT INTO `hs_hr_module` (`mod_id`, `name`, `owner`, `owner_email`, `version`, `description`) VALUES
('MOD001', 'Admin', 'OrangeHRM', 'info@orangehrm.com', 'VER001', 'HR Admin'),
('MOD002', 'PIM', 'OrangeHRM', 'info@orangehrm.com', 'VER001', 'HR Functions'),
('MOD004', 'Report', 'OrangeHRM', 'info@orangehrm.com', 'VER001', 'Reporting'),
('MOD005', 'Leave', 'OrangeHRM', 'info@orangehrm.com', 'VER001', 'Leave Tracking'),
('MOD006', 'Time', 'OrangeHRM', 'info@orangehrm.com', 'VER001', 'Time Tracking'),
('MOD007', 'Benefits', 'OrangeHRM', 'info@orangehrm.com', 'VER001', 'Benefits Tracking'),
('MOD008', 'Recruitment', 'OrangeHRM', 'info@orangehrm.com', 'VER001', 'Recruitment');

-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_nationality`
--

CREATE TABLE IF NOT EXISTS `hs_hr_nationality` (
  `nat_code` varchar(13) NOT NULL DEFAULT '',
  `nat_name` varchar(120) DEFAULT NULL,
  PRIMARY KEY (`nat_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_nationality`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_payperiod`
--

CREATE TABLE IF NOT EXISTS `hs_hr_payperiod` (
  `payperiod_code` varchar(13) NOT NULL DEFAULT '',
  `payperiod_name` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`payperiod_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_payperiod`
--

INSERT INTO `hs_hr_payperiod` (`payperiod_code`, `payperiod_name`) VALUES
('1', 'Weekly'),
('2', 'Bi Weekly'),
('3', 'Semi Monthly'),
('4', 'Monthly'),
('5', 'Monthly on first pay of month.');

-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_pay_period`
--

CREATE TABLE IF NOT EXISTS `hs_hr_pay_period` (
  `id` int(11) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `close_date` date NOT NULL,
  `check_date` date NOT NULL,
  `timesheet_aproval_due_date` date NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_pay_period`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_project`
--

CREATE TABLE IF NOT EXISTS `hs_hr_project` (
  `project_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `description` varchar(250) DEFAULT NULL,
  `deleted` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`project_id`,`customer_id`),
  KEY `customer_id` (`customer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_project`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_project_activity`
--

CREATE TABLE IF NOT EXISTS `hs_hr_project_activity` (
  `activity_id` int(11) NOT NULL,
  `project_id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `deleted` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`activity_id`),
  KEY `project_id` (`project_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_project_activity`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_project_admin`
--

CREATE TABLE IF NOT EXISTS `hs_hr_project_admin` (
  `project_id` int(11) NOT NULL,
  `emp_number` int(11) NOT NULL,
  PRIMARY KEY (`project_id`,`emp_number`),
  KEY `emp_number` (`emp_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_project_admin`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_province`
--

CREATE TABLE IF NOT EXISTS `hs_hr_province` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `province_name` varchar(40) NOT NULL DEFAULT '',
  `province_code` char(2) NOT NULL DEFAULT '',
  `cou_code` char(2) NOT NULL DEFAULT 'us',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 AUTO_INCREMENT=66 ;

--
-- Dumping data for table `hs_hr_province`
--

INSERT INTO `hs_hr_province` (`id`, `province_name`, `province_code`, `cou_code`) VALUES
(1, 'Alaska', 'AK', 'US'),
(2, 'Alabama', 'AL', 'US'),
(3, 'American Samoa', 'AS', 'US'),
(4, 'Arizona', 'AZ', 'US'),
(5, 'Arkansas', 'AR', 'US'),
(6, 'California', 'CA', 'US'),
(7, 'Colorado', 'CO', 'US'),
(8, 'Connecticut', 'CT', 'US'),
(9, 'Delaware', 'DE', 'US'),
(10, 'District of Columbia', 'DC', 'US'),
(11, 'Federated States of Micronesia', 'FM', 'US'),
(12, 'Florida', 'FL', 'US'),
(13, 'Georgia', 'GA', 'US'),
(14, 'Guam', 'GU', 'US'),
(15, 'Hawaii', 'HI', 'US'),
(16, 'Idaho', 'ID', 'US'),
(17, 'Illinois', 'IL', 'US'),
(18, 'Indiana', 'IN', 'US'),
(19, 'Iowa', 'IA', 'US'),
(20, 'Kansas', 'KS', 'US'),
(21, 'Kentucky', 'KY', 'US'),
(22, 'Louisiana', 'LA', 'US'),
(23, 'Maine', 'ME', 'US'),
(24, 'Marshall Islands', 'MH', 'US'),
(25, 'Maryland', 'MD', 'US'),
(26, 'Massachusetts', 'MA', 'US'),
(27, 'Michigan', 'MI', 'US'),
(28, 'Minnesota', 'MN', 'US'),
(29, 'Mississippi', 'MS', 'US'),
(30, 'Missouri', 'MO', 'US'),
(31, 'Montana', 'MT', 'US'),
(32, 'Nebraska', 'NE', 'US'),
(33, 'Nevada', 'NV', 'US'),
(34, 'New Hampshire', 'NH', 'US'),
(35, 'New Jersey', 'NJ', 'US'),
(36, 'New Mexico', 'NM', 'US'),
(37, 'New York', 'NY', 'US'),
(38, 'North Carolina', 'NC', 'US'),
(39, 'North Dakota', 'ND', 'US'),
(40, 'Northern Mariana Islands', 'MP', 'US'),
(41, 'Ohio', 'OH', 'US'),
(42, 'Oklahoma', 'OK', 'US'),
(43, 'Oregon', 'OR', 'US'),
(44, 'Palau', 'PW', 'US'),
(45, 'Pennsylvania', 'PA', 'US'),
(46, 'Puerto Rico', 'PR', 'US'),
(47, 'Rhode Island', 'RI', 'US'),
(48, 'South Carolina', 'SC', 'US'),
(49, 'South Dakota', 'SD', 'US'),
(50, 'Tennessee', 'TN', 'US'),
(51, 'Texas', 'TX', 'US'),
(52, 'Utah', 'UT', 'US'),
(53, 'Vermont', 'VT', 'US'),
(54, 'Virgin Islands', 'VI', 'US'),
(55, 'Virginia', 'VA', 'US'),
(56, 'Washington', 'WA', 'US'),
(57, 'West Virginia', 'WV', 'US'),
(58, 'Wisconsin', 'WI', 'US'),
(59, 'Wyoming', 'WY', 'US'),
(60, 'Armed Forces Africa', 'AE', 'US'),
(61, 'Armed Forces Americas (except Canada)', 'AA', 'US'),
(62, 'Armed Forces Canada', 'AE', 'US'),
(63, 'Armed Forces Europe', 'AE', 'US'),
(64, 'Armed Forces Middle East', 'AE', 'US'),
(65, 'Armed Forces Pacific', 'AP', 'US');

-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_rights`
--

CREATE TABLE IF NOT EXISTS `hs_hr_rights` (
  `userg_id` varchar(36) NOT NULL DEFAULT '',
  `mod_id` varchar(36) NOT NULL DEFAULT '',
  `addition` smallint(5) unsigned DEFAULT '0',
  `editing` smallint(5) unsigned DEFAULT '0',
  `deletion` smallint(5) unsigned DEFAULT '0',
  `viewing` smallint(5) unsigned DEFAULT '0',
  PRIMARY KEY (`mod_id`,`userg_id`),
  KEY `userg_id` (`userg_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_rights`
--

INSERT INTO `hs_hr_rights` (`userg_id`, `mod_id`, `addition`, `editing`, `deletion`, `viewing`) VALUES
('USG001', 'MOD001', 1, 1, 1, 1),
('USG001', 'MOD002', 1, 1, 1, 1),
('USG001', 'MOD004', 1, 1, 1, 1),
('USG001', 'MOD005', 1, 1, 1, 1),
('USG001', 'MOD006', 1, 1, 1, 1),
('USG001', 'MOD007', 1, 1, 1, 1),
('USG001', 'MOD008', 1, 1, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_skill`
--

CREATE TABLE IF NOT EXISTS `hs_hr_skill` (
  `skill_code` varchar(13) NOT NULL DEFAULT '',
  `skill_name` varchar(120) DEFAULT NULL,
  `skill_description` text,
  PRIMARY KEY (`skill_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_skill`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_timesheet`
--

CREATE TABLE IF NOT EXISTS `hs_hr_timesheet` (
  `timesheet_id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `timesheet_period_id` int(11) NOT NULL,
  `start_date` datetime DEFAULT NULL,
  `end_date` datetime DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `comment` varchar(250) DEFAULT NULL,
  PRIMARY KEY (`timesheet_id`,`employee_id`,`timesheet_period_id`),
  KEY `employee_id` (`employee_id`),
  KEY `timesheet_period_id` (`timesheet_period_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_timesheet`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_timesheet_submission_period`
--

CREATE TABLE IF NOT EXISTS `hs_hr_timesheet_submission_period` (
  `timesheet_period_id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `frequency` int(11) NOT NULL,
  `period` int(11) DEFAULT '1',
  `start_day` int(11) DEFAULT NULL,
  `end_day` int(11) DEFAULT NULL,
  `description` varchar(250) DEFAULT NULL,
  PRIMARY KEY (`timesheet_period_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_timesheet_submission_period`
--

INSERT INTO `hs_hr_timesheet_submission_period` (`timesheet_period_id`, `name`, `frequency`, `period`, `start_day`, `end_day`, `description`) VALUES
(1, 'week', 7, 1, 0, 6, 'Weekly');

-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_time_event`
--

CREATE TABLE IF NOT EXISTS `hs_hr_time_event` (
  `time_event_id` int(11) NOT NULL,
  `project_id` int(11) NOT NULL,
  `activity_id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `timesheet_id` int(11) NOT NULL,
  `start_time` datetime DEFAULT NULL,
  `end_time` datetime DEFAULT NULL,
  `reported_date` datetime DEFAULT NULL,
  `duration` int(11) DEFAULT NULL,
  `description` varchar(250) DEFAULT NULL,
  PRIMARY KEY (`time_event_id`,`project_id`,`employee_id`,`timesheet_id`),
  KEY `project_id` (`project_id`),
  KEY `activity_id` (`activity_id`),
  KEY `employee_id` (`employee_id`),
  KEY `timesheet_id` (`timesheet_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_time_event`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_unique_id`
--

CREATE TABLE IF NOT EXISTS `hs_hr_unique_id` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `last_id` int(10) unsigned NOT NULL,
  `table_name` varchar(50) NOT NULL,
  `field_name` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `table_field` (`table_name`,`field_name`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 AUTO_INCREMENT=41 ;

--
-- Dumping data for table `hs_hr_unique_id`
--

INSERT INTO `hs_hr_unique_id` (`id`, `last_id`, `table_name`, `field_name`) VALUES
(1, 0, 'hs_hr_nationality', 'nat_code'),
(2, 0, 'hs_hr_language', 'lang_code'),
(3, 0, 'hs_hr_customer', 'customer_id'),
(4, 2, 'hs_hr_job_title', 'jobtit_code'),
(5, 6, 'hs_hr_empstat', 'estat_code'),
(6, 8, 'hs_hr_eec', 'eec_code'),
(7, 0, 'hs_hr_licenses', 'licenses_code'),
(8, 364, 'hs_hr_employee', 'emp_number'),
(9, 0, 'hs_hr_location', 'loc_code'),
(10, 0, 'hs_hr_membership', 'membship_code'),
(11, 0, 'hs_hr_membership_type', 'membtype_code'),
(12, 6, 'hs_hr_module', 'mod_id'),
(13, 0, 'hs_hr_education', 'edu_code'),
(14, 0, 'hs_hr_ethnic_race', 'ethnic_race_code'),
(15, 0, 'hs_hr_skill', 'skill_code'),
(16, 1, 'hs_hr_user_group', 'userg_id'),
(17, 1, 'hs_hr_users', 'id'),
(18, 0, 'hs_pr_salary_grade', 'sal_grd_code'),
(19, 0, 'hs_hr_empreport', 'rep_code'),
(20, 0, 'hs_hr_leave', 'leave_id'),
(21, 2, 'hs_hr_leavetype', 'leave_type_id'),
(22, 0, 'hs_hr_holidays', 'holiday_id'),
(23, 0, 'hs_hr_project', 'project_id'),
(24, 0, 'hs_hr_timesheet', 'timesheet_id'),
(25, 0, 'hs_hr_timesheet_submission_period', 'timesheet_period_id'),
(26, 0, 'hs_hr_time_event', 'time_event_id'),
(27, 1, 'hs_hr_compstructtree', 'id'),
(28, 0, 'hs_hr_leave_requests', 'leave_request_id'),
(29, 0, 'hs_hr_project_activity', 'activity_id'),
(30, 0, 'hs_hr_workshift', 'workshift_id'),
(31, 0, 'hs_hr_custom_export', 'export_id'),
(32, 0, 'hs_hr_custom_import', 'import_id'),
(33, 0, 'hs_hr_pay_period', 'id'),
(34, 0, 'hs_hr_hsp_summary', 'summary_id'),
(35, 0, 'hs_hr_hsp_payment_request', 'id'),
(36, 0, 'hs_hr_job_spec', 'jobspec_id'),
(37, 0, 'hs_hr_job_vacancy', 'vacancy_id'),
(38, 0, 'hs_hr_job_application', 'application_id'),
(39, 0, 'hs_hr_job_application_events', 'id'),
(40, 0, 'hs_hr_attendance', 'attendance_id');

-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_users`
--

CREATE TABLE IF NOT EXISTS `hs_hr_users` (
  `id` varchar(36) NOT NULL DEFAULT '',
  `user_name` varchar(40) DEFAULT '',
  `user_password` varchar(40) DEFAULT NULL,
  `first_name` varchar(45) DEFAULT NULL,
  `last_name` varchar(45) DEFAULT NULL,
  `emp_number` int(7) DEFAULT NULL,
  `user_hash` varchar(32) DEFAULT NULL,
  `is_admin` char(3) DEFAULT NULL,
  `receive_notification` char(1) DEFAULT NULL,
  `description` text,
  `date_entered` datetime DEFAULT NULL,
  `date_modified` datetime DEFAULT NULL,
  `modified_user_id` varchar(36) DEFAULT NULL,
  `created_by` varchar(36) DEFAULT NULL,
  `title` varchar(50) DEFAULT NULL,
  `department` varchar(50) DEFAULT NULL,
  `phone_home` varchar(45) DEFAULT NULL,
  `phone_mobile` varchar(45) DEFAULT NULL,
  `phone_work` varchar(45) DEFAULT NULL,
  `phone_other` varchar(45) DEFAULT NULL,
  `phone_fax` varchar(45) DEFAULT NULL,
  `email1` varchar(100) DEFAULT NULL,
  `email2` varchar(100) DEFAULT NULL,
  `status` varchar(25) DEFAULT NULL,
  `address_street` varchar(150) DEFAULT NULL,
  `address_city` varchar(150) DEFAULT NULL,
  `address_state` varchar(100) DEFAULT NULL,
  `address_country` varchar(25) DEFAULT NULL,
  `address_postalcode` varchar(10) DEFAULT NULL,
  `user_preferences` text,
  `deleted` tinyint(1) NOT NULL DEFAULT '0',
  `employee_status` varchar(25) DEFAULT NULL,
  `userg_id` varchar(36) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_name` (`user_name`) USING BTREE,
  KEY `modified_user_id` (`modified_user_id`),
  KEY `created_by` (`created_by`),
  KEY `userg_id` (`userg_id`),
  KEY `emp_number` (`emp_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_users`
--

INSERT INTO `hs_hr_users` (`id`, `user_name`, `user_password`, `first_name`, `last_name`, `emp_number`, `user_hash`, `is_admin`, `receive_notification`, `description`, `date_entered`, `date_modified`, `modified_user_id`, `created_by`, `title`, `department`, `phone_home`, `phone_mobile`, `phone_work`, `phone_other`, `phone_fax`, `email1`, `email2`, `status`, `address_street`, `address_city`, `address_state`, `address_country`, `address_postalcode`, `user_preferences`, `deleted`, `employee_status`, `userg_id`) VALUES
('USR001', 'selenium', '8e00596ad8de2213ff8f8d8478d5362c', 'Admin', '', NULL, '', 'Yes', '1', '', '0000-00-00 00:00:00', '0000-00-00 00:00:00', NULL, NULL, '', '', '', '', '', '', '', '', '', 'Enabled', '', '', '', '', '', '', 0, '', 'USG001');

-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_user_group`
--

CREATE TABLE IF NOT EXISTS `hs_hr_user_group` (
  `userg_id` varchar(36) NOT NULL DEFAULT '',
  `userg_name` varchar(45) DEFAULT NULL,
  `userg_repdef` smallint(5) unsigned DEFAULT '0',
  PRIMARY KEY (`userg_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_user_group`
--

INSERT INTO `hs_hr_user_group` (`userg_id`, `userg_name`, `userg_repdef`) VALUES
('USG001', 'Admin', 1);

-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_versions`
--

CREATE TABLE IF NOT EXISTS `hs_hr_versions` (
  `id` varchar(36) NOT NULL DEFAULT '',
  `name` varchar(45) DEFAULT NULL,
  `entered_date` datetime DEFAULT NULL,
  `modified_date` datetime DEFAULT NULL,
  `modified_by` varchar(36) DEFAULT NULL,
  `created_by` varchar(36) DEFAULT NULL,
  `deleted` tinyint(4) NOT NULL DEFAULT '0',
  `db_version` varchar(36) DEFAULT NULL,
  `file_version` varchar(36) DEFAULT NULL,
  `description` text,
  PRIMARY KEY (`id`),
  KEY `modified_by` (`modified_by`),
  KEY `created_by` (`created_by`),
  KEY `db_version` (`db_version`),
  KEY `file_version` (`file_version`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_versions`
--

INSERT INTO `hs_hr_versions` (`id`, `name`, `entered_date`, `modified_date`, `modified_by`, `created_by`, `deleted`, `db_version`, `file_version`, `description`) VALUES
('VER001', 'Release 1', '2006-03-15 00:00:00', '2006-03-15 00:00:00', NULL, NULL, 0, 'DVR001', 'FVR001', 'version 1.0');

-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_weekends`
--

CREATE TABLE IF NOT EXISTS `hs_hr_weekends` (
  `day` int(2) NOT NULL,
  `length` int(2) NOT NULL,
  UNIQUE KEY `day` (`day`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_weekends`
--

INSERT INTO `hs_hr_weekends` (`day`, `length`) VALUES
(1, 0),
(2, 0),
(3, 0),
(4, 0),
(5, 0),
(6, 8),
(7, 8);

-- --------------------------------------------------------

--
-- Table structure for table `hs_hr_workshift`
--

CREATE TABLE IF NOT EXISTS `hs_hr_workshift` (
  `workshift_id` int(11) NOT NULL,
  `name` varchar(250) NOT NULL,
  `hours_per_day` decimal(4,2) NOT NULL,
  PRIMARY KEY (`workshift_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_hr_workshift`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_pr_salary_currency_detail`
--

CREATE TABLE IF NOT EXISTS `hs_pr_salary_currency_detail` (
  `sal_grd_code` varchar(13) NOT NULL DEFAULT '',
  `currency_id` varchar(6) NOT NULL DEFAULT '',
  `salcurr_dtl_minsalary` double DEFAULT NULL,
  `salcurr_dtl_stepsalary` double DEFAULT NULL,
  `salcurr_dtl_maxsalary` double DEFAULT NULL,
  PRIMARY KEY (`sal_grd_code`,`currency_id`),
  KEY `currency_id` (`currency_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_pr_salary_currency_detail`
--


-- --------------------------------------------------------

--
-- Table structure for table `hs_pr_salary_grade`
--

CREATE TABLE IF NOT EXISTS `hs_pr_salary_grade` (
  `sal_grd_code` varchar(13) NOT NULL DEFAULT '',
  `sal_grd_name` varchar(60) DEFAULT NULL,
  PRIMARY KEY (`sal_grd_code`),
  UNIQUE KEY `sal_grd_name` (`sal_grd_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `hs_pr_salary_grade`
--


--
-- Constraints for dumped tables
--

--
-- Constraints for table `hs_hr_compstructtree`
--
ALTER TABLE `hs_hr_compstructtree`
  ADD CONSTRAINT `hs_hr_compstructtree_ibfk_1` FOREIGN KEY (`loc_code`) REFERENCES `hs_hr_location` (`loc_code`);

--
-- Constraints for table `hs_hr_db_version`
--
ALTER TABLE `hs_hr_db_version`
  ADD CONSTRAINT `hs_hr_db_version_ibfk_1` FOREIGN KEY (`entered_by`) REFERENCES `hs_hr_users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hs_hr_db_version_ibfk_2` FOREIGN KEY (`modified_by`) REFERENCES `hs_hr_users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_employee`
--
ALTER TABLE `hs_hr_employee`
  ADD CONSTRAINT `hs_hr_employee_ibfk_1` FOREIGN KEY (`work_station`) REFERENCES `hs_hr_compstructtree` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `hs_hr_employee_ibfk_2` FOREIGN KEY (`ethnic_race_code`) REFERENCES `hs_hr_ethnic_race` (`ethnic_race_code`) ON DELETE SET NULL,
  ADD CONSTRAINT `hs_hr_employee_ibfk_3` FOREIGN KEY (`nation_code`) REFERENCES `hs_hr_nationality` (`nat_code`) ON DELETE SET NULL,
  ADD CONSTRAINT `hs_hr_employee_ibfk_4` FOREIGN KEY (`job_title_code`) REFERENCES `hs_hr_job_title` (`jobtit_code`) ON DELETE SET NULL,
  ADD CONSTRAINT `hs_hr_employee_ibfk_5` FOREIGN KEY (`emp_status`) REFERENCES `hs_hr_empstat` (`estat_code`) ON DELETE SET NULL,
  ADD CONSTRAINT `hs_hr_employee_ibfk_6` FOREIGN KEY (`eeo_cat_code`) REFERENCES `hs_hr_eec` (`eec_code`) ON DELETE SET NULL;

--
-- Constraints for table `hs_hr_employee_leave_quota`
--
ALTER TABLE `hs_hr_employee_leave_quota`
  ADD CONSTRAINT `hs_hr_employee_leave_quota_ibfk_1` FOREIGN KEY (`leave_type_id`) REFERENCES `hs_hr_leavetype` (`leave_type_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hs_hr_employee_leave_quota_ibfk_2` FOREIGN KEY (`employee_id`) REFERENCES `hs_hr_employee` (`emp_number`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_employee_timesheet_period`
--
ALTER TABLE `hs_hr_employee_timesheet_period`
  ADD CONSTRAINT `hs_hr_employee_timesheet_period_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `hs_hr_employee` (`emp_number`) ON DELETE CASCADE,
  ADD CONSTRAINT `hs_hr_employee_timesheet_period_ibfk_2` FOREIGN KEY (`timesheet_period_id`) REFERENCES `hs_hr_timesheet_submission_period` (`timesheet_period_id`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_employee_workshift`
--
ALTER TABLE `hs_hr_employee_workshift`
  ADD CONSTRAINT `hs_hr_employee_workshift_ibfk_1` FOREIGN KEY (`workshift_id`) REFERENCES `hs_hr_workshift` (`workshift_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hs_hr_employee_workshift_ibfk_2` FOREIGN KEY (`emp_number`) REFERENCES `hs_hr_employee` (`emp_number`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_emprep_usergroup`
--
ALTER TABLE `hs_hr_emprep_usergroup`
  ADD CONSTRAINT `hs_hr_emprep_usergroup_ibfk_1` FOREIGN KEY (`userg_id`) REFERENCES `hs_hr_user_group` (`userg_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hs_hr_emprep_usergroup_ibfk_2` FOREIGN KEY (`rep_code`) REFERENCES `hs_hr_empreport` (`rep_code`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_emp_attachment`
--
ALTER TABLE `hs_hr_emp_attachment`
  ADD CONSTRAINT `hs_hr_emp_attachment_ibfk_1` FOREIGN KEY (`emp_number`) REFERENCES `hs_hr_employee` (`emp_number`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_emp_basicsalary`
--
ALTER TABLE `hs_hr_emp_basicsalary`
  ADD CONSTRAINT `hs_hr_emp_basicsalary_ibfk_1` FOREIGN KEY (`sal_grd_code`) REFERENCES `hs_pr_salary_grade` (`sal_grd_code`) ON DELETE CASCADE,
  ADD CONSTRAINT `hs_hr_emp_basicsalary_ibfk_2` FOREIGN KEY (`currency_id`) REFERENCES `hs_hr_currency_type` (`currency_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hs_hr_emp_basicsalary_ibfk_3` FOREIGN KEY (`emp_number`) REFERENCES `hs_hr_employee` (`emp_number`) ON DELETE CASCADE,
  ADD CONSTRAINT `hs_hr_emp_basicsalary_ibfk_4` FOREIGN KEY (`payperiod_code`) REFERENCES `hs_hr_payperiod` (`payperiod_code`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_emp_children`
--
ALTER TABLE `hs_hr_emp_children`
  ADD CONSTRAINT `hs_hr_emp_children_ibfk_1` FOREIGN KEY (`emp_number`) REFERENCES `hs_hr_employee` (`emp_number`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_emp_contract_extend`
--
ALTER TABLE `hs_hr_emp_contract_extend`
  ADD CONSTRAINT `hs_hr_emp_contract_extend_ibfk_1` FOREIGN KEY (`emp_number`) REFERENCES `hs_hr_employee` (`emp_number`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_emp_dependents`
--
ALTER TABLE `hs_hr_emp_dependents`
  ADD CONSTRAINT `hs_hr_emp_dependents_ibfk_1` FOREIGN KEY (`emp_number`) REFERENCES `hs_hr_employee` (`emp_number`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_emp_directdebit`
--
ALTER TABLE `hs_hr_emp_directdebit`
  ADD CONSTRAINT `hs_hr_emp_directdebit_ibfk_1` FOREIGN KEY (`emp_number`) REFERENCES `hs_hr_employee` (`emp_number`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_emp_education`
--
ALTER TABLE `hs_hr_emp_education`
  ADD CONSTRAINT `hs_hr_emp_education_ibfk_1` FOREIGN KEY (`emp_number`) REFERENCES `hs_hr_employee` (`emp_number`) ON DELETE CASCADE,
  ADD CONSTRAINT `hs_hr_emp_education_ibfk_2` FOREIGN KEY (`edu_code`) REFERENCES `hs_hr_education` (`edu_code`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_emp_emergency_contacts`
--
ALTER TABLE `hs_hr_emp_emergency_contacts`
  ADD CONSTRAINT `hs_hr_emp_emergency_contacts_ibfk_1` FOREIGN KEY (`emp_number`) REFERENCES `hs_hr_employee` (`emp_number`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_emp_history_of_ealier_pos`
--
ALTER TABLE `hs_hr_emp_history_of_ealier_pos`
  ADD CONSTRAINT `hs_hr_emp_history_of_ealier_pos_ibfk_1` FOREIGN KEY (`emp_number`) REFERENCES `hs_hr_employee` (`emp_number`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_emp_jobtitle_history`
--
ALTER TABLE `hs_hr_emp_jobtitle_history`
  ADD CONSTRAINT `hs_hr_emp_jobtitle_history_ibfk_1` FOREIGN KEY (`emp_number`) REFERENCES `hs_hr_employee` (`emp_number`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_emp_language`
--
ALTER TABLE `hs_hr_emp_language`
  ADD CONSTRAINT `hs_hr_emp_language_ibfk_1` FOREIGN KEY (`emp_number`) REFERENCES `hs_hr_employee` (`emp_number`) ON DELETE CASCADE,
  ADD CONSTRAINT `hs_hr_emp_language_ibfk_2` FOREIGN KEY (`lang_code`) REFERENCES `hs_hr_language` (`lang_code`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_emp_licenses`
--
ALTER TABLE `hs_hr_emp_licenses`
  ADD CONSTRAINT `hs_hr_emp_licenses_ibfk_1` FOREIGN KEY (`emp_number`) REFERENCES `hs_hr_employee` (`emp_number`) ON DELETE CASCADE,
  ADD CONSTRAINT `hs_hr_emp_licenses_ibfk_2` FOREIGN KEY (`licenses_code`) REFERENCES `hs_hr_licenses` (`licenses_code`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_emp_locations`
--
ALTER TABLE `hs_hr_emp_locations`
  ADD CONSTRAINT `hs_hr_emp_locations_ibfk_1` FOREIGN KEY (`loc_code`) REFERENCES `hs_hr_location` (`loc_code`) ON DELETE CASCADE,
  ADD CONSTRAINT `hs_hr_emp_locations_ibfk_2` FOREIGN KEY (`emp_number`) REFERENCES `hs_hr_employee` (`emp_number`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_emp_location_history`
--
ALTER TABLE `hs_hr_emp_location_history`
  ADD CONSTRAINT `hs_hr_emp_location_history_ibfk_1` FOREIGN KEY (`emp_number`) REFERENCES `hs_hr_employee` (`emp_number`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_emp_member_detail`
--
ALTER TABLE `hs_hr_emp_member_detail`
  ADD CONSTRAINT `hs_hr_emp_member_detail_ibfk_1` FOREIGN KEY (`membtype_code`) REFERENCES `hs_hr_membership_type` (`membtype_code`) ON DELETE CASCADE,
  ADD CONSTRAINT `hs_hr_emp_member_detail_ibfk_2` FOREIGN KEY (`membship_code`) REFERENCES `hs_hr_membership` (`membship_code`) ON DELETE CASCADE,
  ADD CONSTRAINT `hs_hr_emp_member_detail_ibfk_3` FOREIGN KEY (`emp_number`) REFERENCES `hs_hr_employee` (`emp_number`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_emp_passport`
--
ALTER TABLE `hs_hr_emp_passport`
  ADD CONSTRAINT `hs_hr_emp_passport_ibfk_1` FOREIGN KEY (`emp_number`) REFERENCES `hs_hr_employee` (`emp_number`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_emp_picture`
--
ALTER TABLE `hs_hr_emp_picture`
  ADD CONSTRAINT `hs_hr_emp_picture_ibfk_1` FOREIGN KEY (`emp_number`) REFERENCES `hs_hr_employee` (`emp_number`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_emp_reportto`
--
ALTER TABLE `hs_hr_emp_reportto`
  ADD CONSTRAINT `hs_hr_emp_reportto_ibfk_1` FOREIGN KEY (`erep_sup_emp_number`) REFERENCES `hs_hr_employee` (`emp_number`) ON DELETE CASCADE,
  ADD CONSTRAINT `hs_hr_emp_reportto_ibfk_2` FOREIGN KEY (`erep_sub_emp_number`) REFERENCES `hs_hr_employee` (`emp_number`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_emp_skill`
--
ALTER TABLE `hs_hr_emp_skill`
  ADD CONSTRAINT `hs_hr_emp_skill_ibfk_1` FOREIGN KEY (`emp_number`) REFERENCES `hs_hr_employee` (`emp_number`) ON DELETE CASCADE,
  ADD CONSTRAINT `hs_hr_emp_skill_ibfk_2` FOREIGN KEY (`skill_code`) REFERENCES `hs_hr_skill` (`skill_code`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_emp_subdivision_history`
--
ALTER TABLE `hs_hr_emp_subdivision_history`
  ADD CONSTRAINT `hs_hr_emp_subdivision_history_ibfk_1` FOREIGN KEY (`emp_number`) REFERENCES `hs_hr_employee` (`emp_number`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_emp_us_tax`
--
ALTER TABLE `hs_hr_emp_us_tax`
  ADD CONSTRAINT `hs_hr_emp_us_tax_ibfk_1` FOREIGN KEY (`emp_number`) REFERENCES `hs_hr_employee` (`emp_number`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_emp_work_experience`
--
ALTER TABLE `hs_hr_emp_work_experience`
  ADD CONSTRAINT `hs_hr_emp_work_experience_ibfk_1` FOREIGN KEY (`emp_number`) REFERENCES `hs_hr_employee` (`emp_number`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_file_version`
--
ALTER TABLE `hs_hr_file_version`
  ADD CONSTRAINT `hs_hr_file_version_ibfk_1` FOREIGN KEY (`altered_module`) REFERENCES `hs_hr_module` (`mod_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hs_hr_file_version_ibfk_2` FOREIGN KEY (`entered_by`) REFERENCES `hs_hr_users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hs_hr_file_version_ibfk_3` FOREIGN KEY (`modified_by`) REFERENCES `hs_hr_users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_hsp`
--
ALTER TABLE `hs_hr_hsp`
  ADD CONSTRAINT `hs_hr_hsp_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `hs_hr_employee` (`emp_number`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_hsp_payment_request`
--
ALTER TABLE `hs_hr_hsp_payment_request`
  ADD CONSTRAINT `hs_hr_hsp_payment_request_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `hs_hr_employee` (`emp_number`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_jobtit_empstat`
--
ALTER TABLE `hs_hr_jobtit_empstat`
  ADD CONSTRAINT `hs_hr_jobtit_empstat_ibfk_1` FOREIGN KEY (`jobtit_code`) REFERENCES `hs_hr_job_title` (`jobtit_code`) ON DELETE CASCADE,
  ADD CONSTRAINT `hs_hr_jobtit_empstat_ibfk_2` FOREIGN KEY (`estat_code`) REFERENCES `hs_hr_empstat` (`estat_code`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_job_application`
--
ALTER TABLE `hs_hr_job_application`
  ADD CONSTRAINT `hs_hr_job_application_ibfk_1` FOREIGN KEY (`vacancy_id`) REFERENCES `hs_hr_job_vacancy` (`vacancy_id`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_job_application_events`
--
ALTER TABLE `hs_hr_job_application_events`
  ADD CONSTRAINT `hs_hr_job_application_events_ibfk_1` FOREIGN KEY (`application_id`) REFERENCES `hs_hr_job_application` (`application_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hs_hr_job_application_events_ibfk_2` FOREIGN KEY (`created_by`) REFERENCES `hs_hr_users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `hs_hr_job_application_events_ibfk_3` FOREIGN KEY (`owner`) REFERENCES `hs_hr_employee` (`emp_number`) ON DELETE SET NULL;

--
-- Constraints for table `hs_hr_job_title`
--
ALTER TABLE `hs_hr_job_title`
  ADD CONSTRAINT `hs_hr_job_title_ibfk_1` FOREIGN KEY (`sal_grd_code`) REFERENCES `hs_pr_salary_grade` (`sal_grd_code`) ON DELETE SET NULL,
  ADD CONSTRAINT `hs_hr_job_title_ibfk_2` FOREIGN KEY (`jobspec_id`) REFERENCES `hs_hr_job_spec` (`jobspec_id`) ON DELETE SET NULL;

--
-- Constraints for table `hs_hr_job_vacancy`
--
ALTER TABLE `hs_hr_job_vacancy`
  ADD CONSTRAINT `hs_hr_job_vacancy_ibfk_1` FOREIGN KEY (`manager_id`) REFERENCES `hs_hr_employee` (`emp_number`) ON DELETE SET NULL,
  ADD CONSTRAINT `hs_hr_job_vacancy_ibfk_2` FOREIGN KEY (`jobtit_code`) REFERENCES `hs_hr_job_title` (`jobtit_code`) ON DELETE SET NULL;

--
-- Constraints for table `hs_hr_leave`
--
ALTER TABLE `hs_hr_leave`
  ADD CONSTRAINT `hs_hr_leave_ibfk_1` FOREIGN KEY (`leave_request_id`, `leave_type_id`, `employee_id`) REFERENCES `hs_hr_leave_requests` (`leave_request_id`, `leave_type_id`, `employee_id`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_leave_requests`
--
ALTER TABLE `hs_hr_leave_requests`
  ADD CONSTRAINT `hs_hr_leave_requests_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `hs_hr_employee` (`emp_number`) ON DELETE CASCADE,
  ADD CONSTRAINT `hs_hr_leave_requests_ibfk_2` FOREIGN KEY (`leave_type_id`) REFERENCES `hs_hr_leavetype` (`leave_type_id`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_location`
--
ALTER TABLE `hs_hr_location`
  ADD CONSTRAINT `hs_hr_location_ibfk_1` FOREIGN KEY (`loc_country`) REFERENCES `hs_hr_country` (`cou_code`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_mailnotifications`
--
ALTER TABLE `hs_hr_mailnotifications`
  ADD CONSTRAINT `hs_hr_mailnotifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `hs_hr_users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_membership`
--
ALTER TABLE `hs_hr_membership`
  ADD CONSTRAINT `hs_hr_membership_ibfk_1` FOREIGN KEY (`membtype_code`) REFERENCES `hs_hr_membership_type` (`membtype_code`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_module`
--
ALTER TABLE `hs_hr_module`
  ADD CONSTRAINT `hs_hr_module_ibfk_1` FOREIGN KEY (`version`) REFERENCES `hs_hr_versions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_project`
--
ALTER TABLE `hs_hr_project`
  ADD CONSTRAINT `hs_hr_project_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `hs_hr_customer` (`customer_id`);

--
-- Constraints for table `hs_hr_project_activity`
--
ALTER TABLE `hs_hr_project_activity`
  ADD CONSTRAINT `hs_hr_project_activity_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `hs_hr_project` (`project_id`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_project_admin`
--
ALTER TABLE `hs_hr_project_admin`
  ADD CONSTRAINT `hs_hr_project_admin_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `hs_hr_project` (`project_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hs_hr_project_admin_ibfk_2` FOREIGN KEY (`emp_number`) REFERENCES `hs_hr_employee` (`emp_number`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_rights`
--
ALTER TABLE `hs_hr_rights`
  ADD CONSTRAINT `hs_hr_rights_ibfk_1` FOREIGN KEY (`mod_id`) REFERENCES `hs_hr_module` (`mod_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hs_hr_rights_ibfk_2` FOREIGN KEY (`userg_id`) REFERENCES `hs_hr_user_group` (`userg_id`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_timesheet`
--
ALTER TABLE `hs_hr_timesheet`
  ADD CONSTRAINT `hs_hr_timesheet_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `hs_hr_employee` (`emp_number`) ON DELETE CASCADE,
  ADD CONSTRAINT `hs_hr_timesheet_ibfk_2` FOREIGN KEY (`timesheet_period_id`) REFERENCES `hs_hr_timesheet_submission_period` (`timesheet_period_id`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_time_event`
--
ALTER TABLE `hs_hr_time_event`
  ADD CONSTRAINT `hs_hr_time_event_ibfk_1` FOREIGN KEY (`timesheet_id`) REFERENCES `hs_hr_timesheet` (`timesheet_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hs_hr_time_event_ibfk_2` FOREIGN KEY (`activity_id`) REFERENCES `hs_hr_project_activity` (`activity_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hs_hr_time_event_ibfk_3` FOREIGN KEY (`project_id`) REFERENCES `hs_hr_project` (`project_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hs_hr_time_event_ibfk_4` FOREIGN KEY (`employee_id`) REFERENCES `hs_hr_employee` (`emp_number`) ON DELETE CASCADE;

--
-- Constraints for table `hs_hr_users`
--
ALTER TABLE `hs_hr_users`
  ADD CONSTRAINT `hs_hr_users_ibfk_1` FOREIGN KEY (`modified_user_id`) REFERENCES `hs_hr_users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `hs_hr_users_ibfk_2` FOREIGN KEY (`created_by`) REFERENCES `hs_hr_users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `hs_hr_users_ibfk_3` FOREIGN KEY (`userg_id`) REFERENCES `hs_hr_user_group` (`userg_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `hs_hr_users_ibfk_4` FOREIGN KEY (`emp_number`) REFERENCES `hs_hr_employee` (`emp_number`) ON DELETE SET NULL;

--
-- Constraints for table `hs_hr_versions`
--
ALTER TABLE `hs_hr_versions`
  ADD CONSTRAINT `hs_hr_versions_ibfk_1` FOREIGN KEY (`modified_by`) REFERENCES `hs_hr_users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hs_hr_versions_ibfk_2` FOREIGN KEY (`created_by`) REFERENCES `hs_hr_users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hs_hr_versions_ibfk_3` FOREIGN KEY (`db_version`) REFERENCES `hs_hr_db_version` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hs_hr_versions_ibfk_4` FOREIGN KEY (`file_version`) REFERENCES `hs_hr_file_version` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `hs_pr_salary_currency_detail`
--
ALTER TABLE `hs_pr_salary_currency_detail`
  ADD CONSTRAINT `hs_pr_salary_currency_detail_ibfk_1` FOREIGN KEY (`currency_id`) REFERENCES `hs_hr_currency_type` (`currency_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hs_pr_salary_currency_detail_ibfk_2` FOREIGN KEY (`sal_grd_code`) REFERENCES `hs_pr_salary_grade` (`sal_grd_code`) ON DELETE CASCADE;
