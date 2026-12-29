# 📚 Smart Library Management System

### A Relational Database Project Using MySQL

**Designing • Organizing • Managing • Analyzing Library Data**

---

## 📌 Project Introduction

Managing a library involves more than maintaining a list of books. It requires an organized system to handle authors, members, book availability, borrowing records, and returns.

The **Smart Library Management System** is a MySQL-based relational database project developed to organize and manage these library operations efficiently.

This project focuses on designing a structured database, establishing relationships between tables, maintaining data integrity, and retrieving meaningful information through SQL queries.

It combines fundamental SQL operations with advanced querying techniques across **12 practical SQL tasks**.

---

## 🎯 Project Objectives

The main objectives of this project are:

- To design a structured relational database for library management.
- To maintain information about books, authors, and members.
- To manage book borrowing and returning transactions.
- To establish relationships between database tables.
- To maintain data accuracy using database constraints.
- To retrieve and analyze information using SQL queries.
- To apply advanced SQL concepts to practical database scenarios.

---

## 🗄️ Database Overview

\<pre> Project Name       : Smart Library Management System Database Name      : Smart_Library Database Language  : MySQL Database Type      : Relational Database Total Tables       : 4 Total SQL Tasks    : 12 \</pre>

---

## 🏗️ Database Design

The database consists of four related tables. Each table stores a specific category of information.

### 01. Authors

Stores information about the authors whose books are available in the library.

| Column    | Description                       |
| --------- | --------------------------------- |
| author_id | Unique author identification (PK) |
| name      | Author's name                     |
| email     | Author's email address            |

### 02. Books

Maintains the library's book collection, including publication and availability details.

| Column           | Description                       |
| ---------------- | --------------------------------- |
| book_id          | Unique book identification (PK)   |
| title            | Name of the book                  |
| author_id        | References Authors table (FK)     |
| category         | Book category                     |
| isbn             | Unique book identification number |
| published_date   | Date of publication               |
| price            | Price of the book                 |
| available_copies | Number of available copies        |

### 03. Members

Stores information about people registered with the library.

| Column          | Description                       |
| --------------- | --------------------------------- |
| member_id       | Unique member identification (PK) |
| name            | Member's name                     |
| email           | Member's email address            |
| phone_number    | Contact number                    |
| membership_date | Date of registration              |

### 04. Transactions

Records book borrowing and returning activities performed by library members.

| Column         | Description                            |
| -------------- | -------------------------------------- |
| transaction_id | Unique transaction identification (PK) |
| member_id      | References Members table (FK)          |
| book_id        | References Books table (FK)            |
| borrow_date    | Date the book was borrowed             |
| return_date    | Date the book was returned             |
| fine_amount    | Applicable fine amount                 |

---

## 🔗 Database Relationship Structure

The database follows a relational structure in which primary keys and foreign keys connect the tables.

```text
              AUTHORS
                 |
                 | 1 : MANY
                 |
               BOOKS
                 |
                 | 1 : MANY
                 |
            TRANSACTIONS
                 |
                 | MANY : 1
                 |
              MEMBERS
```

**Relationship Explanation:**

- One author can be associated with multiple books.
- One book can have multiple transaction records.
- One member can perform multiple borrowing transactions.
- The Transactions table connects members with borrowed books.

---

## 💡 SQL Implementation & Practical Tasks

The project demonstrates the following SQL concepts through 12 practical tasks.

| Task | Concepts Implemented                                                                |
| :--: | ----------------------------------------------------------------------------------- |
|  01  | CRUD Operations – INSERT, SELECT, UPDATE, DELETE                                    |
|  02  | SQL Clauses – WHERE, HAVING, LIMIT                                                  |
|  03  | Logical Operators – AND, OR, NOT                                                    |
|  04  | Sorting and Grouping – ORDER BY, GROUP BY                                           |
|  05  | Aggregate Functions – COUNT, SUM, AVG, MIN, MAX                                     |
|  06  | Database Constraints – PRIMARY KEY, FOREIGN KEY, UNIQUE, CHECK                      |
|  07  | Table Joins – INNER JOIN, LEFT JOIN, RIGHT JOIN, FULL OUTER JOIN equivalent         |
|  08  | Subqueries – IN, Nested Queries, NOT EXISTS                                         |
|  09  | Date Functions – YEAR, DATEDIFF, DATE_FORMAT, DATE_ADD, COALESCE, CURDATE, GREATEST |
|  10  | String Functions – UPPER, TRIM, COALESCE, NULLIF                                    |
|  11  | Window Functions – RANK, COUNT, AVG with OVER()                                     |
|  12  | Conditional Logic – CASE Expressions                                                |

