# Retail Sales Data Warehouse & Incremental ETL Pipeline (SSIS)

An end-to-end **Retail Data Warehouse (Star Schema)** and **ETL Pipeline** built with **SQL Server (T-SQL)** and **SQL Server Integration Services (SSIS)**. The solution extracts operational sales data, handles dimension updates using **Slowly Changing Dimensions (SCD)**, and performs **metadata-driven incremental loads** into the central fact table.

---

## Architecture & Data Model

The data warehouse (`sales_dwh`) follows a classic **Star Schema** design optimized for analytical reporting and business intelligence:

* **Fact Table (`dbo.factsales`):** Captures transactional sales metrics including `order_quantity`, `unit_price`, `discount_amount`, `product_cost`, `sales_amount`, and `profit_amount`, linked via surrogate keys.
* **Dimension Tables:**
  * `dbo.dimcustomer`: Stores customer demographics and geographic attributes (`full_name`, `gender`, `yearly_income`, `city`, `country`).
  * `dbo.dimproduct`: Stores product catalog hierarchy (`product_name`, `category_name`, `subcategory_name`, `standard_cost`, `list_price`, `color`).
  * `dbo.dimsalesman`: Stores sales representative profiles, job titles, territories, and quotas.
* **Metadata Control Table (`dbo.meta_control_table`):** Tracks the high-watermark (`last_load_date`) per source table to orchestrate incremental fact loading.

![Data Warehouse Star Schema](docs/screenshots/dwh_schema.png)

---

## ETL Pipeline Workflows (SSIS)

The SSIS solution (`Sales SSIS Project`) is structured into four modular packages separating dimension management from transactional fact loading:

### 1. Dimension Packages (`SCD Type 1 / Changing Attributes`)
Each dimension package extracts source records, applies derived transformations and data type conversions, and uses the **Slowly Changing Dimension (SCD)** transformation to insert new records and update changing attributes via `OLE DB Command`:

* **Customer Dimension (`CustomerDim.dtsx`):** Processes and loads **19,143** customer records.
  ![Customer Dimension Data Flow](docs/screenshots/customer_dim.png)

* **Product Dimension (`ProductDim.dtsx`):** Processes and loads **504** product records with category and pricing attributes.
  ![Product Dimension Data Flow](docs/screenshots/product_dim.png)

* **Salesman Dimension (`SalesMan.dtsx`):** Processes and loads **17** sales representative records and territory assignments.
  ![Salesman Dimension Data Flow](docs/screenshots/salesman_dim.png)

---

### 2. Incremental Fact Package (`SalesFact.dtsx`)
The fact package implements a three-stage **Control Flow** pattern for reliable incremental loading:
1. **`SQL_get_last_load_date`:** Queries `dbo.meta_control_table` to retrieve the previous watermark timestamp.
2. **`Sales_Fact_Table` (Data Flow Task):** Extracts delta records since `last_load_date`, performs surrogate key lookups against `dimcustomer`, `dimproduct`, and `dimsalesman`, applies derived column calculations, and loads records into `dbo.factsales`.
3. **`SQL_update_last_load_date`:** Updates `dbo.meta_control_table` with the latest processed timestamp upon successful load completion.

![Sales Fact Control Flow](docs/screenshots/ctrl_flow_fact.png)

---

## Repository Structure

```text
Retail-Sales-DWH-SSIS/
├── README.md
├── .gitignore
├── sql/
│   ├── 01_create_dwh_tables.sql
│   └── 02_validation_queries.sql
├── ssis/
│   └── Sales_SSIS_Project/
│       ├── CustomerDim.dtsx
│       ├── ProductDim.dtsx
│       ├── SalesMan.dtsx
│       ├── SalesFact.dtsx
│       ├── OLAP Conn.conmgr
│       ├── OLTP Conn.conmgr
│       ├── Project.params
│       ├── Sales SSIS Project.database
│       ├── Sales SSIS Project.dtproj
│       └── Sales SSIS Project.sln
└── docs/
    └── screenshots/
        ├── dwh_schema.png
        ├── ctrl_flow_fact.png
        ├── customer_dim.png
        ├── product_dim.png
        └── salesman_dim.png
