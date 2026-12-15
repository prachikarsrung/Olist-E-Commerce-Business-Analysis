-- Q21 | Price bands
-- Question : How many items are cheap, medium or expensive?
-- Concepts : CASE WHEN to create groups
--   Cheap < 50   |   Medium 50-200   |   Expensive > 200
SELECT CASE WHEN price < 50   THEN '1. Cheap (under 50)'
            WHEN price <= 200 THEN '2. Medium (50-200)'
            ELSE                   '3. Expensive (over 200)' END AS price_band,
       COUNT(*) AS items_sold
FROM order_items
GROUP BY price_band
ORDER BY price_band;
