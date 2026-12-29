# EV_ANALYSIS
# EV Market & Charging Infrastructure Analysis in India

## Project Overview

This project analyzes India's Electric Vehicle (EV) market and charging infrastructure using PostgreSQL, Python, Pandas, NumPy, and Matplotlib.

The objective is to understand EV sales trends, identify leading states and vehicle categories, explore charging infrastructure distribution, and investigate the relationship between EV adoption and charging station availability.

## Tech Stack

- **Database:** PostgreSQL
- **Programming Language:** Python
- **Libraries:** Pandas, NumPy, Matplotlib
- **Environment:** Jupyter Notebook

## Datasets

The project uses two datasets:

1. **EV Sales Dataset**
   - 96,845 records
   - Contains year, month, state, vehicle category, vehicle type, and EV sales quantity.
   - Covers 2014 to January 2024.

2. **EV Charging Stations Dataset**
   - 30,601 records
   - Contains station name, operator, state, location, connectors, charging power, pricing, and access information.

## Project Workflow

### 1. Data Import and Database Preparation
- Imported CSV datasets into PostgreSQL.
- Created raw and cleaned EV sales tables.
- Converted date, year, and sales quantity columns into appropriate data types.

### 2. SQL Analysis
- Checked missing values and duplicate records.
- Analyzed state-wise EV sales.
- Identified leading charging station operators.
- Compared EV sales and charging infrastructure across states.
- Standardized inconsistent state names for comparison.

### 3. Python Data Analysis
- Connected PostgreSQL with Python using SQLAlchemy.
- Loaded datasets using Pandas.
- Inspected data types, missing values, and duplicates.
- Performed aggregations and exploratory data analysis.
- Created visualizations using Matplotlib.

## Key Findings

- Uttar Pradesh recorded the highest EV sales with 732,074 units.
- Maharashtra had the highest number of listed charging station records with 4,034.
- ChargeZone had the highest operator count with 8,019 records.
- CCS2@30kW was the most frequently listed connector configuration.
- Per kWh was the most common specified pricing category.
- Approximately 56.65% of charging station records had missing pricing information.
- The correlation between state-wise EV sales and charging station records was approximately 0.737.

## Visualizations

The project includes visualizations for:

- Year-wise EV sales trends.
- EV sales by vehicle category.
- State-wise charging station distribution.
- Top charging station operators.
- Charging power distribution.
- Charging station pricing categories.
- Connector configurations.
- EV sales versus charging station records by state.

## Limitations

- The EV sales dataset contains data only through January 2024.
- Several charging station attributes have missing values.
- The access column contains inconsistent formatting and was not used for detailed analysis.
- Charging station records do not necessarily represent verified operational stations.
- Correlation indicates association, not causation.

## Conclusion

This analysis highlights the differences in EV adoption and charging infrastructure distribution across Indian states.

The findings show a positive relationship between EV sales and charging station records, while also identifying states where the two distributions differ.

The project demonstrates practical skills in SQL, PostgreSQL, Python, data cleaning, exploratory data analysis, aggregation, and data visualization.

## Future Improvements

- Incorporate updated EV sales and charging infrastructure datasets.
- Improve data quality and standardization.
- Explore geographical patterns in charging infrastructure.
- Build additional interactive analytical dashboards.

---

**Developed using PostgreSQL, Python, Pandas, NumPy, and Matplotlib.**
