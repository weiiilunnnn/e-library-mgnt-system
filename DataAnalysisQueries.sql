USE elibrarymanagementsystem3;

-- 1) For each member who has borrowed more than 2 books, list the member names and the  total number of books currently on loan to them. List the results in alphabetical order of member names.
SELECT Member.MemberName, COUNT(*) AS NumberOfBooksLoan
FROM Member
JOIN Loan ON Member.MemberID = Loan.MemberID
JOIN LoanDetails ON Loan.LoanID = LoanDetails.LoanID
WHERE LoanDetails.ReturnDate IS NULL AND (
SELECT COUNT(*)
FROM Member AS SubMember
JOIN Loan AS SubLoan ON SubMember.MemberID = SubLoan.MemberID
JOIN LoanDetails AS SubLoanDetails ON SubLoan.LoanID = SubLoanDetails.LoanID
WHERE SubMember.MemberID = Member.MemberID
GROUP BY SubMember.MemberName) > 2
GROUP BY Member.MemberName

----2) Display the active members and list of books they have borrowed in year 2022.Classify the books based on tag color.
SELECT Member.MemberName, ISBN.BookTitle FROM Member
JOIN Loan on Member.MemberID = Loan.MemberID
JOIN LoanDetails ON Loan.LoanID = LoanDetails.LoanID
JOIN Book ON LoanDetails.BookID = Book.BookID
JOIN ISBN ON Book.ISBN = ISBN.ISBN
WHERE YEAR(Loan.LoanOutDate) = 2022
GROUP BY Member.MemberName, ISBN.BookTitle, ISBN.Category
HAVING COUNT(Loan.LoanOutDate) >= 1
ORDER BY ISBN.Category

---3)Show members who had paid overdue. Show member names, member contact number, book title, date borrowed, due date, number of days due, due amount. Classify the data according to state and month.---
SELECT Member.MemberName,Member.ContactNumber,ISBN.BookTitle,Loan.LoanOutDate,LoanDetails.OverdueDate,Number_of_Days_Due,LoanDetails.FineAmount,Member.MemberAddress
FROM Member
JOIN Loan ON Member.MemberID=Loan.MemberID
JOIN LoanDetails ON LoanDetails.LoanID=Loan.LoanID
JOIN Book ON LoanDetails.BookID=Book.BookID
JOIN ISBN ON ISBN.ISBN=Book.ISBN
WHERE FineAmount>0
ORDER BY MemberAddress ASC, Month(OverdueDate) ASC

---4) Display the books borrowed most every state. Show the book name, title, description,date borrowed. Classify the data according tag color ascending---
WITH StateBook AS (SELECT Member.MemberAddress AS State, ISBN.BookTitle,ISBN.Description,ISBN.Category FROM Member 
JOIN Loan ON Member.MemberID=Loan.MemberID
JOIN LoanDetails ON LoanDetails.LoanID = Loan.LoanID
JOIN Book ON LoanDetails.BookID = Book.BookID
JOIN ISBN ON Book.ISBN = ISBN.ISBN),
StateBooksRank AS (SELECT State,BookTitle,Description,Category,ROW_NUMBER() OVER (PARTITION BY State ORDER BY COUNT(*) DESC) AS RowNum
FROM StateBook
GROUP BY State, BookTitle,Description, Category)
SELECT State,BookTitle,Description
FROM StateBooksRank
WHERE RowNum = 1
ORDER BY Category ASC

---5) Show percentage of books on loan by month for year 2023. Display the data in descending order of book name.---
WITH Temp AS (SELECT COUNT(*)AS CountOfLoan,ISBN.BookTitle, Month(LoanOutDate) AS MonthBorrowed FROM Loan 
JOIN LoanDetails ON Loan.LoanID=LoanDetails.LoanID
JOIN Book ON LoanDetails.BookID=Book.BookID
JOIN ISBN ON Book.ISBN=ISBN.ISBN
WHERE YEAR(LoanOutDate)='2023'
GROUP BY MONTH(LoanOutDate),ISBN.BookTitle)
SELECT BookTitle, MonthBorrowed,(CountOfLoan*100/SUM(CountOfLoan)OVER(PARTITION BY MonthBorrowed)) AS Percentage
FROM Temp
ORDER BY MonthBorrowed ASC, BookTitle Desc

-- 6) Show total books reserved according to gender in every state.
SELECT MemberAddress AS State, Gender, COUNT(Reservation.MemberID) AS Total_Books_Reserved FROM Member
JOIN Reservation ON Member.MemberID = Reservation.MemberID
GROUP BY MemberAddress, Gender
ORDER BY Gender ASC

-- 7) Among the loanable books, show publisher whose books are least in quantity for yellow tagged books.
SELECT Publisher.PublisherID, ISBN.Category, COUNT(ISBN.PublisherID) AS NumOfBooks
FROM Publisher 
FULL JOIN ISBN ON Publisher.PublisherID = ISBN.PublisherID
WHERE ISBN.Category = 'Yellow-Tagged'
GROUP BY Publisher.PublisherID, Publisher.PublisherName, Publisher.PublisherAddress, ISBN.Category
HAVING COUNT(ISBN.PublisherID) = (
    SELECT MIN(NumOfBooks2) FROM (
        SELECT ISBN.PublisherID, COUNT(ISBN.PublisherID) AS NumOfBooks2
        FROM ISBN
        WHERE ISBN.Category = 'Yellow-Tagged'
        GROUP BY ISBN.PublisherID
    ) AS TEMP
)

-- 8) Find the number(s) of books written by each author. Show the according to tag color.
SELECT Author, Category, COUNT(*) AS NumOfBooks FROM ISBN
GROUP BY Author, Category
ORDER BY Category ASC

-- 9) Display the name and contact number of member(s) who had at least borrowed book under genre fantasy once.
SELECT Member.MemberName, Member.ContactNumber
FROM Member
JOIN Loan ON Member.MemberID = Loan.MemberID
JOIN LoanDetails ON LoanDetails.LoanID = Loan.LoanID
JOIN Book ON Book.BookID = LoanDetails.BookID
JOIN ISBN ON ISBN.ISBN = Book.ISBN
WHERE ISBN.Genre = 'Fantasy'
GROUP BY Member.MemberName, Member.ContactNumber, ISBN.Genre
HAVING COUNT(*) >= 1

----10) Display the name and address of publisher(s) who had published more than 3 books.

SELECT PublisherName, PublisherAddress FROM Publisher
WHERE PublisherID IN (SELECT PublisherID From ISBN GROUP BY PublisherID HAVING COUNT (ISBN.ISBN) > 3)


-- new question

SELECT Book.BookID, ISBN.BookTitle
FROM Book
JOIN ISBN ON Book.ISBN = ISBN.ISBN;

SELECT MemberName, ContactNumber
FROM Member;

SELECT ISBN.BookTitle, Member.MemberName
FROM LoanDetails
JOIN Book ON LoanDetails.BookID = Book.BookID
JOIN ISBN ON Book.ISBN = ISBN.ISBN
JOIN Loan ON LoanDetails.LoanID = Loan.LoanID
JOIN Member ON Loan.MemberID = Member.MemberID
WHERE LoanDetails.ReturnDate IS NULL;

SELECT Member.MemberName, COUNT(*) AS NumberOfBookLoan
FROM Member
JOIN Loan ON Loan.MemberID = Member.MemberID
JOIN LoanDetails ON LoanDetails.LoanID = Loan.LoanID
GROUP BY Member.MemberName
HAVING COUNT(*) > 2;


