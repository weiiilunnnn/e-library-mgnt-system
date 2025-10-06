CREATE DATABASE ELibraryManagementSystem3;
USE ELibraryManagementSystem3;

SHOW DATABASES;

CREATE TABLE Book (
    BookID nvarchar(50) PRIMARY KEY,
    ISBN nvarchar(50),
    CONSTRAINT fk_ISBN FOREIGN KEY (ISBN) REFERENCES ISBN(ISBN)
) ENGINE=InnoDB;

SELECT * FROM Book;

INSERT INTO Book
(BookID, ISBN)
VALUES
('B001', '9780061120084'),
('B002', '9780061120084'),
('B003', '9780061120084'),
('B004', '9780061120084'),
('B005', '9780061120084'),
('B006', '9780451524935'),
('B007', '9780451524935'),
('B008', '9780743273565'),
('B009', '9780743273565'),
('B010', '9780743273565'),
('B011', '9780547928227'),
('B012', '9780062316097'),
('B013', '9780062316097'),
('B014', '9780812981605'),
('B015', '9780812981605'),
('B016', '9780812981605'),
('B017', '9780812981605'),
('B018', '9780262533058'),
('B019', '9780045265455'),
('B020', '9780065785541'),
('B021', '9780141439518'),
('B022', '9780141439518'),
('B023', '9780141439518'),
('B024', '9781400079179'),
('B025', '9781400079179'),
('B026', '9780664856254'),
('B027', '9780664856254'),
('B028', '9780060850524'),
('B029', '9780307387899'),
('B030', '9780307387899'),
('B031', '9780590353403'),
('B032', '9780590353403'),
('B033', '9780060883287'),
('B034', '9780060883287'),
('B035', '9780060883287'),
('B036', '9780062259660'),
('B037', '9780062259660'),
('B038', '9780547928227'),
('B039', '9781984827616'),
('B040', '9781984827616');


CREATE TABLE ISBN (
    ISBN nvarchar(50) PRIMARY KEY,
    BookTitle nvarchar(50),
    PublishYear int,
    Author nvarchar(50),
    Genre nvarchar(50),
    Description nvarchar(50),
    Category nvarchar(50),
    PublisherID nvarchar(50),
    CONSTRAINT fk_Category FOREIGN KEY (Category) REFERENCES Category(Category),
    CONSTRAINT fk_Publisher FOREIGN KEY (PublisherID) REFERENCES Publisher(PublisherID)
) ENGINE=InnoDB;

SELECT * FROM ISBN;

INSERT INTO ISBN
(ISBN, BookTitle, PublishYear, Author, Genre, Description, Category, PublisherID)
VALUES
('9780061120084', 'To Kill a Mockingbird', 2014, 'Harper Lee', 'Science Fiction', 'Racial injustice.', 'Green-Tagged', 'PB01'),
('9780451524935', 'The 1984', 1999, 'J.R.R. Tolkien', 'Fantasy', 'Three perpetually warring.', 'Green-Tagged', 'PB03'),
('9780743273565', 'The Great Gatsby', 1995, 'J.R.R. Tolkien', 'Fiction', 'Tragic story of Jay Gatsby', 'Yellow-Tagged', 'PB05'),
('9780547928227', 'The Hobbit', 1997, 'J.K. Rowling', 'Fantasy', 'A race with furry.', 'Yellow-Tagged', 'PB04'),
('9780062316097', 'Sapiens: A Brief History of Humankind', 2011, 'J.K. Rowling', 'History', 'Sapiens overview of human history.', 'Red-Tagged', 'PB02'),
('9780812981605', 'The Power of Habit', 2012, 'J.R.R. Tolkien', 'Psychology', 'The Habit loop that govern habit.', 'Yellow-Tagged', 'PB03'),
('9780262533058', 'Introduction of Algorithms', 2009, 'J.K. Rowling', 'Computer Science', 'Solving a mathematical problem in steps.', 'Yellow-Tagged', 'PB01'),
('9780045265455', 'The Key to Success: Documentation', 2014, 'J.R.R. Tolkien', 'Documentary', 'Success is a long journey.', 'Not-Loaned', 'PB02'),
('9780065785541', 'Journal: Atomic Habits', 1994, 'J.K. Rowling', 'Journal', 'Set of rules for creating good habits.', 'Not-Loaned', 'PB03'),
('9780141439518', 'Pride and Prejudice', 2013, 'J.K. Rowling', 'Fantasy', 'Satirizes issues of marriage.', 'Green-Tagged', 'PB04'),
('9781400079179', 'The Da Vinci Code', 2003, 'Harper Lee', 'Mystery', 'Mind-bending controversial version.', 'Yellow-Tagged', 'PB01'),
('9780664856254', 'Introduction of Algorithms', 2018, 'Harper Lee', 'Computer Science', 'Uniquely combines rigor.', 'Green-Tagged', 'PB04'),
('9780060850524', 'Thesis: Medicine and Healthcare', 2000, 'J.R.R. Tolkien', 'Thesis', 'Explanation of medical studies.', 'Not-Loaned', 'PB02'),
('9780307387899', 'The Road', 2006, 'J.R.R. Tolkien', 'Science Fiction', 'Grueling journey of a father and young son.', 'Green-Tagged', 'PB01'),
('9780590353403', 'Harry Potter and the Sorcerers Stone', 1997, 'J.K. Rowling', 'Fantasy', 'User immortality to turn metal into gold.', 'Red-Tagged', 'PB05'),
('9780060883287', 'One Hundred Years of Solitude', 1997, 'J.R.R. Tolkien', 'Adventure', 'The Buendia Family in the town.', 'Green-Tagged', 'PB02'),
('9780062259660', 'Bird Box', 2014, 'Harper Lee', 'Thriller', 'Desperate bid to reach safety.', 'Red-Tagged', 'PB01'),
('9781984827616', 'When The Crawdads Sing', 2018, 'Harper Lee', 'Thriller', 'Adulthood in the dangerous marshlands', 'Yellow-Tagged', 'PB02');


