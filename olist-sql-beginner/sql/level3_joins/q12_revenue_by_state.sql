-- Q12 | Revenue by customer state
-- Question : Which states bring the most revenue?
-- Concepts : INNER JOIN (3 tables), SUM, GROUP BY
-- Path     : order_items -> orders -> customers
SELECT c.customer_state,
       ROUND(SUM(oi.price), 2) AS revenue
FROM order_items oi
JOIN orders o    ON oi.order_id = o.order_id
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_state
ORDER BY revenue DESC
LIMIT 10;
