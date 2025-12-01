# Sales Data Warehouse & Analytics

## Project Overview

This project implements a complete Data Warehouse (OLAP) solution for a retail bike store. It transforms raw transactional data into a Star Schema optimized for high-performance analytics. The goal is to analyze sales trends, product performance, and store efficiency to derive actionable business insights.





## Architecture & Schema
***Design Choice: Star Schema*** <br>
We moved from a normalized relational model to a Star Schema to simplify queries and improve read performance.
- Fact Table: Sales
- Dimension Tables: Date, Product, Customer, Store, Staff
     - Note: The stocks table was excluded as inventory data was outside the scope of sales performance analysis


## Repository Structure
```

sales-data-warehouse/
├── data
│   └── raw
│       ├── brands.csv
│       ├── categories.csv
│       ├── customers.csv
│       ├── order_items.csv
│       ├── orders.csv
│       ├── products.csv
│       ├── staffs.csv
│       ├── stocks.csv
│       └── stores.csv
├── etl
│   ├── data_cleaning.sql
│   ├── load_dim_tables.sql
│   └── load_fact_table.sql
├── notebooks
│   └── analysis.ipynb
├── queries
│   ├── best_product_per_category.sql
│   ├── category_revenue.sql
│   ├── cube_brand_analysis.sql
│   ├── cube_store_analysis.sql
│   ├── discount_effectiveness.sql
│   ├── drill_down.sql
│   ├── olap_rollup.sql
│   ├── revenue_by_state.sql
│   ├── staff_performance.sql
│   └── top_customers.sql
├── README.md
├── results
│   ├── charts
│   │   ├── category_revenue.png
│   │   ├── discount_effectiveness.png
│   │   ├── monthly_sales_trend.png
│   │   └── store_performance.png
│   ├── query_outputs
│   │   ├── best_product_per_category.csv
│   │   ├── category_revenue.csv
│   │   ├── cube_brand_analysis.csv
│   │   ├── cube_store_analysis.csv
│   │   ├── discount_effectiveness.csv
│   │   ├── drill_down.csv
│   │   ├── olap_rollup.csv
│   │   ├── revenue_by_state.csv
│   │   ├── staff_performance.csv
│   │   └── top_customers.csv
│   ├── Report.md
│   └── Report.pdf
└── schema
    ├── create_tables.sql
    └── ER.png

```


## How to Run
1. Setup Environment: Ensure you have Python installed with the required libraries:

```
pip install duckdb pandas matplotlib seaborn
```

2. Execute the Pipeline: Open and run the Jupyter Notebook (`notebooks/analysis.ipynb`). This will:
   - Create the Star Schema in DuckDB
   - Load and transform data from CSVs into the schema
   - Run analytical queries and save results
   - Generate visualizations in the `results/charts/` directory

## Detailed Report
For the detailed report on the design choices, schema, ETL process, and analysis results, please refer to the [Report.md](results/Report.md) file in the `results/` directory.



