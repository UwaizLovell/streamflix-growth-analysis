# StreamFlix Growth Analysis — Project 2

**Programme:** Data Science Practitioner  
**Cohort:** 2026-ds-jan-cohort

## Project Overview

This project analyses StreamFlix subscription, viewing and payment data using SQLite. The aim is to investigate business performance across customer growth, revenue, engagement and retention. The analysis uses SQL techniques including date functions, Common Table Expressions (CTEs), window functions, ranking and cohort analysis.

## Dataset

The database contains four tables:

- `users` — customer details, subscription plans, signup dates and account status.
- `shows` — show titles, genres, ratings and durations.
- `views` — customer viewing activity, watch dates and minutes watched.
- `payments` — subscription payment records and revenue amounts.

## Project Files

- `analysis.sql` — Contains the 20 SQL queries used to investigate the StreamFlix database.
- `FINDINGS.md` — Summarises the results, key insights and business recommendations.
- `PROCESS.md` — Documents the database setup, learning process, challenges and use of AI assistance.
- `README.md` — Provides an overview of the project and instructions for running the analysis.

## How to Run the Project

The project uses SQLite and can be run online using [SQLite Online](https://sqliteonline.com/).

1. Open SQLite Online.
2. Open the supplied `streamflix_v2_setup.sql` setup file and run the entire script.
3. Open `analysis.sql` in the SQL editor.
4. Execute the queries to view the results for each section.

## Headline Findings

- **Revenue growth:** Total revenue across the six-month period reached R10,681, increasing from R447 in January to R2,683 in June.
- **Subscription performance:** Premium subscriptions generated the largest share of revenue, contributing approximately 50.3% of total revenue.
- **Customer retention:** February to May cohorts recorded 75% retention, while January recorded 66.7%. June recorded 100%, although that cohort contained only one user.

## Skills Demonstrated

- SQL querying and aggregation
- Common Table Expressions (CTEs)
- Window functions and `PARTITION BY`
- Ranking with `RANK()`, `ROW_NUMBER()` and `NTILE()`
- Date and time analysis using SQLite functions
- Running totals and month-over-month comparisons
- Cohort and customer retention analysis
- Business reporting and data interpretation

## Tools Used

- SQLite
- SQLite Online
- Visual Studio Code
- Git and GitHub
