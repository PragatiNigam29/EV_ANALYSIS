-- Convert raw EV sales data into cleaned EV sales table

INSERT INTO ev_sales (
    year,
    month_name,
    sale_date,
    state,
    vehicle_class,
    vehicle_category,
    vehicle_type,
    ev_sales_quantity
)
SELECT
    year::NUMERIC::INTEGER,
    month_name,
    TO_DATE(date, 'MM/DD/YYYY'),
    TRIM(state),
    vehicle_class,
    vehicle_category,
    vehicle_type,
    ev_sales_quantity::NUMERIC::INTEGER
FROM ev_sales_raw;
-- Verify cleaned EV sales data
SELECT COUNT(*) FROM ev_sales;

-- Check missing values
SELECT
    COUNT(*) AS total_records,
    COUNT(*) FILTER (WHERE state IS NULL) AS missing_state,
    COUNT(*) FILTER (WHERE year IS NULL) AS missing_year,
    COUNT(*) FILTER (WHERE ev_sales_quantity IS NULL) AS missing_sales
FROM ev_sales;

-- Check duplicate records
SELECT
    year, month_name, state,
    vehicle_class, vehicle_category, vehicle_type,
    COUNT(*) AS duplicate_count
FROM ev_sales
GROUP BY
    year, month_name, state,
    vehicle_class, vehicle_category, vehicle_type
HAVING COUNT(*) > 1;