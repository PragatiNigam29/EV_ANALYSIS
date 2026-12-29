-- =========================================
-- EV MARKET ANALYSIS
-- =========================================

-- 1. Total EV Sales
SELECT SUM(ev_sales_quantity) AS total_ev_sales
FROM ev_sales;


-- 2. Year-wise EV Sales
SELECT year, SUM(ev_sales_quantity) AS total_sales
FROM ev_sales
GROUP BY year
ORDER BY year;


-- 3. State-wise EV Sales
SELECT state, SUM(ev_sales_quantity) AS total_sales
FROM ev_sales
GROUP BY state
ORDER BY total_sales DESC;


-- 4. Vehicle Category-wise Sales
SELECT vehicle_category, SUM(ev_sales_quantity) AS total_sales
FROM ev_sales
GROUP BY vehicle_category
ORDER BY total_sales DESC;


-- 5. Top 10 States by EV Sales
SELECT state, SUM(ev_sales_quantity) AS total_sales
FROM ev_sales
GROUP BY state
ORDER BY total_sales DESC
LIMIT 10;


-- =========================================
-- CHARGING INFRASTRUCTURE ANALYSIS
-- =========================================

-- 6. Total Charging Stations
SELECT COUNT(*) AS total_stations
FROM charging_stations;


-- 7. State-wise Charging Stations
SELECT state, COUNT(*) AS total_stations
FROM charging_stations
GROUP BY state
ORDER BY total_stations DESC;


-- 8. Top Charging Station Operators
SELECT operator, COUNT(*) AS total_stations
FROM charging_stations
WHERE operator IS NOT NULL
GROUP BY operator
ORDER BY total_stations DESC
LIMIT 10;


-- 9. Average Charging Power
SELECT AVG(max_power_kw) AS average_power_kw
FROM charging_stations;


-- 10. Pricing Distribution
SELECT pricing, COUNT(*) AS station_count
FROM charging_stations
GROUP BY pricing
ORDER BY station_count DESC;

-- =========================================
-- CHARGING STATION DATA QUALITY
-- =========================================

-- 11. Missing values in charging station data
SELECT
    COUNT(*) AS total_records,
    COUNT(*) FILTER (WHERE name IS NULL) AS missing_name,
    COUNT(*) FILTER (WHERE operator IS NULL) AS missing_operator,
    COUNT(*) FILTER (WHERE city IS NULL) AS missing_city,
    COUNT(*) FILTER (WHERE state IS NULL) AS missing_state,
    COUNT(*) FILTER (WHERE max_power_kw IS NULL) AS missing_power,
    COUNT(*) FILTER (WHERE connectors IS NULL) AS missing_connectors
FROM charging_stations;


-- 12. Duplicate station names
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT name) AS unique_names
FROM charging_stations;


-- 13. Charging Power Statistics
SELECT
    AVG(max_power_kw) AS average_power,
    MIN(max_power_kw) AS minimum_power,
    MAX(max_power_kw) AS maximum_power
FROM charging_stations;


-- 14. Connector Type Distribution
SELECT
    connectors,
    COUNT(*) AS station_count
FROM charging_stations
WHERE connectors IS NOT NULL
GROUP BY connectors
ORDER BY station_count DESC
LIMIT 10;


-- 15. Pricing Categories
SELECT
    pricing,
    COUNT(*) AS station_count
FROM charging_stations
GROUP BY pricing
ORDER BY station_count DESC;

-- =========================================
-- EV SALES VS CHARGING INFRASTRUCTURE
-- =========================================

SELECT
    ev.state,
    ev.total_ev_sales,
    cs.total_charging_stations
FROM
(
    SELECT
        CASE
            WHEN state = 'Delhi' THEN 'NCT of Delhi'
            WHEN state = 'DNH and DD' THEN 'Dadra and Nagar Haveli and Daman and Diu'
            WHEN state = 'Jammu and Kashmir' THEN 'Jammu & Kashmir'
            WHEN state = 'Arunachal Pradesh' THEN 'Arunanchal Pradesh'
            ELSE state
        END AS state,
        SUM(ev_sales_quantity) AS total_ev_sales
    FROM ev_sales
    GROUP BY 1
) ev
INNER JOIN
(
    SELECT
        CASE
            WHEN state = 'Tamilnadu' THEN 'Tamil Nadu'
            ELSE state
        END AS state,
        COUNT(*) AS total_charging_stations
    FROM charging_stations
    GROUP BY 1
) cs
ON ev.state = cs.state
ORDER BY ev.total_ev_sales DESC;