-- Q09 | How do customers pay?
-- Question : How many payments and how much money for each payment type?
-- Concepts : GROUP BY, COUNT, SUM
SELECT payment_type,
       COUNT(*)                     AS total_payments,
       ROUND(SUM(payment_value), 2) AS total_value
FROM order_payments
GROUP BY payment_type
ORDER BY total_value DESC;
