DROP DATABASE IF EXISTS Smart_Library;
CREATE DATABASE Smart_Library;
USE Smart_Library;

CREATE TABLE Authors (
    author_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(120)
);

CREATE TABLE Members(
    member_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(120),
    phone_number VARCHAR(20),
    membership_date DATE
);

CREATE TABLE Books (
    book_id INT PRIMARY KEY,
    title VARCHAR(150),
    author_id INT,
    category VARCHAR(60),
    isbn VARCHAR(20) UNIQUE,
    published_date DATE,
    price DECIMAL(10,2),
    available_copies INT,

    FOREIGN KEY (author_id)
    REFERENCES Authors(author_id)
);

CREATE TABLE Transactions (
    transaction_id INT PRIMARY KEY,
    member_id INT,
    book_id INT,
    borrow_date DATE,
    return_date DATE,
    fine_amount DECIMAL(8,2),

    FOREIGN KEY (member_id)
    REFERENCES Members(member_id),

    FOREIGN KEY (book_id)
    REFERENCES Books(book_id)
);

INSERT INTO Authors VALUES
(1, 'George Orwell', 'george@example.com'),
(2, 'J.K. Rowling', 'jk@example.com'),
(3, 'A.P.J. Abdul Kalam', NULL),
(4, 'Jane Austen', 'jane@example.com'),
(5, 'Yuval Noah Harari', 'yuval@example.com'),
(6, 'Robert Martin', 'robert@example.com');

INSERT INTO Members VALUES
(1, 'Aarav Shah', 'aarav@example.com', '9876500001', '2021-03-15'),
(2, 'Diya Patel', 'diya@example.com', '9876500002', '2022-06-10'),
(3, 'Rohan Mehta', NULL, '9876500003', '2020-11-20'),
(4, 'Mira Joshi', 'mira@example.com', '9876500004', '2023-01-05'),
(5, 'Kabir Desai', 'kabir@example.com', '9876500005', '2019-08-12'),
(6, 'Anaya Shah', 'anaya@example.com', '9876500006', '2024-02-18'),
(7, 'Ishaan Dave', NULL, '9876500007', '2021-09-09');

INSERT INTO Books VALUES
(101, '1984', 1, 'Fiction', '9780000000101', '1949-06-08', 350, 4),
(102, 'Animal Farm', 1, 'Fiction', '9780000000102', '1945-08-17', 280, 3),
(103, 'Harry Potter', 2, 'Fantasy', '9780000000103', '1997-06-26', 650, 2),
(104, 'Wings of Fire', 3, 'Biography', '9780000000104', '1999-01-01', 420, 5),
(105, 'Pride and Prejudice', 4, 'Classic', '9780000000105', '1813-01-28', 300, 2),
(106, 'Sapiens', 5, 'Science', '9780000000106', '2011-01-01', 480, 3),
(107, 'Clean Code', 6, 'Science', '9780000000107', '2008-08-01', 750, 0),
(108, 'Atomic Habits', 6, 'Self Help', '9780000000108', '2018-10-16', 550, 1),
(109, 'The Pragmatic Programmer', 6, 'Science', '9780000000109', '2019-09-13', 490, 2),
(110, 'The Alchemist', 3, 'Fiction', '9780000000110', '1988-04-15', 390, 0);

INSERT INTO Transactions VALUES
(1001, 1, 101, '2026-10-02', '2026-10-12', 0),
(1002, 1, 103, '2026-10-15', '2026-10-29', 20),
(1003, 1, 106, '2026-11-04', NULL, 0),
(1004, 1, 108, '2026-12-03', NULL, 0),
(1005, 2, 104, '2026-10-06', '2026-10-16', 0),
(1006, 2, 105, '2026-11-11', '2026-11-25', 10),
(1007, 3, 102, '2026-09-12', '2026-09-20', 0),
(1008, 3, 109, '2026-10-20', '2026-11-02', 0),
(1009, 3, 110, '2026-11-15', NULL, 0),
(1010, 4, 103, '2026-12-01', NULL, 0),
(1011, 5, 101, '2025-04-10', '2025-04-20', 0),
(1012, 5, 102, '2025-06-01', '2025-06-10', 0),
(1013, 5, 104, '2025-07-05', '2025-07-15', 0),
(1014, 5, 105, '2025-08-01', '2025-08-12', 0),
(1015, 5, 106, '2025-09-01', '2025-09-15', 15);

