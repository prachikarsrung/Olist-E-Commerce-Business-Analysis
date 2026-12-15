-- Q18 | How many deliveries were late?
-- Question : What share of delivered orders arrived after the promised date?
-- Concepts : CASE WHEN, COUNT, percentage maths
SELECT CASE WHEN order_delivered_customer_date > order_estimated_delivery_date
            THEN 'Late' ELSE 'On time' END AS delivery_result,
       COUNT(*)                            AS orders,
       ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM orders
                                 WHERE order_status = 'delivered'
                                   AND order_delivered_customer_date IS NOT NULL), 1) AS percent
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
GROUP BY delivery_result;