SELECT 
	ISBN.ISBN,  
	BookTitle 
FROM 
	ISBN 
WHERE 
	BookTitle = 'Introduction of Algorithms';


CREATE TABLE Category(Category nvarchar(50) PRIMARY KEY,
LoanPeriod nvarchar(50),
FinePerDays decimal (10,2)
) ENGINE=InnoDB;

SELECT * FROM Category;

INSERT INTO Category
(Category, LoanPeriod, FinePerDays)
VALUES
('Green-Tagged', '30 Days', 0.50),
('Yellow-Tagged', '14 Days', 1.00),
('Red-Tagged', '7 Days', 2.00),
('Not-Loaned', NULL, NULL);

CREATE TABLE Publisher(PublisherID nvarchar(50) PRIMARY KEY,
PublisherName nvarchar(50),
PublisherAddress nvarchar(50)
) ENGINE=InnoDB;

SELECT * FROM Publisher;

INSERT INTO Publisher
(PublisherID, PublisherName, PublisherAddress)
VALUES
('PB01', 'Westnorthy', 'Pahang'),
('PB02', 'Raincloud', 'Perak'),
('PB03', 'Sunshine', 'Johor'),
('PB04', 'Moonlight', 'Kuala Lumpur'),
('PB05', 'Treasurehunt', 'Kedah');

CREATE TABLE Member(MemberID nvarchar(50) PRIMARY KEY,
MemberName nvarchar(50),
ContactNumber nvarchar(50),
MemberAddress nvarchar(50), 
Gender nvarchar(50));

SELECT * FROM Member;

INSERT INTO Member
(MemberID, MemberName, ContactNumber, MemberAddress, Gender)
VALUES
('P001', 'Tyler Smith', '010-214-1097', 'Kuala Lumpur', 'Male'),
('P002', 'Angeline Gomez', '012-749-3048', 'Pahang', 'Female'),
('P003', 'Zayn Horan', '018-948-9374', 'Selangor', 'Male'),
('P004', 'Hailey Armstrong', '016-284-9274', 'Kuala Lumpur', 'Female'),
('P005', 'Kelly Mendes', '019-674-9847', 'Selangor', 'Female'),
('P006', 'George Lodge', '013-984-0988', 'Pahang', 'Male'),
('P007', 'John D. Jordan', '018-983-0987', 'Kuala Lumpur', 'Male'),
('P008', 'Diego Afron', '013-907-0923', 'Kelantan', 'Male'),
('P009', 'Lily Hart', '013-846-2356', 'Selangor', 'Female'),
('P010', 'Julia Michelle', '019-997-9989', 'Kelantan', 'Female');


CREATE TABLE Librarian(LibrarianID nvarchar(50) PRIMARY KEY,
LibrarianName nvarchar(50))

SELECT * FROM Librarian;

INSERT INTO Librarian
(LibrarianID, LibrarianName)
VALUES
('LB001', 'Alexander'),
('LB002', 'Susan'),
('LB003', 'Pierre'),
('LB004', 'Charles'),
('LB005', 'Jewel');

