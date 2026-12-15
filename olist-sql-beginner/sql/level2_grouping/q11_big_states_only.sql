-- Q11 | Only states with more than 5,000 customers
-- Question : Which states have more than 5,000 customers?
-- Concepts : HAVING (filter AFTER grouping; WHERE filters BEFORE grouping)
SELECT customer_state, COUNT(*) AS total_customers
FROM customers
GROUP BY customer_state
HAVING COUNT(*) > 5000
ORDER BY total_customers DESC;
