# Process Journal

## 1. Database Setup and Verification

I used the supplied `streamflix_v2_setup.sql` file to create the Project 2 database in SQLite Online.

The main issue during setup was clearing the previous Project 1 database. The old tables initially proved difficult to delete, so I had to resolve that before setting up the new database.

Once the new setup file was imported, I checked that all four tables had been created and that their row counts matched the project brief:

- `users`: 20 rows
- `shows`: 14 rows
- `views`: 120 rows
- `payments`: 69 rows

After confirming the database was correct, I used SQLite Online to run and test the project queries.

## 2. Most Challenging Concept

The biggest learning curve was understanding window functions, particularly how `PARTITION BY` works.

At first, it was important to understand the difference between grouping rows together with `GROUP BY` and using window functions to calculate values while keeping individual rows visible.

Working through functions such as `RANK()`, `ROW_NUMBER()`, `NTILE()`, `SUM() OVER()` and `LAG()` helped me understand how SQL can compare records, rank results, calculate running totals and identify changes between periods.

Breaking the queries down and looking at the results in SQLite Online helped me understand what each part was doing.

## 3. Problems Encountered and Solutions

The only significant problem I encountered was during the initial database setup, when clearing the previous Project 1 tables did not work as expected.

I resolved this before importing the Project 2 setup file and continued with the new database.

After the database was correctly set up, the SQL queries ran successfully during testing. I did not encounter any further significant errors.

## 4. Use of AI Assistance

I used ChatGPT as a learning and development aid throughout the project. It helped me understand SQL concepts, develop query structures and work through the requirements of the different sections, according to the brief and project requirements.

I ran the queries in SQLite Online, reviewed the returned results, checked them against the project requirements and transferred the tested work into my `analysis.sql` file.