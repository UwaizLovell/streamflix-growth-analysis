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


-- Q5. Find users who watched more than the overall average

WITH watch_time AS (
    SELECT
        user_id,
        SUM(minutes_watched) AS total_minutes
    FROM views
    GROUP BY user_id
)

SELECT
    user_id,
    total_minutes
FROM watch_time
WHERE total_minutes > (
    SELECT AVG(total_minutes)
    FROM watch_time
)
ORDER BY total_minutes DESC;


-- Q6. Find total revenue per plan and its percentage of all revenue

WITH plan_revenue AS (
    SELECT
        u.plan,
        SUM(p.amount) AS total_revenue
    FROM payments p
    JOIN users u ON p.user_id = u.user_id
    GROUP BY u.plan
)

SELECT
    plan,
    total_revenue,
    ROUND(
        100.0 * total_revenue / (SELECT SUM(total_revenue) FROM plan_revenue),
        2
    ) AS revenue_percentage
FROM plan_revenue
ORDER BY total_revenue DESC;


-- Q7. Find shows played more than the average number of plays

WITH plays_per_show AS (
    SELECT
        s.show_id,
        s.title,
        COUNT(v.view_id) AS total_plays
    FROM shows s
    JOIN views v ON s.show_id = v.show_id
    GROUP BY s.show_id, s.title
)

SELECT
    title,
    total_plays
FROM plays_per_show
WHERE total_plays > (
    SELECT AVG(total_plays)
    FROM plays_per_show
)
ORDER BY total_plays DESC;


-- Q8. Find the most engaged user in each country

WITH user_watch_time AS (
    SELECT
        u.user_id,
        u.full_name,
        UPPER(u.country) AS country,
        SUM(v.minutes_watched) AS total_minutes
    FROM users u
    JOIN views v ON u.user_id = v.user_id
    GROUP BY u.user_id, u.full_name, UPPER(u.country)
),

ranked_users AS (
    SELECT
        country,
        full_name,
        total_minutes,
        ROW_NUMBER() OVER (
            PARTITION BY country
            ORDER BY total_minutes DESC
        ) AS rank_num
    FROM user_watch_time
)

SELECT
    country,
    full_name,
    total_minutes
FROM ranked_users
WHERE rank_num = 1
ORDER BY country;


-- Q9. Rank all shows by number of plays

SELECT
    title,
    plays,
    RANK() OVER (ORDER BY plays DESC) AS show_rank
FROM (
    SELECT
        s.title,
        COUNT(v.view_id) AS plays
    FROM shows s
    JOIN views v ON s.show_id = v.show_id
    GROUP BY s.show_id, s.title
)
ORDER BY show_rank;


-- Q10. Find the most-watched show in each genre

WITH ranked_shows AS (
    SELECT
        s.genre,
        s.title,
        COUNT(v.view_id) AS total_plays,
        ROW_NUMBER() OVER (
            PARTITION BY s.genre
            ORDER BY COUNT(v.view_id) DESC
        ) AS row_num
    FROM shows s
    JOIN views v ON s.show_id = v.show_id
    GROUP BY s.show_id, s.genre, s.title
)

SELECT
    genre,
    title,
    total_plays
FROM ranked_shows
WHERE row_num = 1
ORDER BY genre;


-- Q11. Rank users within their plan by total watch time

WITH user_watch_time AS (
    SELECT
        u.user_id,
        u.full_name,
        u.plan,
        SUM(v.minutes_watched) AS total_minutes
    FROM users u
    JOIN views v ON u.user_id = v.user_id
    GROUP BY u.user_id, u.full_name, u.plan
),

ranked_users AS (
    SELECT
        plan,
        full_name,
        total_minutes,
        RANK() OVER (
            PARTITION BY plan
            ORDER BY total_minutes DESC
        ) AS plan_rank
    FROM user_watch_time
)

SELECT
    plan,
    full_name,
    total_minutes,
    plan_rank
FROM ranked_users
ORDER BY plan, plan_rank;


-- Q12. Calculate each show's percentage of all plays

WITH show_plays AS (
    SELECT
        s.title,
        COUNT(v.view_id) AS total_plays
    FROM shows s
    JOIN views v ON s.show_id = v.show_id
    GROUP BY s.show_id, s.title
)

