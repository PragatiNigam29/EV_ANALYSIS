CREATE TABLE charging_stations (
    station_id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    operator VARCHAR(100),
    network VARCHAR(100),
    state VARCHAR(100),
    district VARCHAR(100),
    city VARCHAR(100),
    address TEXT,
    postcode VARCHAR(20),
    lat DECIMAL(10,7),
    lng DECIMAL(10,7),
    connectors TEXT,
    max_power_kw DECIMAL(10,2),
    ac_points INT,
    dc_points INT,
    n_points INT,
    
    pricing VARCHAR(100),
    phone VARCHAR(50),
    url TEXT,
    sources TEXT,
    n_sources INT,
    last_updated TIMESTAMP
);
-- Table 2: Raw EV Sales Data

CREATE TABLE ev_sales_raw (
    year TEXT,
    month_name TEXT,
    date TEXT,
    state TEXT,
    vehicle_class TEXT,
    vehicle_category TEXT,
    vehicle_type TEXT,
    ev_sales_quantity TEXT
);


-- Table 3: Cleaned EV Sales Data

CREATE TABLE ev_sales (
    year INTEGER,
    month_name VARCHAR(20),
    sale_date DATE,
    state VARCHAR(100),
    vehicle_class TEXT,
    vehicle_category TEXT,
    vehicle_type TEXT,
    ev_sales_quantity INTEGER
);