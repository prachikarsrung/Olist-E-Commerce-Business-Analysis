-- Q08 | Revenue summary
-- Question : What is the total, average, smallest and largest item price?
-- Concepts : SUM, AVG, MIN, MAX, ROUND
SELECT ROUND(SUM(price), 2) AS total_revenue,
       ROUND(AVG(price), 2) AS average_price,
       MIN(price)           AS cheapest_item,
       MAX(price)           AS most_expensive_item
FROM order_items;
