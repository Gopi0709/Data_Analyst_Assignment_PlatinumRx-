-- HOTEL SYSTEM QUERIES

-- Q1: Last booked room per user
SELECT 
    u.user_id,
    (SELECT b.room_no
     FROM bookings b
     WHERE b.user_id = u.user_id
     ORDER BY b.booking_date DESC
     LIMIT 1) AS last_booked_room
FROM users u;

-- Q2: Billing in November 2021
SELECT 
    bc.booking_id,
    SUM(bc.item_quantity * i.item_rate) AS total_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE bc.bill_date BETWEEN '2021-11-01' AND '2021-11-30'
GROUP BY bc.booking_id;

-- Q3: Bills > 1000 in October 2021
SELECT 
    bc.bill_id,
    SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE bc.bill_date BETWEEN '2021-10-01' AND '2021-10-31'
GROUP BY bc.bill_id
HAVING bill_amount > 1000;

-- Q4: Most & least ordered items per month
WITH monthly_qty AS (
    SELECT
        STRFTIME('%Y-%m', bc.bill_date) AS month,
        bc.item_id,
        SUM(bc.item_quantity) AS qty
    FROM booking_commercials bc
    WHERE STRFTIME('%Y', bc.bill_date) = '2021'
    GROUP BY month, item_id
),
ranked AS (
    SELECT 
        month,
        item_id,
        qty,
        RANK() OVER (PARTITION BY month ORDER BY qty DESC) AS most_rk,
        RANK() OVER (PARTITION BY month ORDER BY qty ASC) AS least_rk
    FROM monthly_qty
)
SELECT 
    month, item_id, qty,
    CASE WHEN most_rk = 1 THEN 'Most Ordered' END AS most_flag,
    CASE WHEN least_rk = 1 THEN 'Least Ordered' END AS least_flag
FROM ranked
WHERE most_rk = 1 OR least_rk = 1;

-- Q5: 2nd highest bill per month
WITH bills AS (
    SELECT 
        bc.bill_id,
        u.user_id,
        STRFTIME('%Y-%m', bc.bill_date) AS month,
        SUM(bc.item_quantity * i.item_rate) AS amount
    FROM booking_commercials bc
    JOIN bookings b ON bc.booking_id = b.booking_id
    JOIN users u ON b.user_id = u.user_id
    JOIN items i ON bc.item_id = i.item_id
    WHERE STRFTIME('%Y', bc.bill_date) = '2021'
    GROUP BY bc.bill_id, user_id, month
),
ranked AS (
    SELECT 
        *,
        DENSE_RANK() OVER (PARTITION BY month ORDER BY amount DESC) AS rk
    FROM bills
)
SELECT 
    month,
    user_id,
    bill_id,
    amount
FROM ranked
WHERE rk = 2;
