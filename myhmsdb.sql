-- phpMyAdmin SQL Dump
-- version 4.8.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Mar 16, 2020 at 02:34 AM
-- Server version: 10.1.31-MariaDB
-- PHP Version: 7.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `myhmsdb`
--

-- --------------------------------------------------------

--
-- Table structure for table `admintb`
--

CREATE TABLE `admintb` (
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `admintb`
--

INSERT INTO `admintb` (`username`, `password`) VALUES
('admin', '$2a$10$Kkjwrmp2.S/HsmH/Iup8ZeKwF/.hndPHppMewWseb8upLXurTZlsq');

-- --------------------------------------------------------

--
-- Table structure for table `appointmenttb`
--

CREATE TABLE `appointmenttb` (
  `pid` int(11) NOT NULL,
  `ID` int(11) NOT NULL,
  `fname` varchar(20) NOT NULL,
  `lname` varchar(20) NOT NULL,
  `gender` varchar(10) NOT NULL,
  `email` varchar(30) NOT NULL,
  `contact` varchar(10) NOT NULL,
  `doctor` varchar(30) NOT NULL,
  `docFees` int(5) NOT NULL,
  `appdate` date NOT NULL,
  `apptime` time NOT NULL,
  `userStatus` int(5) NOT NULL,
  `doctorStatus` int(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `appointmenttb`
--

INSERT INTO `appointmenttb` (`pid`, `ID`, `fname`, `lname`, `gender`, `email`, `contact`, `doctor`, `docFees`, `appdate`, `apptime`, `userStatus`, `doctorStatus`) VALUES
(4, 1, 'Kishan', 'Lal', 'Male', 'kishansmart0@gmail.com', '8838489464', 'Ganesh', 550, '2020-02-14', '10:00:00', 1, 0),
(4, 2, 'Kishan', 'Lal', 'Male', 'kishansmart0@gmail.com', '8838489464', 'Dinesh', 700, '2020-02-28', '10:00:00', 0, 1),
(4, 3, 'Kishan', 'Lal', 'Male', 'kishansmart0@gmail.com', '8838489464', 'Amit', 1000, '2020-02-19', '03:00:00', 0, 1),
(11, 4, 'Shraddha', 'Kapoor', 'Female', 'shraddha@gmail.com', '9768946252', 'ashok', 500, '2020-02-29', '20:00:00', 1, 1),
(4, 5, 'Kishan', 'Lal', 'Male', 'kishansmart0@gmail.com', '8838489464', 'Dinesh', 700, '2020-02-28', '12:00:00', 1, 1),
(4, 6, 'Kishan', 'Lal', 'Male', 'kishansmart0@gmail.com', '8838489464', 'Ganesh', 550, '2020-02-26', '15:00:00', 0, 1),
(2, 8, 'Alia', 'Bhatt', 'Female', 'alia@gmail.com', '8976897689', 'Ganesh', 550, '2020-03-21', '10:00:00', 1, 1),
(5, 9, 'Gautam', 'Shankararam', 'Male', 'gautam@gmail.com', '9070897653', 'Ganesh', 550, '2020-03-19', '20:00:00', 1, 0),
(4, 10, 'Kishan', 'Lal', 'Male', 'kishansmart0@gmail.com', '8838489464', 'Ganesh', 550, '0000-00-00', '14:00:00', 1, 0),
(4, 11, 'Kishan', 'Lal', 'Male', 'kishansmart0@gmail.com', '8838489464', 'Dinesh', 700, '2020-03-27', '15:00:00', 1, 1),
(9, 12, 'William', 'Blake', 'Male', 'william@gmail.com', '8683619153', 'Kumar', 800, '2020-03-26', '12:00:00', 1, 1),
(9, 13, 'William', 'Blake', 'Male', 'william@gmail.com', '8683619153', 'Tiwary', 450, '2020-03-26', '14:00:00', 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `contact`
--

CREATE TABLE `contact` (
  `name` varchar(30) NOT NULL,
  `email` text NOT NULL,
  `contact` varchar(10) NOT NULL,
  `message` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `contact`
--

INSERT INTO `contact` (`name`, `email`, `contact`, `message`) VALUES
('Anu', 'anu@gmail.com', '7896677554', 'Hey Admin'),
(' Viki', 'viki@gmail.com', '9899778865', 'Good Job, Pal'),
('Ananya', 'ananya@gmail.com', '9997888879', 'How can I reach you?'),
('Aakash', 'aakash@gmail.com', '8788979967', 'Love your site'),
('Mani', 'mani@gmail.com', '8977768978', 'Want some coffee?'),
('Karthick', 'karthi@gmail.com', '9898989898', 'Good service'),
('Abbis', 'abbis@gmail.com', '8979776868', 'Love your service'),
('Asiq', 'asiq@gmail.com', '9087897564', 'Love your service. Thank you!'),
('Jane', 'jane@gmail.com', '7869869757', 'I love your service!');

-- --------------------------------------------------------

--
-- Table structure for table `doctb`
--

CREATE TABLE `doctb` (
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(50) NOT NULL,
  `spec` varchar(50) NOT NULL,
  `docFees` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `doctb`
--

INSERT INTO `doctb` (`username`, `password`, `email`, `spec`, `docFees`) VALUES
('ashok', '$2a$10$USLe5FZdVkbYo8KsHVKFAuDScCGJ9Nz8uBHKfm4ARjX7H4puArRI6', 'ashok@gmail.com', 'General', 500),
('arun', '$2a$10$NUHq3y0qhAMaq8YCYgzvauQrKsnSQKUa7xnvJULjpEW0c1czwOgju', 'arun@gmail.com', 'Cardiologist', 600),
('Dinesh', '$2a$10$2vuafhTujdhqS9bJz6oYceJAZ0nqR3tEn.NIgYNQq.HAudZILAgmS', 'dinesh@gmail.com', 'General', 700),
('Ganesh', '$2a$10$HOmWJj.jHw1ZuvrKlaod.uG8ZhWjeNkOPaEnANjllnxBpUntzf.qu', 'ganesh@gmail.com', 'Pediatrician', 550),
('Kumar', '$2a$10$/jcO1EbLWkXSfLhCnjNygu7F/7Bj0eHwfrH/QQKhRuavEwAFhCvf2', 'kumar@gmail.com', 'Pediatrician', 800),
('Amit', '$2a$10$cUXL3Fi0wUAiuaXMdL.POOK6Eagx4GJIzabpXutlf7h0aErsCd7cG', 'amit@gmail.com', 'Cardiologist', 1000),
('Abbis', '$2a$10$NKJXYzASPGGqM1osiSsdA.avGCQRg1JGwV.XmfEqFNJwXDl.wzZZ.', 'abbis@gmail.com', 'Neurologist', 1500),
('Tiwary', '$2a$10$trQz69V0bGara8DkBLs38ub96/Rw9pQkXDhSQ1YbJqoms8oO13SNm', 'tiwary@gmail.com', 'Pediatrician', 450);

-- --------------------------------------------------------

--
-- Table structure for table `patreg`
--

CREATE TABLE `patreg` (
  `pid` int(11) NOT NULL,
  `fname` varchar(20) NOT NULL,
  `lname` varchar(20) NOT NULL,
  `gender` varchar(10) NOT NULL,
  `email` varchar(30) NOT NULL,
  `contact` varchar(10) NOT NULL,
  `password` varchar(255) NOT NULL,
  `cpassword` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `patreg`
--

INSERT INTO `patreg` (`pid`, `fname`, `lname`, `gender`, `email`, `contact`, `password`, `cpassword`) VALUES
(1, 'Ram', 'Kumar', 'Male', 'ram@gmail.com', '9876543210', '$2a$10$B.LnG2uPUOucsXEHAWsTA.zldircIC0V.SWA3r3JV0BXA3/whMn7y', '$2a$10$B.LnG2uPUOucsXEHAWsTA.zldircIC0V.SWA3r3JV0BXA3/whMn7y'),
(2, 'Alia', 'Bhatt', 'Female', 'alia@gmail.com', '8976897689', '$2a$10$9VNnn0Z.Zi8vnuw48m9H/.ANcbaeIvTFJUyQjUlJLZTkJps/HG.3q', '$2a$10$9VNnn0Z.Zi8vnuw48m9H/.ANcbaeIvTFJUyQjUlJLZTkJps/HG.3q'),
(3, 'Shahrukh', 'khan', 'Male', 'shahrukh@gmail.com', '8976898463', '$2a$10$w1IerpkXXD9/ZfzUsxbGaOzq7xwMeTr5oD8TiQvvmiwfk1TXwnIyK', '$2a$10$w1IerpkXXD9/ZfzUsxbGaOzq7xwMeTr5oD8TiQvvmiwfk1TXwnIyK'),
(4, 'Kishan', 'Lal', 'Male', 'kishansmart0@gmail.com', '8838489464', '$2a$10$JqoPNrZlcfYfoZvH7dfHDeWKZ1aA9kNyLF5qKXmj0fDZ3in5pBXh2', '$2a$10$JqoPNrZlcfYfoZvH7dfHDeWKZ1aA9kNyLF5qKXmj0fDZ3in5pBXh2'),
(5, 'Gautam', 'Shankararam', 'Male', 'gautam@gmail.com', '9070897653', '$2a$10$Ro8Bwd9X7GzdVIA4eUT3juzsqL4OZCtPgzidJDtWbcn0nDWzwzhUG', '$2a$10$Ro8Bwd9X7GzdVIA4eUT3juzsqL4OZCtPgzidJDtWbcn0nDWzwzhUG'),
(6, 'Sushant', 'Singh', 'Male', 'sushant@gmail.com', '9059986865', '$2a$10$k2UsHZEkWriFUFkAy1JGTe8LJOgvuJVqGoQoGMe5JankzAlWEEut.', '$2a$10$k2UsHZEkWriFUFkAy1JGTe8LJOgvuJVqGoQoGMe5JankzAlWEEut.'),
(7, 'Nancy', 'Deborah', 'Female', 'nancy@gmail.com', '9128972454', '$2a$10$UaoveirwVf50n7RT36EuSuLySHhidmxtAZWK4FasMjX7nNks82iXa', '$2a$10$UaoveirwVf50n7RT36EuSuLySHhidmxtAZWK4FasMjX7nNks82iXa'),
(8, 'Kenny', 'Sebastian', 'Male', 'kenny@gmail.com', '9809879868', '$2a$10$VNc.qvob1tv3Cml9ZrVx2.QsBpm7DmKnWm9CvQM10r6sl87WX0XA2', '$2a$10$VNc.qvob1tv3Cml9ZrVx2.QsBpm7DmKnWm9CvQM10r6sl87WX0XA2'),
(9, 'William', 'Blake', 'Male', 'william@gmail.com', '8683619153', '$2a$10$h7/6AQXpm2wD1SPS.ZtJW.M4Q74zB2SIYqx6I/DXu1BMaPxl11M0G', '$2a$10$h7/6AQXpm2wD1SPS.ZtJW.M4Q74zB2SIYqx6I/DXu1BMaPxl11M0G'),
(10, 'Peter', 'Norvig', 'Male', 'peter@gmail.com', '9609362815', '$2a$10$gbFbrCPmrL2K8jKmzTRdzeFHad03JjNfeAzlSxQ.gCTgtionlSX1a', '$2a$10$gbFbrCPmrL2K8jKmzTRdzeFHad03JjNfeAzlSxQ.gCTgtionlSX1a'),
(11, 'Shraddha', 'Kapoor', 'Female', 'shraddha@gmail.com', '9768946252', '$2a$10$8OkW1fPfhfn838OjW5b0EewRAyZ/qqupjUpkSj1YFdxAZ0ZPnaEMu', '$2a$10$8OkW1fPfhfn838OjW5b0EewRAyZ/qqupjUpkSj1YFdxAZ0ZPnaEMu');

-- --------------------------------------------------------

--
-- Table structure for table `prestb`
--

CREATE TABLE `prestb` (
  `doctor` varchar(50) NOT NULL,
  `pid` int(11) NOT NULL,
  `ID` int(11) NOT NULL,
  `fname` varchar(50) NOT NULL,
  `lname` varchar(50) NOT NULL,
  `appdate` date NOT NULL,
  `apptime` time NOT NULL,
  `disease` varchar(250) NOT NULL,
  `allergy` varchar(250) NOT NULL,
  `prescription` varchar(1000) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `prestb`
--

INSERT INTO `prestb` (`doctor`, `pid`, `ID`, `fname`, `lname`, `appdate`, `apptime`, `disease`, `allergy`, `prescription`) VALUES
('Dinesh', 4, 11, 'Kishan', 'Lal', '2020-03-27', '15:00:00', 'Cough', 'Nothing', 'Just take a teaspoon of Benadryl every night'),
('Ganesh', 2, 8, 'Alia', 'Bhatt', '2020-03-21', '10:00:00', 'Severe Fever', 'Nothing', 'Take bed rest'),
('Kumar', 9, 12, 'William', 'Blake', '2020-03-26', '12:00:00', 'Sever fever', 'nothing', 'Paracetamol -> 1 every morning and night'),
('Tiwary', 9, 13, 'William', 'Blake', '2020-03-26', '14:00:00', 'Cough', 'Skin dryness', 'Intake fruits with more water content');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `appointmenttb`
--
ALTER TABLE `appointmenttb`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `patreg`
--
ALTER TABLE `patreg`
  ADD PRIMARY KEY (`pid`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `appointmenttb`
--
ALTER TABLE `appointmenttb`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `patreg`
--
ALTER TABLE `patreg`
  MODIFY `pid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