CREATE TABLE Reservation (
    ReserveID nvarchar(50) PRIMARY KEY,
    MemberID nvarchar(50),
    ReserveDate date,
    LibrarianID nvarchar(50),
    CONSTRAINT fk_Member FOREIGN KEY (MemberID) REFERENCES Member(MemberID),
    CONSTRAINT fk_Librarian FOREIGN KEY (LibrarianID) REFERENCES Librarian(LibrarianID)
) ENGINE=InnoDB;

SELECT * FROM Reservation;

INSERT INTO Reservation
(ReserveID, MemberID, ReserveDate, LibrarianID)
VALUES
('R01', 'P003', '2022-02-17', 'LB001'),
('R02', 'P001', '2022-07-10', 'LB001'),
('R03', 'P002', '2022-10-02', 'LB004'),
('R04', 'P008', '2023-01-17', 'LB003'),
('R05', 'P001', '2023-05-20', 'LB002');


CREATE TABLE ReservationDetails (
    ReserveID nvarchar(50),
    BookID nvarchar(50),
    CONSTRAINT CK_ReservationDetails PRIMARY KEY (ReserveID, BookID),
    CONSTRAINT fk_Reservation FOREIGN KEY (ReserveID) REFERENCES Reservation(ReserveID),
    CONSTRAINT fk_Book FOREIGN KEY (BookID) REFERENCES Book(BookID)
) ENGINE=InnoDB;

SELECT * FROM ReservationDetails;

INSERT INTO ReservationDetails
(ReserveID, BookID)
VALUES
('R01', 'B006'),
('R02', 'B018'),
('R03', 'B024'),
('R04', 'B033'),
('R05', 'B022');


CREATE TABLE Loan (
    LoanID nvarchar(50) PRIMARY KEY,
    MemberID nvarchar(50),
    LoanOutDate date,
    LibrarianID nvarchar(50),
    CONSTRAINT fk_LoanMember FOREIGN KEY (MemberID) REFERENCES Member(MemberID),
    CONSTRAINT fk_LoanLibrarian FOREIGN KEY (LibrarianID) REFERENCES Librarian(LibrarianID)
) ENGINE=InnoDB;

SELECT * FROM Loan;

INSERT INTO Loan (LoanID, MemberID, LoanOutDate, LibrarianID)
VALUES
('LN001', 'P001', '2022-01-07', 'LB001'),
('LN002', 'P001', '2022-01-18', 'LB002'),
('LN003', 'P003', '2022-01-30', 'LB001'),
('LN004', 'P002', '2022-02-08', 'LB004'),
('LN005', 'P003', '2022-02-19', 'LB005'),
('LN006', 'P002', '2022-02-19', 'LB002'),
('LN007', 'P001', '2022-02-19', 'LB003'),
('LN008', 'P001', '2022-03-05', 'LB001'),
('LN009', 'P002', '2022-04-07', 'LB005'),
('LN010', 'P004', '2022-04-18', 'LB002'),
('LN011', 'P001', '2022-05-20', 'LB004'),
('LN012', 'P001', '2023-08-23', 'LB003'),
('LN013', 'P004', '2022-06-29', 'LB001'),
('LN014', 'P007', '2022-07-18', 'LB002'),
('LN015', 'P001', '2022-07-18', 'LB005'),
('LN016', 'P003', '2022-08-08', 'LB001'),
('LN017', 'P001', '2022-08-19', 'LB004'),
('LN018', 'P005', '2022-09-16', 'LB003'),
('LN019', 'P006', '2022-09-25', 'LB005'),
('LN020', 'P002', '2022-10-06', 'LB002'),
('LN021', 'P006', '2022-11-05', 'LB001'),
('LN022', 'P009', '2022-11-11', 'LB004'),
('LN023', 'P003', '2023-01-01', 'LB003'),
('LN024', 'P002', '2023-08-15', 'LB002'),
('LN025', 'P001', '2023-01-20', 'LB004'),
('LN026', 'P008', '2023-01-23', 'LB001'),
('LN027', 'P001', '2023-08-19', 'LB003'),
('LN028', 'P003', '2023-08-01', 'LB002'),
('LN029', 'P006', '2023-02-12', 'LB004'),
('LN030', 'P005', '2023-08-20', 'LB002'),
('LN031', 'P002', '2023-08-25', 'LB005'),
('LN032', 'P008', '2023-04-26', 'LB001'),
('LN033', 'P001', '2023-05-26', 'LB003'),
('LN034', 'P008', '2023-05-29', 'LB001'),
('LN035', 'P004', '2023-05-30', 'LB002'),
('LN036', 'P010', '2023-07-01', 'LB004'),
('LN037', 'P007', '2023-05-15', 'LB002');


