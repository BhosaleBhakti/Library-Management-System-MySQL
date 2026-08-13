-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 04, 2026 at 04:38 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `librarydb`
--

-- --------------------------------------------------------

--
-- Table structure for table `authors`
--

CREATE TABLE `authors` (
  `AuthorId` int(11) NOT NULL,
  `AuthorName` varchar(100) NOT NULL,
  `Country` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `authors`
--

INSERT INTO `authors` (`AuthorId`, `AuthorName`, `Country`) VALUES
(1, 'Chetan Bhagat', 'India'),
(2, 'J.K. Rowling', 'United Kingdom'),
(3, 'R.K. Narayan', 'India'),
(4, 'Paulo Coelho', 'Brazil'),
(5, 'George Orwell', 'United Kingdom'),
(6, 'Dan Brown', 'United States'),
(7, 'Robin Sharma', 'Canada'),
(8, 'Ruskin Bond', 'India'),
(9, 'Arundhati Roy', 'India'),
(10, 'Jane Austen', 'United Kingdom'),
(11, 'Chetan Bhagat', 'India'),
(12, 'J.K. Rowling', 'United Kingdom'),
(13, 'R.K. Narayan', 'India'),
(14, 'Paulo Coelho', 'Brazil'),
(15, 'George Orwell', 'United Kingdom'),
(16, 'Dan Brown', 'United States'),
(17, 'Robin Sharma', 'Canada'),
(18, 'Ruskin Bond', 'India'),
(19, 'Arundhati Roy', 'India'),
(20, 'Jane Austen', 'United Kingdom');

-- --------------------------------------------------------

--
-- Table structure for table `bookreturn`
--

CREATE TABLE `bookreturn` (
  `ReturnId` int(11) NOT NULL,
  `IssueId` int(11) NOT NULL,
  `ReturnDate` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `books`
--

CREATE TABLE `books` (
  `BookId` int(11) NOT NULL,
  `Title` varchar(100) NOT NULL,
  `Author` varchar(100) NOT NULL,
  `Category` varchar(50) DEFAULT NULL,
  `Quantity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `books`
--

INSERT INTO `books` (`BookId`, `Title`, `Author`, `Category`, `Quantity`) VALUES
(1, 'Clean Code', 'Robert C. Martin', 'Programming', 5),
(2, 'Database System Concepts', 'Abraham Silberschatz', 'Database', 4),
(3, 'The Alchemist', 'Paulo Coelho', 'Novel', 6),
(4, 'Harry Potter', 'J.K. Rowling', 'Novel', 8),
(5, 'Atomic Habits', 'James Clear', 'Self Help', 5),
(6, 'Rich Dad Poor Dad', 'Robert Kiyosaki', 'Self Help', 7),
(7, 'Wings of Fire', 'A.P.J. Abdul Kalam', 'Biography', 5),
(8, 'Python Crash Course', 'Eric Matthes', 'Programming', 6),
(9, 'Computer Networks', 'Andrew S. Tanenbaum', 'Computer Networks', 3),
(10, 'Artificial Intelligence', 'Stuart Russell', 'Artificial Intelligence', 2),
(11, 'Clean Code', 'Robert C. Martin', 'Programming', 5),
(12, 'Database System Concepts', 'Abraham Silberschatz', 'Database', 4),
(13, 'The Alchemist', 'Paulo Coelho', 'Novel', 6),
(14, 'Harry Potter', 'J.K. Rowling', 'Novel', 8),
(15, 'Atomic Habits', 'James Clear', 'Self Help', 5),
(16, 'Rich Dad Poor Dad', 'Robert Kiyosaki', 'Self Help', 7),
(17, 'Wings of Fire', 'A.P.J. Abdul Kalam', 'Biography', 5),
(18, 'Python Crash Course', 'Eric Matthes', 'Programming', 6),
(19, 'Computer Networks', 'Andrew S. Tanenbaum', 'Computer Networks', 3),
(20, 'Artificial Intelligence', 'Stuart Russell', 'Artificial Intelligence', 2),
(21, 'Clean Code', 'Robert C. Martin', 'Programming', 5),
(22, 'Database System Concepts', 'Abraham Silberschatz', 'Database', 4),
(23, 'The Alchemist', 'Paulo Coelho', 'Novel', 6),
(24, 'Harry Potter', 'J.K. Rowling', 'Novel', 8),
(25, 'Atomic Habits', 'James Clear', 'Self Help', 5),
(26, 'Rich Dad Poor Dad', 'Robert Kiyosaki', 'Self Help', 7),
(27, 'Wings of Fire', 'A.P.J. Abdul Kalam', 'Biography', 5),
(28, 'Python Crash Course', 'Eric Matthes', 'Programming', 6),
(29, 'Computer Networks', 'Andrew S. Tanenbaum', 'Computer Networks', 3),
(30, 'Artificial Intelligence', 'Stuart Russell', 'Artificial Intelligence', 2);

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `CategoryId` int(11) NOT NULL,
  `CategoryName` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`CategoryId`, `CategoryName`) VALUES
(1, 'Programming'),
(2, 'Database'),
(3, 'Novel'),
(4, 'Science'),
(5, 'History'),
(6, 'Biography'),
(7, 'Mathematics'),
(8, 'Computer Networks'),
(9, 'Artificial Intelligence'),
(10, 'Self Help'),
(11, 'Programming'),
(12, 'Database'),
(13, 'Novel'),
(14, 'Science'),
(15, 'History'),
(16, 'Biography'),
(17, 'Mathematics'),
(18, 'Computer Networks'),
(19, 'Artificial Intelligence'),
(20, 'Self Help');

-- --------------------------------------------------------

--
-- Table structure for table `fine`
--

CREATE TABLE `fine` (
  `FineId` int(11) NOT NULL,
  `IssueId` int(11) NOT NULL,
  `FineAmount` decimal(10,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `issuebook`
--

CREATE TABLE `issuebook` (
  `IssueID` int(11) NOT NULL,
  `Stuid` int(11) NOT NULL,
  `BookId` int(11) NOT NULL,
  `IssueDate` date NOT NULL,
  `ReturnDate` date DEFAULT NULL,
  `Status` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `issuebook`
--

INSERT INTO `issuebook` (`IssueID`, `Stuid`, `BookId`, `IssueDate`, `ReturnDate`, `Status`) VALUES
(1, 1, 1, '2026-08-01', '2026-08-15', 'Issued'),
(2, 2, 3, '2026-08-02', '2026-08-16', 'Issued'),
(3, 3, 5, '2026-08-03', '2026-08-17', 'Issued'),
(4, 4, 2, '2026-08-03', '2026-08-17', 'Issued'),
(5, 5, 7, '2026-08-04', '2026-08-18', 'Issued'),
(6, 1, 1, '2026-08-01', '2026-08-15', 'Issued'),
(7, 2, 3, '2026-08-02', '2026-08-16', 'Issued'),
(8, 3, 5, '2026-08-03', '2026-08-17', 'Issued'),
(9, 4, 2, '2026-08-03', '2026-08-17', 'Issued'),
(10, 5, 7, '2026-08-04', '2026-08-18', 'Issued');

-- --------------------------------------------------------

--
-- Table structure for table `librarians`
--

CREATE TABLE `librarians` (
  `LibrarianId` int(11) NOT NULL,
  `LibrarianName` varchar(100) NOT NULL,
  `Phone` varchar(15) DEFAULT NULL,
  `Email` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `librarians`
--

INSERT INTO `librarians` (`LibrarianId`, `LibrarianName`, `Phone`, `Email`) VALUES
(1, 'Amit Patil', '9876543210', 'amit@library.com'),
(2, 'Sneha Kulkarni', '9876543211', 'sneha@library.com'),
(3, 'Rahul Sharma', '9876543212', 'rahul@library.com'),
(4, 'Amit Patil', '9876543210', 'amit@library.com'),
(5, 'Sneha Kulkarni', '9876543211', 'sneha@library.com'),
(6, 'Rahul Sharma', '9876543212', 'rahul@library.com'),
(7, 'Amit Patil', '9876543210', 'amit@library.com'),
(8, 'Sneha Kulkarni', '9876543211', 'sneha@library.com'),
(9, 'Rahul Sharma', '9876543212', 'rahul@library.com');

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `Stuid` int(11) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `Department` varchar(50) DEFAULT NULL,
  `YearOfStudy` int(11) DEFAULT NULL,
  `Phone` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`Stuid`, `Name`, `Department`, `YearOfStudy`, `Phone`) VALUES
(1, 'Aarav Patil', 'MCA', 1, '9876543201'),
(2, 'Priya Sharma', 'MCA', 1, '9876543202'),
(3, 'Rohan Desai', 'MCA', 2, '9876543203'),
(4, 'Sneha Kulkarni', 'MCA', 2, '9876543204'),
(5, 'Karan Joshi', 'BCA', 3, '9876543205'),
(6, 'Anjali Patil', 'BCA', 2, '9876543206'),
(7, 'Rahul Patil', 'MCA', 1, '9876543207'),
(8, 'Pooja More', 'BSc CS', 3, '9876543208'),
(9, 'Amit Jadhav', 'BSc CS', 2, '9876543209'),
(10, 'Neha Pawar', 'MCA', 1, '9876543210'),
(11, 'Aarav Patil', 'MCA', 1, '9876543201'),
(12, 'Priya Sharma', 'MCA', 1, '9876543202'),
(13, 'Rohan Desai', 'MCA', 2, '9876543203'),
(14, 'Sneha Kulkarni', 'MCA', 2, '9876543204'),
(15, 'Karan Joshi', 'BCA', 3, '9876543205'),
(16, 'Anjali Patil', 'BCA', 2, '9876543206'),
(17, 'Rahul Patil', 'MCA', 1, '9876543207'),
(18, 'Pooja More', 'BSc CS', 3, '9876543208'),
(19, 'Amit Jadhav', 'BSc CS', 2, '9876543209'),
(20, 'Neha Pawar', 'MCA', 1, '9876543210');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `authors`
--
ALTER TABLE `authors`
  ADD PRIMARY KEY (`AuthorId`);

--
-- Indexes for table `bookreturn`
--
ALTER TABLE `bookreturn`
  ADD PRIMARY KEY (`ReturnId`),
  ADD KEY `fk_issue_return` (`IssueId`);

--
-- Indexes for table `books`
--
ALTER TABLE `books`
  ADD PRIMARY KEY (`BookId`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`CategoryId`);

--
-- Indexes for table `fine`
--
ALTER TABLE `fine`
  ADD PRIMARY KEY (`FineId`),
  ADD KEY `fk_issue_fine` (`IssueId`);

--
-- Indexes for table `issuebook`
--
ALTER TABLE `issuebook`
  ADD PRIMARY KEY (`IssueID`),
  ADD KEY `fk_student` (`Stuid`),
  ADD KEY `fk_book` (`BookId`);

--
-- Indexes for table `librarians`
--
ALTER TABLE `librarians`
  ADD PRIMARY KEY (`LibrarianId`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`Stuid`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `authors`
--
ALTER TABLE `authors`
  MODIFY `AuthorId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `bookreturn`
--
ALTER TABLE `bookreturn`
  MODIFY `ReturnId` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `books`
--
ALTER TABLE `books`
  MODIFY `BookId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `CategoryId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `fine`
--
ALTER TABLE `fine`
  MODIFY `FineId` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `issuebook`
--
ALTER TABLE `issuebook`
  MODIFY `IssueID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `librarians`
--
ALTER TABLE `librarians`
  MODIFY `LibrarianId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `Stuid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bookreturn`
--
ALTER TABLE `bookreturn`
  ADD CONSTRAINT `fk_issue_return` FOREIGN KEY (`IssueId`) REFERENCES `issuebook` (`IssueID`);

--
-- Constraints for table `fine`
--
ALTER TABLE `fine`
  ADD CONSTRAINT `fk_issue_fine` FOREIGN KEY (`IssueId`) REFERENCES `issuebook` (`IssueID`);

--
-- Constraints for table `issuebook`
--
ALTER TABLE `issuebook`
  ADD CONSTRAINT `fk_book` FOREIGN KEY (`BookId`) REFERENCES `books` (`BookId`),
  ADD CONSTRAINT `fk_student` FOREIGN KEY (`Stuid`) REFERENCES `students` (`Stuid`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
