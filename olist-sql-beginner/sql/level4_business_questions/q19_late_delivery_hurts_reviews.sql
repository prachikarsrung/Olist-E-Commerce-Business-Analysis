-- Q19 | Does late delivery hurt reviews?   (KEY BUSINESS INSIGHT)
-- Question : Is the average review score lower when delivery is late?
-- Concepts : JOIN, CASE WHEN, AVG, GROUP BY
SELECT CASE WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date
            THEN 'Late' ELSE 'On time' END AS delivery_result,
       COUNT(*)                            AS reviews,
       ROUND(AVG(r.review_score), 2)       AS avg_review_score
FROM orders o
JOIN order_reviews r ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY delivery_result;
