-- Q04 | Most expensive items sold
-- Question : What are the 10 highest priced items?
-- Concepts : ORDER BY ... DESC, LIMIT
SELECT order_id, product_id, price
FROM order_items
ORDER BY price DESC
LIMIT 10;
