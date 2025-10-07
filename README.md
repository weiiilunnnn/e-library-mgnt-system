# E-Library Management System (ELibraryManagementSystem3)

## Table of Contents
1. [Project Overview](#project-overview)  
2. [Database Schema](#database-schema)  
3. [Tables and Relationships](#tables-and-relationships)  
4. [Sample Queries](#sample-queries)  
5. [Installation and Setup](#installation-and-setup)  
6. [Usage](#usage)  
7. [Future Improvements](#future-improvements)  

---

## Project Overview

The **E-Library Management System (ELibraryManagementSystem3)** is a relational database system built using MySQL to manage library operations. It handles books, members, publishers, librarians, loans, reservations, and categories, allowing library administrators to efficiently track book inventory, borrowing, and overdue fines.  

The system also supports reporting queries for analytics such as most borrowed books, overdue fines per member, and book reservation statistics.  

---

## Database Schema

The database consists of the following main entities:

- **Book**: Represents physical copies of books in the library.  
- **ISBN**: Stores book metadata, including title, author, genre, category, and publisher.  
- **Category**: Defines the loan period and fine per day for books.  
- **Publisher**: Stores publisher information.  
- **Member**: Represents library members.  
- **Librarian**: Represents library staff who handle loans and reservations.  
- **Loan**: Tracks loans of books by members.  
- **LoanDetails**: Stores individual books associated with each loan, along with overdue and fine information.  
- **Reservation**: Tracks reservations made by members.  
- **ReservationDetails**: Stores books reserved under each reservation.  

---

## Tables and Relationships

| Table | Key Relationships |
|-------|------------------|
| Book | `ISBN` references `ISBN.ISBN` |
| ISBN | `Category` references `Category.Category`, `PublisherID` references `Publisher.PublisherID` |
| Loan | `MemberID` references `Member.MemberID`, `LibrarianID` references `Librarian.LibrarianID` |
| LoanDetails | `LoanID` references `Loan.LoanID`, `BookID` references `Book.BookID` |
| Reservation | `MemberID` references `Member.MemberID`, `LibrarianID` references `Librarian.LibrarianID` |
| ReservationDetails | `ReserveID` references `Reservation.ReserveID`, `BookID` references `Book.BookID` |

- The **primary keys** ensure uniqueness of records.  
- The **foreign keys** maintain referential integrity across tables.  
- The database uses **InnoDB engine** for transaction support and foreign key constraints.  

---