-- Q10 | Top 10 states by customers
-- Question : Which 10 states have the most customers?
-- Concepts : GROUP BY, COUNT, ORDER BY, LIMIT
SELECT customer_state, COUNT(*) AS total_customers
FROM customers
GROUP BY customer_state
ORDER BY total_customers DESC
LIMIT 10;