-- TASK-1

-- INSERT
INSERT INTO Authors
VALUES (7, 'James Clear', 'james@example.com');

INSERT INTO Books VALUES
(111, 'Deep Work', 7, 'Self Help',
'9780000000111', '2016-01-05', 450, 6);

INSERT INTO Members VALUES
(8, 'Nisha Shah', 'nisha@example.com',
'9876500008', CURDATE());

-- UPDATE
UPDATE Books
SET available_copies = available_copies - 1
WHERE book_id = 111;

-- INSERT TRANSACTION
INSERT INTO Transactions
VALUES (1016, 8, 111, CURDATE(), NULL, 0);

-- RETURN BOOK
UPDATE Transactions
SET return_date = CURDATE()
WHERE transaction_id = 1016;

UPDATE Books
SET available_copies = available_copies + 1
WHERE book_id = 111;

-- DELETE MEMBERS WITHOUT BORROWING HISTORY
DELETE FROM Members
WHERE membership_date < DATE_SUB(CURDATE(), INTERVAL 1 YEAR)
AND NOT EXISTS (
    SELECT 1
    FROM Transactions
    WHERE Transactions.member_id = Members.member_id
);

-- SELECT
SELECT * FROM Books WHERE available_copies > 0;

-- TASK-2

-- Books published after 2015
SELECT *
FROM Books
WHERE published_date > '2015-12-31';

-- Top 5 expensive books
SELECT *
FROM Books
ORDER BY price DESC
LIMIT 5;

-- Members joined before 2022
SELECT *
FROM Members
WHERE membership_date < '2022-01-01';

-- Members who borrowed more than 3 books
SELECT member_id, COUNT(*) AS total_borrowed
FROM Transactions
GROUP BY member_id
HAVING COUNT(*) > 3;

-- TASK-3

-- AND
SELECT * FROM Books WHERE category = 'Science'
AND price < 500;

-- NOT
SELECT * FROM Books
WHERE NOT available_copies > 0;

-- OR
SELECT m.member_id, m.name,
       COUNT(t.transaction_id) AS books_borrowed
FROM Members m
LEFT JOIN Transactions t
ON m.member_id = t.member_id
GROUP BY m.member_id, m.name, m.membership_date
HAVING m.membership_date >= '2021-01-01'
OR COUNT(t.transaction_id) > 3;

-- TASK-4

-- Alphabetical order
SELECT * FROM Books ORDER BY title ASC;

-- Books borrowed by each member
SELECT m.member_id, m.name,
       COUNT(t.transaction_id) AS total_books
FROM Members m
LEFT JOIN Transactions t
ON m.member_id = t.member_id
GROUP BY m.member_id, m.name;

-- Category wise book count
SELECT category, COUNT(*) AS total_books FROM Books
GROUP BY category;

-- TASK-5

-- Total books in each category
SELECT category, COUNT(*)
FROM Books
GROUP BY category;

-- Average price
SELECT AVG(price)
FROM Books;

-- Most borrowed book
SELECT b.title, COUNT(t.transaction_id) AS borrow_count
FROM Books b
JOIN Transactions t
ON b.book_id = t.book_id
GROUP BY b.book_id, b.title
ORDER BY borrow_count DESC
LIMIT 1;

-- Total fines
SELECT SUM(fine_amount)
FROM Transactions;

-- Minimum and Maximum price
SELECT MIN(price), MAX(price)
FROM Books;

-- TASK 6: PRIMARY KEY AND FOREIGN KEY

-- Primary Keys are defined in their respective tables.
-- Foreign Key relationships:
-- Books.author_id references Authors.author_id
-- Transactions.member_id references Members.member_id
-- Transactions.book_id references Books.book_id

-- Verify Foreign Key Relationships
SHOW CREATE TABLE Books;
SHOW CREATE TABLE Transactions;

-- TASK-7

-- INNER JOIN
SELECT b.title, a.name AS author_name
FROM Books b
INNER JOIN Authors a
ON b.author_id = a.author_id;

-- LEFT JOIN
SELECT m.name, t.transaction_id
FROM Members m
LEFT JOIN Transactions t
ON m.member_id = t.member_id;

-- RIGHT JOIN
SELECT b.title, t.transaction_id
FROM Transactions t
RIGHT JOIN Books b
ON t.book_id = b.book_id;

