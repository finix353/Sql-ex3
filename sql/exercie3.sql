-- =====================================================
-- Exercise 3: SQL Fundamentals — Library Checkout System
-- Database system: PostgreSQL
-- =====================================================

-- ======================
-- PART A: DATABASE SETUP
-- ======================

-- A0: Create database
CREATE DATABASE library_db;

-- Connect to library_db before continuing

-- ======================
-- A1: CREATE TABLES
-- ======================

-- books
CREATE TABLE books (
  book_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  title VARCHAR(300) NOT NULL,
  isbn VARCHAR(20) UNIQUE,
  publication_year INTEGER CHECK (publication_year BETWEEN 1000 AND 2100)
);

-- authors
CREATE TABLE authors (
  author_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  full_name VARCHAR(100) NOT NULL
);

-- book_authors
CREATE TABLE book_authors (
  book_id INTEGER NOT NULL REFERENCES books(book_id),
  author_id INTEGER NOT NULL REFERENCES authors(author_id),
  PRIMARY KEY (book_id, author_id)
);

-- members
CREATE TABLE members (
  member_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  full_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) UNIQUE
);

-- loans
CREATE TABLE loans (
  loan_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  book_id INTEGER NOT NULL REFERENCES books(book_id),
  member_id INTEGER NOT NULL REFERENCES members(member_id),
  loan_date DATE NOT NULL,
  due_date DATE NOT NULL,
  return_date DATE
);

-- fines
CREATE TABLE fines (
  fine_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  loan_id INTEGER NOT NULL REFERENCES loans(loan_id),
  amount NUMERIC(6,2) NOT NULL CHECK (amount >= 0),
  paid BOOLEAN NOT NULL DEFAULT FALSE
);

-- ======================
-- A2: INSERT DATA
-- ======================

-- books
INSERT INTO books (title, isbn, publication_year) VALUES
('The Great Novel', '978-0-00-000001-1', 2020),
('Databases 101', '978-0-00-000002-2', 2019),
('Web Development', NULL, 2021),
('Algorithms', '978-0-00-000004-4', 2018);

-- authors
INSERT INTO authors (full_name) VALUES
('Jane Smith'),
('Mika Virtanen'),
('Aino Laine');

-- book_authors
INSERT INTO book_authors (book_id, author_id) VALUES
(1, 1),
(1, 2),
(2, 1),
(2, 2),
(3, 2),
(3, 3),
(4, 3);

-- members
INSERT INTO members (full_name, email) VALUES
('Aino Laine', 'aino@library.fi'),
('Mika Virtanen', 'mika@library.fi'),
('Sara Niemi', NULL),
('Olli Koski', 'olli@gmail.com');

-- loans
INSERT INTO loans (book_id, member_id, loan_date, due_date, return_date) VALUES
(1, 1, '2024-01-01', '2024-01-15', '2024-01-10'),
(2, 1, '2024-02-01', '2024-02-15', NULL),
(1, 2, '2024-01-10', '2024-01-25', '2024-01-20'),
(3, 2, '2024-03-01', '2024-03-15', NULL),
(2, 3, '2024-02-10', '2024-02-24', '2024-02-20'),
(4, 4, '2024-03-10', '2024-03-24', '2024-03-20');

-- fines
INSERT INTO fines (loan_id, amount, paid) VALUES
(1, 2.00, TRUE),
(3, 5.50, FALSE),
(5, 10.00, TRUE),
(6, 3.00, FALSE);

-- ======================
-- A3: VERIFICATION
-- ======================

SELECT * FROM books;
SELECT title, publication_year FROM books;

-- ======================
-- PART B: QUERY PRACTICE
-- ======================

-- B1.1
SELECT * FROM books WHERE publication_year = 2020;

-- B1.2
SELECT * FROM members WHERE email <> 'aino@library.fi';

-- B1.3
SELECT * FROM fines WHERE amount > 5;

-- B1.4
SELECT * FROM loans WHERE book_id = 1 OR book_id = 2;

-- B1.5
SELECT * FROM members WHERE member_id IN (1, 3);

-- B1.6
SELECT * FROM books WHERE publication_year BETWEEN 2018 AND 2020;

-- B1.7
SELECT * FROM members WHERE email LIKE '%@library.fi';

-- B1.8
SELECT * FROM members WHERE email IS NULL;

-- B1.9
SELECT * FROM loans WHERE return_date IS NULL;

-- B2.1
SELECT * FROM books
ORDER BY publication_year DESC, title ASC;

-- B2.2
SELECT * FROM books
ORDER BY publication_year DESC
LIMIT 2;

-- B3.1
SELECT COUNT(*) AS book_count FROM books;

-- B3.2
SELECT COUNT(email) AS members_with_email FROM members;

-- B3.3
SELECT AVG(amount) AS avg_fine_amount FROM fines;

-- B3.4
SELECT SUM(amount) AS total_unpaid_fines
FROM fines
WHERE paid = FALSE;

-- B4.1
SELECT member_id, COUNT(*) AS loan_count
FROM loans
GROUP BY member_id
ORDER BY loan_count DESC;

-- B4.2
SELECT member_id, COUNT(*) AS loan_count
FROM loans
GROUP BY member_id
HAVING COUNT(*) >= 2;

-- B4.3
SELECT author_id, COUNT(*) AS book_count
FROM book_authors
GROUP BY author_id
ORDER BY book_count DESC;

-- B5.1
SELECT COUNT(*) AS total_loans FROM loans;

-- B5.2
SELECT
  l.loan_id,
  m.full_name AS member_name,
  b.title AS book_title,
  l.loan_date,
  l.due_date,
  l.return_date
FROM loans l
JOIN members m ON m.member_id = l.member_id
JOIN books b ON b.book_id = l.book_id
ORDER BY member_name, book_title;

-- B6.1
SELECT
  m.full_name,
  COUNT(*) AS loan_count
FROM loans l
JOIN members m ON m.member_id = l.member_id
GROUP BY m.member_id, m.full_name
HAVING COUNT(*) >= 2
ORDER BY loan_count DESC, m.full_name;
