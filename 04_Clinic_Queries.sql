-- CLINIC SYSTEM QUERIES

-- Q1: Revenue by sales channel
SELECT 
    sales_channel,
    SUM(amount) AS revenue
FROM clinic_sales
WHERE STRFTIME('%Y', datetime) = '2021'
GROUP BY sales_channel;

-- Q2: Top 10 customers
SELECT 
    uid,
    SUM(amount) AS total_spent
FROM clinic_sales
WHERE STRFTIME('%Y', datetime) = '2021'
GROUP BY uid
ORDER BY total_spent DESC
LIMIT 10;

-- Q3: Month-wise revenue, expenses, profit, status
WITH r AS (
    SELECT 
        STRFTIME('%Y-%m', datetime) AS month,
        SUM(amount) AS revenue
    FROM clinic_sales
    WHERE STRFTIME('%Y', datetime) = '2021'
    GROUP BY month
),
e AS (
    SELECT 
        STRFTIME('%Y-%m', datetime) AS month,
        SUM(amount) AS expense
    FROM expenses
    WHERE STRFTIME('%Y', datetime) = '2021'
    GROUP BY month
)
SELECT 
    r.month,
    r.revenue,
    e.expense,
    (r.revenue - e.expense) AS profit,
    CASE WHEN (r.revenue - e.expense) > 0 THEN 'Profitable'
         ELSE 'Not Profitable'
    END AS status
FROM r
JOIN e ON r.month = e.month;

-- Q4: Most profitable clinic per city
WITH profit_table AS (
    SELECT
        c.city,
        cs.cid,
        SUM(cs.amount) 
          - COALESCE((
                SELECT SUM(e.amount)
                FROM expenses e
                WHERE e.cid = cs.cid
                AND STRFTIME('%Y-%m', e.datetime) = STRFTIME('%Y-%m', cs.datetime)
            ), 0) AS profit
    FROM clinic_sales cs
    JOIN clinics c ON cs.cid = c.cid
    WHERE STRFTIME('%Y-%m', cs.datetime) = '2021-09'
    GROUP BY c.city, cs.cid
),
ranked AS (
    SELECT *,
           RANK() OVER (PARTITION BY city ORDER BY profit DESC) AS rk
    FROM profit_table
)
SELECT city, cid, profit
FROM ranked
WHERE rk = 1;

-- Q5: Second least profitable clinic per state
WITH profit_table AS (
    SELECT
        c.state,
        cs.cid,
        SUM(cs.amount)
          - COALESCE((
                SELECT SUM(e.amount)
                FROM expenses e
                WHERE e.cid = cs.cid
                AND STRFTIME('%Y-%m', e.datetime) = STRFTIME('%Y-%m', cs.datetime)
            ), 0) AS profit
    FROM clinic_sales cs
    JOIN clinics c ON cs.cid = c.cid
    WHERE STRFTIME('%Y-%m', cs.datetime) = '2021-09'
    GROUP BY c.state, cs.cid
),
ranked AS (
    SELECT *,
           DENSE_RANK() OVER (PARTITION BY state ORDER BY profit ASC) AS rk
    FROM profit_table
)
SELECT state, cid, profit
FROM ranked
WHERE rk = 2;