---

## 🚀 Key Query Highlights

Some practical database operations demonstrated in this project include:

**1. Book Borrowing Analysis**

Uses aggregate functions to calculate borrowing counts and identify the most borrowed book.

**2. Member Activity Analysis**

Uses `NOT EXISTS` to identify members who have never borrowed a book.

**3. Transaction Analysis**

Uses date functions to calculate delayed return days and handle pending returns.

**4. Ranking and Analytical Calculations**

Uses window functions such as `RANK()` and aggregate functions with `OVER()` to perform calculations across related records.

**5. Conditional Classification**

Uses `CASE` expressions to categorize records based on specified conditions.

---

## 🔐 Data Integrity & Database Constraints

Database constraints are applied to maintain consistency and prevent invalid records.

| Constraint  | Purpose                                        |
| ----------- | ---------------------------------------------- |
| PRIMARY KEY | Uniquely identifies each record                |
| FOREIGN KEY | Establishes relationships between tables       |
| UNIQUE      | Prevents duplicate values                      |
| CHECK       | Validates values based on specified conditions |

These constraints help maintain the reliability of the database.

---

## ⚙️ Important MySQL Concepts

**FULL OUTER JOIN Implementation**

MySQL does not directly support `FULL OUTER JOIN`. Therefore, the project uses `LEFT JOIN`, `RIGHT JOIN`, and `UNION` to achieve equivalent results.

**Late Return Calculation**

Date functions are used to calculate delayed return days based on a 14-day borrowing period.

**NULL Value Handling**

Functions such as `COALESCE()` and `NULLIF()` are used in appropriate queries to handle NULL values.

---

## ▶️ How to Execute the Project

The project SQL script can be executed using MySQL Command Line Client.

1. Open the project folder in Visual Studio Code.
2. Open `library_management.sql`.
3. Copy the complete SQL script.
4. Launch MySQL Command Line Client.
5. Connect to the MySQL server.
6. Execute the SQL script in the MySQL environment.
7. Review the query results displayed in the command line.

The SQL script contains the database setup, table creation, sample data, and practical SQL queries.

---

## 📂 Project Directory

```text
Smart-Library-Management-System/
│
├── library_management.sql
│
├── output.txt
│
└── README.md
```

| File                     | Details                                                                                  |
| ------------------------ | ---------------------------------------------------------------------------------------- |
| `library_management.sql` | Complete SQL script containing database structure, sample records, and practical queries |
| `output.txt`             | Execution results of SQL queries                                                         |
| `README.md`              | Complete project documentation                                                           |

---

## 🛠️ Technologies & Tools

| Technology / Tool         | Usage                                        |
| ------------------------- | -------------------------------------------- |
| MySQL                     | Relational database creation and management  |
| SQL                       | Database operations and query implementation |
| Visual Studio Code        | Writing and editing SQL scripts              |
| MySQL Command Line Client | Executing SQL statements                     |
| Markdown                  | GitHub project documentation                 |

---

## 📚 Learning Outcomes

By developing this project, I gained practical experience in:

- Designing and implementing relational databases.
- Creating tables with appropriate data types and constraints.
- Establishing primary key and foreign key relationships.
- Performing CRUD operations.
- Retrieving and combining data using joins and subqueries.
- Applying aggregate, date, and string functions.
- Understanding and implementing window functions.
- Writing conditional queries using CASE expressions.
- Maintaining database integrity and consistency.

---

## 🏁 Project Conclusion

The **Smart Library Management System** demonstrates the practical application of MySQL in organizing and managing relational data.

Through this project, different SQL concepts have been implemented in a single database environment, starting from basic data operations and progressing towards advanced querying and analytical techniques.

It represents a practical understanding of database design, SQL query development, table relationships, and data management.

---

### **One Database. Four Connected Tables. Twelve Practical SQL Tasks.**

*Built with MySQL to demonstrate the power of relational database management.*

---

## 🙏 Thank You for Visiting!

Thank you for taking the time to explore my project.

### 👩‍💻 Author
**Tanvi Hirapara**

*Created with dedication and a passion for learning SQL.*