SELECT
    title,
    total_plays,
    ROUND(
        100.0 * total_plays / SUM(total_plays) OVER (),
        2
    ) AS play_percentage
FROM show_plays
ORDER BY total_plays DESC;


-- Q13. Divide users into four engagement quartiles

WITH user_watch_time AS (
    SELECT
        u.user_id,
        u.full_name,
        SUM(v.minutes_watched) AS total_minutes
    FROM users u
    JOIN views v ON u.user_id = v.user_id
    GROUP BY u.user_id, u.full_name
)

SELECT
    full_name,
    total_minutes,
    NTILE(4) OVER (
        ORDER BY total_minutes DESC
    ) AS engagement_quartile
FROM user_watch_time
ORDER BY engagement_quartile, total_minutes DESC;


-- Q14. Calculate monthly revenue and running cumulative revenue

WITH monthly_revenue AS (
    SELECT
        strftime('%Y-%m', pay_date) AS month,
        SUM(amount) AS revenue
    FROM payments
    GROUP BY month
)

SELECT
    month,
    revenue,
    SUM(revenue) OVER (
        ORDER BY month
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS cumulative_revenue
FROM monthly_revenue
ORDER BY month;


-- Q15. Calculate monthly signups and month-over-month change

WITH monthly_signups AS (
    SELECT
        strftime('%Y-%m', signup_date) AS month,
        COUNT(*) AS signups
    FROM users
    GROUP BY month
)

SELECT
    month,
    signups,
    LAG(signups) OVER (ORDER BY month) AS previous_month_signups,
    signups - LAG(signups) OVER (ORDER BY month) AS signup_change
FROM monthly_signups
ORDER BY month;


-- Q16. Calculate monthly revenue and percentage change

WITH monthly_revenue AS (
    SELECT
        strftime('%Y-%m', pay_date) AS month,
        SUM(amount) AS revenue
    FROM payments
    GROUP BY month
)

SELECT
    month,
    revenue,
    LAG(revenue) OVER (ORDER BY month) AS previous_month_revenue,
    ROUND(
        100.0 * (revenue - LAG(revenue) OVER (ORDER BY month))
        / LAG(revenue) OVER (ORDER BY month),
        2
    ) AS revenue_percentage_change
FROM monthly_revenue
ORDER BY month;


-- Q17. Calculate days since the previous viewing session for user 1

SELECT
    watch_date,
    LAG(watch_date) OVER (ORDER BY watch_date) AS previous_watch_date,
    CAST(
        julianday(watch_date) -
        julianday(LAG(watch_date) OVER (ORDER BY watch_date))
        AS INTEGER
    ) AS days_since_previous_view
FROM views
WHERE user_id = 1
ORDER BY watch_date;


-- Q18. Calculate retention percentage for each signup-month cohort

SELECT
    strftime('%Y-%m', signup_date) AS cohort_month,
    COUNT(*) AS total_users,
    SUM(is_active) AS active_users,
    ROUND(
        100.0 * SUM(is_active) / COUNT(*),
        1
    ) AS retention_percentage
FROM users
GROUP BY cohort_month
ORDER BY cohort_month;


-- Q19. Identify signup cohorts with the best and worst retention

SELECT
    strftime('%Y-%m', signup_date) AS cohort_month,
    COUNT(*) AS total_users,
    SUM(is_active) AS active_users,
    ROUND(
        100.0 * SUM(is_active) / COUNT(*),
        1
    ) AS retention_percentage
FROM users
GROUP BY cohort_month
ORDER BY retention_percentage DESC, cohort_month;


-- Q20. Which subscription plan generates the most revenue each month?
-- This helps management identify which subscription tier contributes
-- the most monthly revenue and how plan performance changes over time.

WITH monthly_plan_revenue AS (
    SELECT
        strftime('%Y-%m', p.pay_date) AS month,
        u.plan,
        SUM(p.amount) AS total_revenue
    FROM payments p
    JOIN users u ON p.user_id = u.user_id
    GROUP BY month, u.plan
),

ranked_plans AS (
    SELECT
        month,
        plan,
        total_revenue,
        RANK() OVER (
            PARTITION BY month
            ORDER BY total_revenue DESC
        ) AS revenue_rank
    FROM monthly_plan_revenue
)

SELECT
    month,
    plan,
    total_revenue,
    revenue_rank
FROM ranked_plans
ORDER BY month, revenue_rank, plan;