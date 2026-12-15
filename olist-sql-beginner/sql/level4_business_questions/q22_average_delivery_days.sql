-- Q22 | Average delivery time
-- Question : On average, how many days does delivery take?
-- Concepts : date maths with JULIANDAY, AVG
-- Tip      : JULIANDAY turns a date into a number, so we can subtract two dates.
SELECT ROUND(AVG(JULIANDAY(order_delivered_customer_date)
               - JULIANDAY(order_purchase_timestamp)), 1) AS avg_days_to_deliver
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL;
