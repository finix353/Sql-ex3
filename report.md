# Exercise 3: SQL Fundamentals — Library Checkout System

**Course:** Databases26  
**Exercise:** Exercise 3  
**Database system:** PostgreSQL  

**GitHub Classroom repository:**  
https://classroom.github.com/a/51W19jn_

---

## Student Information

**Student name(s):**
- Tasneem Roza

**Group work:**  
No  


## Description of the Work

In this exercise, a library checkout system database was created using PostgreSQL.  
The database was built from scratch by creating a new database and defining six related tables:

- `books`
- `authors`
- `book_authors`
- `members`
- `loans`
- `fines`

Each table was created using appropriate primary keys, foreign keys, constraints, and identity columns as specified in the instructions.  
After creating the schema, example data was inserted into all tables in the correct dependency order.

Several SQL queries were then written to practice SQL fundamentals, including:

- Filtering data using `WHERE`
- Sorting results using `ORDER BY` and `LIMIT`
- Aggregation using `COUNT`, `AVG`, and `SUM`
- Grouping data using `GROUP BY` and `HAVING`
- Joining multiple tables using `JOIN`
- Using aliases for tables and columns

The results of the queries were verified using the expected outputs provided in the exercise instructions.

---

## Self-check Results

The following validation checks were confirmed:

- B1.1 returns exactly 1 row  
- B1.8 returns exactly 1 row (Sara Niemi)  
- B3.1 returns 4 books  
- B5.1 returns 6 total loans  

The query results matched the expected values based on the inserted example data.

---

## Problems, Issues & Comments

No major technical problems were encountered while completing this exercise.

PostgreSQL identity columns (GENERATED ALWAYS AS IDENTITY) worked as expected.

One minor inconsistency was noticed in the exercise instructions:
- Task **B4.2** mentions “2 rows” in the self-check section but later refers to “exactly 1 row” in the validation section.
- Based on the provided data, the correct result is **2 rows** (members with at least two loans).

---

## Conclusion

This exercise provided practical experience in designing a relational database schema and writing fundamental SQL queries.  
It helped reinforce understanding of table relationships, constraints, joins, aggregation, and query organization using PostgreSQL.
