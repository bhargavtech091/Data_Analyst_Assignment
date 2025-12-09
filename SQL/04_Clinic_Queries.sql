-- 04_Clinic_Queries.sql
-- 1) Revenue per sales channel for a year (example: 2021)
SELECT sales_channel, SUM(amount) AS revenue
FROM clinic_sales
WHERE datetime >= '2021-01-01' AND datetime < '2022-01-01'
GROUP BY sales_channel ORDER BY revenue DESC;

-- 2) Top 10 customers by spending for 2021
SELECT cs.uid, c.name, SUM(cs.amount) AS total_spent
FROM clinic_sales cs LEFT JOIN customer c ON c.uid = cs.uid
WHERE cs.datetime >= '2021-01-01' AND cs.datetime < '2022-01-01'
GROUP BY cs.uid, c.name ORDER BY total_spent DESC LIMIT 10;

-- 3) Month-wise revenue, expense, profit, status for 2021
WITH rev AS (
  SELECT DATE_TRUNC('month', datetime) AS mon, SUM(amount) AS revenue
  FROM clinic_sales WHERE datetime >= '2021-01-01' AND datetime < '2022-01-01' GROUP BY 1
), exp AS (
  SELECT DATE_TRUNC('month', datetime) AS mon, SUM(amount) AS expense
  FROM expenses WHERE datetime >= '2021-01-01' AND datetime < '2022-01-01' GROUP BY 1
)
SELECT COALESCE(r.mon,e.mon) AS month, COALESCE(r.revenue,0) AS revenue,
       COALESCE(e.expense,0) AS expense,
       COALESCE(r.revenue,0)-COALESCE(e.expense,0) AS profit,
       CASE WHEN COALESCE(r.revenue,0)-COALESCE(e.expense,0) > 0 THEN 'profitable' ELSE 'not-profitable' END AS status
FROM rev r FULL JOIN exp e USING (mon) ORDER BY month;

-- 4) Most profitable clinic per city for a given month (example Sep 2021)
-- 5) Second least profitable clinic per state for a given month
-- (See earlier full queries — adapt period parameters as needed)
