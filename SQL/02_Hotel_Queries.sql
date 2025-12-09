-- 02_Hotel_Queries.sql
-- 1) Last booked room per user
WITH last_booking AS (
  SELECT user_id, room_no, booking_date,
         ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY booking_date DESC) AS rn
  FROM bookings
)
SELECT user_id, room_no AS last_room_no, booking_date
FROM last_booking WHERE rn = 1;

-- 2) Booking id and total billing for bookings in Nov 2021
SELECT b.booking_id, COALESCE(SUM(bc.item_quantity * i.item_rate),0) AS total_billing
FROM bookings b
LEFT JOIN booking_commercials bc ON bc.booking_id = b.booking_id
LEFT JOIN items i ON i.item_id = bc.item_id
WHERE b.booking_date >= '2021-11-01' AND b.booking_date < '2021-12-01'
GROUP BY b.booking_id;

-- 3) Bills in Oct 2021 with amount > 1000
SELECT bc.bill_id, SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i ON i.item_id = bc.item_id
WHERE bc.bill_date >= '2021-10-01' AND bc.bill_date < '2021-11-01'
GROUP BY bc.bill_id
HAVING SUM(bc.item_quantity * i.item_rate) > 1000;

-- 4) Most and least ordered item per month in 2021
WITH monthly AS (
  SELECT DATE_TRUNC('month', bc.bill_date) AS mon, bc.item_id, i.item_name,
         SUM(bc.item_quantity) AS qty
  FROM booking_commercials bc JOIN items i USING (item_id)
  WHERE bc.bill_date >= '2021-01-01' AND bc.bill_date < '2022-01-01'
  GROUP BY 1,2,3
), ranked AS (
  SELECT mon, item_id, item_name, qty,
         RANK() OVER (PARTITION BY mon ORDER BY qty DESC) AS rk_desc,
         RANK() OVER (PARTITION BY mon ORDER BY qty ASC) AS rk_asc
  FROM monthly
)
SELECT mon, 'most' AS which, item_id, item_name, qty FROM ranked WHERE rk_desc = 1
UNION ALL
SELECT mon, 'least' AS which, item_id, item_name, qty FROM ranked WHERE rk_asc = 1
ORDER BY mon, which;

-- 5) Customers with the second highest bill value each month of 2021
WITH bill_amounts AS (
  SELECT bc.bill_id, DATE_TRUNC('month', bc.bill_date) AS mon,
         b.user_id, SUM(bc.item_quantity * i.item_rate) AS bill_amount
  FROM booking_commercials bc
  JOIN items i ON i.item_id = bc.item_id
  LEFT JOIN bookings b ON b.booking_id = bc.booking_id
  WHERE bc.bill_date >= '2021-01-01' AND bc.bill_date < '2022-01-01'
  GROUP BY 1,2,3
), ranked AS (
  SELECT mon, user_id, bill_id, bill_amount,
         DENSE_RANK() OVER (PARTITION BY mon ORDER BY bill_amount DESC) AS dr
  FROM bill_amounts
)
SELECT mon, bill_id, user_id, bill_amount FROM ranked WHERE dr = 2 ORDER BY mon;