CREATE TABLE LoanDetails (
    LoanID nvarchar(50),
    BookID nvarchar(50),
    OverdueDate date,
    ReturnDate date,
    Number_of_Days_Due int,
    FineAmount decimal(10,2),
    CONSTRAINT CK_LoanDetails PRIMARY KEY (LoanID, BookID),
    CONSTRAINT fk_Loan_LoanDetails FOREIGN KEY (LoanID) REFERENCES Loan(LoanID),
    CONSTRAINT fk_Book_LoanDetails FOREIGN KEY (BookID) REFERENCES Book(BookID)
) ENGINE=InnoDB;

SELECT * FROM LoanDetails;

INSERT INTO LoanDetails (LoanID, BookID, OverdueDate, ReturnDate, Number_of_Days_Due, FineAmount)
VALUES
('LN001', 'B001', '2022-02-06', '2022-01-31', 0, 0.00),
('LN002', 'B006', '2022-02-17', '2022-02-19', 2, 1.00),
('LN003', 'B003', '2022-03-01', '2022-03-02', 1, 0.50),
('LN004', 'B021', '2022-03-10', '2022-02-19', 0, 0.00),
('LN005', 'B006', '2022-03-21', '2022-03-20', 0, 0.00),
('LN006', 'B015', '2022-03-05', '2022-02-28', 0, 0.00),
('LN007', 'B009', '2022-03-05', '2022-03-01', 0, 0.00),
('LN008', 'B025', '2022-03-19', '2022-03-15', 0, 0.00),
('LN009', 'B012', '2022-04-14', '2022-04-18', 4, 8.00),
('LN010', 'B023', '2022-05-18', '2022-05-06', 0, 0.00),
('LN010', 'B007', '2022-05-18', '2022-05-15', 0, 0.00),
('LN011', 'B030', '2022-06-19', '2022-06-05', 0, 0.00),
('LN012', 'B013', '2022-08-30', NULL, 0, 0.00),
('LN013', 'B018', '2022-07-13', '2022-07-12', 0, 0.00),
('LN014', 'B037', '2022-07-25', '2022-07-23', 0, 0.00),
('LN015', 'B018', '2022-08-01', '2022-07-31', 0, 0.00),
('LN016', 'B036', '2022-08-15', '2022-08-13', 0, 0.00),
('LN016', 'B008', '2022-08-22', '2022-08-20', 0, 0.00),
('LN017', 'B032', '2022-08-26', '2022-08-31', 5, 10.00),
('LN018', 'B034', '2022-10-16', '2022-10-01', 0, 0.00),
('LN018', 'B005', '2022-10-16', '2022-10-01', 0, 0.00),
('LN019', 'B024', '2022-10-09', '2022-10-05', 0, 0.00),
('LN020', 'B024', '2022-10-20', '2022-10-19', 0, 0.00),
('LN021', 'B017', '2022-11-19', '2022-11-18', 0, 0.00),
('LN022', 'B004', '2022-12-11', '2022-12-13', 2, 1.00),
('LN023', 'B033', '2023-01-31', '2023-01-21', 0, 0.00),
('LN024', 'B026', '2023-09-14', NULL, 0, 0.00),
('LN025', 'B027', '2023-02-19', '2023-02-06', 0, 0.00),
('LN025', 'B016', '2023-02-03', '2023-02-06', 3, 3.00),
('LN026', 'B033', '2023-02-22', '2023-02-18', 0, 0.00),
('LN027', 'B011', '2023-09-02', NULL, 0, 0.00),
('LN028', 'B029', '2023-08-31', NULL, 0, 0.00),
('LN029', 'B035', '2023-03-14', '2023-03-15', 1, 0.50),
('LN030', 'B014', '2023-09-03', NULL, 4, 4.00),
('LN031', 'B031', '2023-09-01', NULL, 0, 0.00),
('LN032', 'B022', '2023-04-26', '2023-05-21', 0, 0.00),
('LN033', 'B022', '2023-06-25', '2023-06-05', 0, 0.00),
('LN034', 'B002', '2023-06-28', '2023-06-30', 2, 1.00),
('LN035', 'B010', '2023-06-13', '2023-06-10', 0, 0.00),
('LN036', 'B034', '2023-07-01', '2023-07-25', 0, 0.00),
('LN037', 'B007', '2023-06-14', '2023-06-06', 0, 0.00);

-- ensure duplicate is not working
INSERT INTO LoanDetails
(LoanID, BookID, OverdueDate, ReturnDate, Number_of_Days_Due, FineAmount)
VALUES
('LN036', 'B034', '2023-07-01', '2023-07-26','0','0.00');

DELETE FROM LoanDetails
WHERE LoanID = 'LN036' AND BookID = 'B035';




