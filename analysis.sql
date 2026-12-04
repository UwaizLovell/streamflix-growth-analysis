-- Q1. Count how many users signed up in each month

SELECT
    strftime('%Y-%m', signup_date) AS month,
    COUNT(*) AS signups
FROM users
GROUP BY month
ORDER BY month;


-- Q2. Find the total revenue collected in each month

SELECT
    strftime('%Y-%m', pay_date) AS month,
    SUM(amount) AS monthly_revenue
FROM payments
GROUP BY month
ORDER BY month;


-- Q3. Show each cancelled user's name and days stayed

SELECT
    full_name,
    CAST(julianday(cancel_date) - julianday(signup_date) AS INTEGER) AS days_stayed
FROM users
WHERE cancel_date IS NOT NULL
ORDER BY days_stayed DESC;


-- Q4. Find the average age of users on each plan

SELECT
    plan,
    ROUND(AVG(age), 1) AS average_age
FROM users
GROUP BY plan
ORDER BY plan;