-- =====================================================================
-- Olist Brazilian E-Commerce | Schema (SQLite dialect, PostgreSQL-compatible types noted)
-- Author : Data Analytics Team
-- Purpose: Raw-layer tables mirroring the 9 source CSV files 1:1.
-- =====================================================================

DROP TABLE IF EXISTS customers;
CREATE TABLE customers (
    customer_id              TEXT PRIMARY KEY,   -- key per ORDER (changes every order)
    customer_unique_id       TEXT NOT NULL,      -- key per PERSON (use for repeat analysis)
    customer_zip_code_prefix TEXT,
    customer_city            TEXT,
    customer_state           TEXT
);

DROP TABLE IF EXISTS orders;
CREATE TABLE orders (
    order_id                       TEXT PRIMARY KEY,
    customer_id                    TEXT NOT NULL REFERENCES customers(customer_id),
    order_status                   TEXT,
    order_purchase_timestamp       TEXT,         -- TIMESTAMP in PostgreSQL
    order_approved_at              TEXT,
    order_delivered_carrier_date   TEXT,
    order_delivered_customer_date  TEXT,
    order_estimated_delivery_date  TEXT
);

DROP TABLE IF EXISTS order_items;
CREATE TABLE order_items (
    order_id            TEXT NOT NULL REFERENCES orders(order_id),
    order_item_id       INTEGER NOT NULL,        -- line number within the order
    product_id          TEXT,
    seller_id           TEXT,
    shipping_limit_date TEXT,
    price               REAL,
    freight_value       REAL,
    PRIMARY KEY (order_id, order_item_id)
);

DROP TABLE IF EXISTS order_payments;
CREATE TABLE order_payments (
    order_id             TEXT NOT NULL REFERENCES orders(order_id),
    payment_sequential   INTEGER NOT NULL,
    payment_type         TEXT,
    payment_installments INTEGER,
    payment_value        REAL,
    PRIMARY KEY (order_id, payment_sequential)
);

DROP TABLE IF EXISTS order_reviews;
CREATE TABLE order_reviews (                      -- NOTE: review_id is NOT unique in source
    review_id               TEXT,
    order_id                TEXT REFERENCES orders(order_id),
    review_score            INTEGER,
    review_comment_title    TEXT,
    review_comment_message  TEXT,
    review_creation_date    TEXT,
    review_answer_timestamp TEXT
);

DROP TABLE IF EXISTS products;
CREATE TABLE products (
    product_id                 TEXT PRIMARY KEY,
    product_category_name      TEXT,
    product_name_lenght        INTEGER,          -- (sic) spelling kept from source
    product_description_lenght INTEGER,          -- (sic)
    product_photos_qty         INTEGER,
    product_weight_g           REAL,
    product_length_cm          REAL,
    product_height_cm          REAL,
    product_width_cm           REAL
);

DROP TABLE IF EXISTS sellers;
CREATE TABLE sellers (
    seller_id              TEXT PRIMARY KEY,
    seller_zip_code_prefix TEXT,
    seller_city            TEXT,
    seller_state           TEXT
);

DROP TABLE IF EXISTS product_category_translation;
CREATE TABLE product_category_translation (
    product_category_name         TEXT PRIMARY KEY,
    product_category_name_english TEXT
);

DROP TABLE IF EXISTS geolocation;
CREATE TABLE geolocation (                        -- many rows per zip prefix
    geolocation_zip_code_prefix TEXT,
    geolocation_lat             REAL,
    geolocation_lng             REAL,
    geolocation_city            TEXT,
    geolocation_state           TEXT
);

-- Indexes for join performance
CREATE INDEX IF NOT EXISTS idx_orders_customer   ON orders(customer_id);
CREATE INDEX IF NOT EXISTS idx_orders_status     ON orders(order_status);
CREATE INDEX IF NOT EXISTS idx_items_product     ON order_items(product_id);
CREATE INDEX IF NOT EXISTS idx_items_seller      ON order_items(seller_id);
CREATE INDEX IF NOT EXISTS idx_reviews_order     ON order_reviews(order_id);
CREATE INDEX IF NOT EXISTS idx_customers_unique  ON customers(customer_unique_id);
CREATE INDEX IF NOT EXISTS idx_geo_zip           ON geolocation(geolocation_zip_code_prefix);
