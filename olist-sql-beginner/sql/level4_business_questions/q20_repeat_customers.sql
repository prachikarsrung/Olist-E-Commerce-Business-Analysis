-- Q20 | Repeat customers
-- Question : How many customers ordered more than once?
-- Concepts : subquery in FROM, GROUP BY + HAVING
-- Note     : customer_id changes on EVERY order, so we use customer_unique_id
--            to identify the same real person.
SELECT COUNT(*) AS repeat_customers
FROM (
    SELECT c.customer_unique_id
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
    HAVING COUNT(*) > 1
);