-- FULL OUTER JOIN alternative in MySQL
SELECT m.name, t.transaction_id
FROM Members m
LEFT JOIN Transactions t
ON m.member_id = t.member_id

UNION

SELECT m.name, t.transaction_id
FROM Members m
RIGHT JOIN Transactions t
ON m.member_id = t.member_id;

-- Members who never borrowed books
SELECT m.member_id, m.name
FROM Members m
LEFT JOIN Transactions t
ON m.member_id = t.member_id
WHERE t.transaction_id IS NULL;

-- TASK-8

-- Books borrowed by members registered after 2022
SELECT DISTINCT title
FROM Books
WHERE book_id IN (
    SELECT book_id
    FROM Transactions
    WHERE member_id IN (
        SELECT member_id
        FROM Members
        WHERE membership_date >= '2023-01-01'
    )
);

-- Most borrowed book
SELECT title
FROM Books
WHERE book_id = (
    SELECT book_id
    FROM Transactions
    GROUP BY book_id
    ORDER BY COUNT(*) DESC
    LIMIT 1
);

-- Members who never borrowed a book
SELECT *
FROM Members
WHERE member_id NOT IN (
    SELECT member_id
    FROM Transactions
);

-- TASK-9
-- Publication year
SELECT YEAR(published_date) AS publication_year,
       COUNT(*) AS total_books
FROM Books
GROUP BY YEAR(published_date);

-- Difference between borrow and return dates
SELECT transaction_id,
       DATEDIFF(
           COALESCE(return_date, CURDATE()),
           borrow_date
       ) AS days_kept
FROM Transactions;

-- Late days (14-day borrowing period)
SELECT transaction_id,
       GREATEST(
           DATEDIFF(
               COALESCE(return_date, CURDATE()),
               DATE_ADD(borrow_date, INTERVAL 14 DAY)
           ),
           0
       ) AS late_days
FROM Transactions;

-- DD-MM-YYYY format
SELECT DATE_FORMAT(borrow_date, '%d-%m-%Y')
AS formatted_date FROM Transactions;

-- TASK-10

-- Uppercase book titles
SELECT UPPER(title) FROM Books;

-- Remove extra spaces
SELECT TRIM(name) FROM Authors;

-- Replace NULL email
SELECT name,
       COALESCE(email, 'Not Provided') AS email
FROM Authors;

-- TASK-11
-- Rank books by borrowing count
SELECT b.title,
       COUNT(t.transaction_id) AS borrow_count,
       RANK() OVER (
           ORDER BY COUNT(t.transaction_id) DESC
       ) AS book_rank
FROM Books b
LEFT JOIN Transactions t
ON b.book_id = t.book_id
GROUP BY b.book_id, b.title;

-- Cumulative borrowing count
SELECT member_id, transaction_id, borrow_date,
       COUNT(*) OVER (
           PARTITION BY member_id
           ORDER BY borrow_date, transaction_id
           ROWS BETWEEN UNBOUNDED PRECEDING
           AND CURRENT ROW
       ) AS cumulative_borrowed
FROM Transactions;

-- Moving average
WITH daily_borrows AS (
    SELECT member_id, borrow_date,
           COUNT(*) AS books_borrowed
    FROM Transactions
    WHERE borrow_date >= DATE_SUB(
        CURDATE(), INTERVAL 3 MONTH
    )
    GROUP BY member_id, borrow_date
)
SELECT member_id, borrow_date, books_borrowed,
       AVG(books_borrowed) OVER (
           PARTITION BY member_id
           ORDER BY borrow_date
           ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
       ) AS moving_average
FROM daily_borrows;

-- TASK-12
-- Membership Status
SELECT m.member_id, m.name,
CASE
    WHEN EXISTS (
        SELECT 1
        FROM Transactions t
        WHERE t.member_id = m.member_id
        AND t.borrow_date >= DATE_SUB(
            CURDATE(), INTERVAL 6 MONTH
        )
    )
    THEN 'Active'
    ELSE 'Inactive'
END AS Membership_Status
FROM Members m;

-- Book classification
SELECT title, published_date,
CASE
    WHEN published_date > '2020-12-31'
        THEN 'New Arrival'
    WHEN published_date < '2000-01-01'
        THEN 'Classic'
    ELSE 'Regular'
END AS book_type
FROM Books;
