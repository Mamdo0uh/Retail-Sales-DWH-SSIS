# Retail Sales Data Warehouse & ETL Pipeline (SSIS)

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

## Tech Stack

* **Database Engine:** Microsoft SQL Server
* **Query Language:** T-SQL
* **ETL / Integration:** SQL Server Integration Services (SSIS) / Visual Studio
* **Data Modeling:** Star Schema (Surrogate Keys, SCD, Watermark Incremental Pattern)

---

## How to Run

1. **Database Setup:** Execute the schema creation script in SSMS to create the `sales_dwh` schema, dimension/fact tables, foreign key constraints, and `meta_control_table`.
2. **Configure Connections:** Open `Sales SSIS Project.sln` in Visual Studio and update `OLTP Conn.conmgr` and `OLAP Conn.conmgr` to point to your local SQL Server instance.
3. **Execute Dimension Packages:** Run `CustomerDim.dtsx`, `ProductDim.dtsx`, and `SalesMan.dtsx` first to populate surrogate keys.
4. **Execute Fact Package:** Run `SalesFact.dtsx` to perform the incremental fact load.
5. **Validate Data:** Execute the validation queries script to verify row counts, referential integrity, and watermark updates.

---

## Contact & Connect

Feel free to reach out for collaboration, feedback, or opportunities in **Data Engineering** and **Business Intelligence**:

* **LinkedIn:** [Mohammed Mamdouh](https://www.linkedin.com/in/mohammed-mamdouh-986976224/)
* **Email:** [your.email@example.com](mailto:mamdouhd845@gmail.com)
