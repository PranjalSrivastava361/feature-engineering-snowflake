--------------------------------------------------
-- CONTEXT
--------------------------------------------------
USE ROLE ACCOUNTADMIN;
USE WAREHOUSE COMPUTE_WH;
USE DATABASE FEATURE_ENG_DB;

--------------------------------------------------
-- RAW DATA
--------------------------------------------------
CREATE SCHEMA IF NOT EXISTS RAW_DATA;

CREATE OR REPLACE TABLE RAW_DATA.ORDERS (
    user_id INT,
    order_id INT,
    amount FLOAT,
    order_date DATE
);

INSERT INTO RAW_DATA.ORDERS VALUES
(1, 101, 500, '2024-01-01'),
(1, 102, 300, '2024-01-05'),
(2, 103, 700, '2024-01-02'),
(2, 104, 200, '2024-01-08'),
(3, 105, 1000, '2024-01-03');

--------------------------------------------------
-- FEATURE ENGINEERING
--------------------------------------------------
CREATE OR REPLACE TABLE RAW_DATA.USER_FEATURES AS
SELECT
    user_id,
    COUNT(order_id) AS total_orders,
    SUM(amount) AS total_spent,
    AVG(amount) AS avg_order_value,
    MAX(order_date) AS last_order_date
FROM RAW_DATA.ORDERS
GROUP BY user_id;

--------------------------------------------------
-- FEATURE STORE
--------------------------------------------------
CREATE SCHEMA IF NOT EXISTS FEATURE_STORE;

CREATE OR REPLACE TABLE FEATURE_STORE.USER_FEATURES_V1 AS
SELECT
    user_id,
    total_orders,
    total_spent,
    avg_order_value,
    last_order_date,
    CURRENT_TIMESTAMP() AS feature_created_at
FROM RAW_DATA.USER_FEATURES;

--------------------------------------------------
-- ML READY DATA
--------------------------------------------------
CREATE SCHEMA IF NOT EXISTS ML;

CREATE OR REPLACE VIEW ML.TRAINING_DATA AS
SELECT
    total_orders,
    avg_order_value,
    total_spent
FROM FEATURE_STORE.USER_FEATURES_V1;
