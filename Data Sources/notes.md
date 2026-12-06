# Data Source Overview (`Retail`)

## Source Database
The operational OLTP data used to populate the **Retail Sales Data Warehouse (`sales_dwh`)** is extracted from Microsoft's official **`AdventureWorks2014`** sample database. 

> **Note:** Due to GitHub file size limits, the raw database backup (`.bak`) is excluded from this repository. You can download the official backup directly from [Microsoft SQL Server Samples on GitHub](https://github.com/Microsoft/sql-server-samples/releases/tag/adventureworks) and restore it locally via SQL Server Management Studio (SSMS).

---

## Source-to-Target Mapping

The ETL pipeline extracts and transforms data from the following OLTP tables into the Star Schema dimensions and fact table:

| Target Table (`sales_dwh`) | Source Tables (`AdventureWorks2014`) | Load Strategy |
| :--- | :--- | :--- |
| **`dbo.dimcustomer`** | `Sales.Customer`, `Person.Person`, `Person.EmailAddress`, `Person.Address`, `Person.StateProvince`, `Person.CountryRegion` | SCD Type 1 (Insert / Update) |
| **`dbo.dimproduct`** | `Production.Product`, `Production.ProductSubcategory`, `Production.ProductCategory` | SCD Type 1 (Insert / Update) |
| **`dbo.dimsalesman`** | `Sales.SalesPerson`, `HumanResources.Employee`, `Person.Person`, `Sales.SalesTerritory` | SCD Type 1 (Insert / Update) |
| **`dbo.factsales`** | `Sales.SalesOrderHeader`, `Sales.SalesOrderDetail` | Incremental Load (`meta_control_table`) |

---

## Setup Instructions
1. Download `AdventureWorks2014.bak` from the [Microsoft SQL Server Samples Releases](https://github.com/Microsoft/sql-server-samples/releases/tag/adventureworks).
2. Open **SSMS**, right-click **Databases** -> **Restore Database...**, and restore `AdventureWorks2014` to your local SQL Server instance.
3. Ensure the `OLTP Conn.conmgr` connection manager in the SSIS project points to `AdventureWorks2014`.
