# Data Dictionary (plain English)

| Table | One row is... | Rows | Important columns |
|---|---|---|---|
| customers | one customer per order | 99,441 | `customer_id` (changes every order), `customer_unique_id` (the real person), `customer_state` |
| orders | one order | 99,441 | `order_id`, `order_status`, `order_purchase_timestamp`, `order_delivered_customer_date`, `order_estimated_delivery_date` |
| order_items | one product line in an order | 112,650 | `order_id`, `product_id`, `seller_id`, `price`, `freight_value` |
| order_payments | one payment on an order | 103,886 | `payment_type`, `payment_value`, `payment_installments` |
| order_reviews | one customer review | 99,224 | `review_score` (1 to 5), `order_id` |
| products | one product | 32,951 | `product_id`, `product_category_name` |
| sellers | one seller | 3,095 | `seller_id`, `seller_city`, `seller_state` |
| product_category_translation | one category name | 71 | Portuguese name and English name |
| geolocation | one map point | 1,000,163 | zip code, latitude, longitude (not used in this project) |

## How the tables connect
```
customers --- orders --- order_items --- products --- product_category_translation
                |             `--------- sellers
                |--- order_payments
                `--- order_reviews
```
Join keys: `customer_id`, `order_id`, `product_id`, `seller_id`, `product_category_name`.

## Things to watch out for
- `customer_id` is new for every order. To count real people use `customer_unique_id`.
- Only orders with `order_status = 'delivered'` are counted as finished sales.
- A few orders have more than one review, so review counts can be slightly higher than order counts.
- Column names `product_name_lenght` and `product_description_lenght` are misspelt in the original data.
