-- Q02 | How big is our business?
-- Question : How many orders, customers, sellers and products are in the data?
-- Concepts : COUNT, subquery inside SELECT, AS (alias)
SELECT
    (SELECT COUNT(*) FROM orders)    AS total_orders,
    (SELECT COUNT(*) FROM customers) AS total_customers,
    (SELECT COUNT(*) FROM sellers)   AS total_sellers,
    (SELECT COUNT(*) FROM products)  AS total_products;
