-- Create the database
CREATE DATABASE IF NOT EXISTS LibraryManagement;
USE LibraryManagement;

-- It has a primary key `AuthorID`.
CREATE TABLE IF NOT EXISTS `Authors` (
  `AuthorID` INT NOT NULL AUTO_INCREMENT,
  `FirstName` VARCHAR(50) NOT NULL,
  `LastName` VARCHAR(50) NOT NULL,
  `BirthYear` INT,
  PRIMARY KEY (`AuthorID`)
);

-- -----------------------------------------------------
-- Table `Publishers`
-- -----------------------------------------------------
-- This table stores information about the publishers.
-- It has a primary key `PublisherID` and a unique constraint on `PublisherName`.
CREATE TABLE IF NOT EXISTS `Publishers` (
  `PublisherID` INT NOT NULL AUTO_INCREMENT,
  `PublisherName` VARCHAR(100) NOT NULL UNIQUE,
  `City` VARCHAR(100),
  PRIMARY KEY (`PublisherID`)
);

-- -----------------------------------------------------
-- Table `Books`
-- -----------------------------------------------------
-- This table stores information about the books.
-- It links to Authors and Publishers via foreign keys.
-- Relationships:
-- One-to-Many: Each book has one publisher.
-- Many-to-Many: Books and Authors (handled by a linking table).
CREATE TABLE IF NOT EXISTS `Books` (
  `BookID` INT NOT NULL AUTO_INCREMENT,
  `Title` VARCHAR(255) NOT NULL,
  `PublicationYear` INT,
  `ISBN` VARCHAR(13) NOT NULL UNIQUE,
  `PublisherID` INT NOT NULL,
  PRIMARY KEY (`BookID`),
  FOREIGN KEY (`PublisherID`) REFERENCES `Publishers` (`PublisherID`) ON DELETE RESTRICT ON UPDATE CASCADE
);

-- -----------------------------------------------------
-- Table `Members`
-- -----------------------------------------------------
-- This table stores information about library members.
-- It has a primary key `MemberID` and a unique constraint on `Email`.
CREATE TABLE IF NOT EXISTS `Members` (
  `MemberID` INT NOT NULL AUTO_INCREMENT,
  `FirstName` VARCHAR(50) NOT NULL,
  `LastName` VARCHAR(50) NOT NULL,
  `Email` VARCHAR(100) NOT NULL UNIQUE,
  `Phone` VARCHAR(20),
  PRIMARY KEY (`MemberID`)
);

-- -----------------------------------------------------
-- Table `Loans`
-- -----------------------------------------------------
-- This table handles the borrowing of books by members.
-- It's a many-to-many relationship between Members and Books.
-- It includes additional attributes like `LoanDate` and `ReturnDate`.
CREATE TABLE IF NOT EXISTS `Loans` (
  `LoanID` INT NOT NULL AUTO_INCREMENT,
  `BookID` INT NOT NULL,
  `MemberID` INT NOT NULL,
  `LoanDate` DATE NOT NULL,
  `ReturnDate` DATE,
  `DueDate` DATE NOT NULL,
  PRIMARY KEY (`LoanID`),
  FOREIGN KEY (`BookID`) REFERENCES `Books` (`BookID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  FOREIGN KEY (`MemberID`) REFERENCES `Members` (`MemberID`) ON DELETE RESTRICT ON UPDATE CASCADE
);

-- -----------------------------------------------------
-- Table `BookAuthors`
-- -----------------------------------------------------
-- This is a linking table (join table) to handle the many-to-many relationship between Books and Authors.
-- A single book can have multiple authors, and a single author can write multiple books.
CREATE TABLE IF NOT EXISTS `BookAuthors` (
  `BookID` INT NOT NULL,
  `AuthorID` INT NOT NULL,
  PRIMARY KEY (`BookID`, `AuthorID`),
  FOREIGN KEY (`BookID`) REFERENCES `Books` (`BookID`) ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (`AuthorID`) REFERENCES `Authors` (`AuthorID`) ON DELETE CASCADE ON UPDATE CASCADE
);