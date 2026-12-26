# sql_customer_product_report_analysis-
# 📊 Sales Data Analytics with SQL

![SQL Server](https://img.shields.io/badge/SQL%20Server-2022%2B-CC2927?logo=microsoftsqlserver&logoColor=white)
![Language](https://img.shields.io/badge/Language-T--SQL-blue)
![Focus](https://img.shields.io/badge/Focus-Data%20Analytics-success)

A SQL project that explores sales, product and customer data to answer business questions. It covers trend analysis, performance comparison, segmentation and two reusable report views ready for visualization.

---

## 📌 Table of Contents

- [Data Model](#-data-model)
- [Analyses](#-analyses)
- [Report Views](#-report-views)
- [Business Rules](#-business-rules)
- [SQL Concepts Used](#-sql-concepts-used)
- [Getting Started](#-getting-started)

---

## 🗂 Data Model

The project uses the `DataWarehouseAnalytics` database, with a fact table and two dimension tables in the `gold` schema.

```mermaid
erDiagram
    DIM_CUSTOMERS ||--o{ FACT_SALES : places
    DIM_PRODUCTS  ||--o{ FACT_SALES : "sold in"

    FACT_SALES {
        key order_number
        date order_date
        key customer_key
        key product_key
        number sales_amount
        number quantity
    }
    DIM_CUSTOMERS {
        key customer_key
        string customer_number
        string first_name
        string last_name
        date birthdate
    }
    DIM_PRODUCTS {
        key product_key
        string product_name
        string category
        string subcategory
        number cost
    }
```

---

## 🔍 Analyses

| Analysis | Business question | Script |
|---|---|---|
| **Sales over time** | How do sales, customers and quantity change by year and month? | [`time_date analysis.sql`](time_date%20analysis.sql) |
| **Cumulative analysis** | How do the running total of sales and the running average sale amount grow year by year? | [`cumalative aggregession.sql`](cumalative%20aggregession.sql) |
| **Product performance** | How does each product's yearly sales compare with its own average and the previous year? | [`comparing sales values.sql`](comparing%20sales%20values.sql) |
| **Part-to-whole** | Which categories contribute the most to total sales? | [`whole sales analysis.sql`](whole%20sales%20analysis.sql) |
| **Product segmentation** | How many products fall into each cost range? | [`segments-1.sql`](segments-1.sql) |
| **Customer segmentation** | How many customers are VIP, Regular or New? | [`segments-2.sql`](segments-2.sql) |

---

## 📑 Report Views

### 👤 Customer Report: `gold.final_report`

Script: [`customer report.sql`](customer%20report.sql)

One row per customer, containing:

- **Profile:** customer number, name, age and age group
- **Activity:** total orders, sales, quantity and products purchased
- **Segment:** VIP, Regular or New
- **KPIs:** months since last order, lifespan, average order value and average monthly spend

### 📦 Product Report: `gold.product_report`

Script: [`Product report.sql`](Product%20report.sql)

One row per product, containing:

- **Details:** name, category, subcategory and cost
- **Activity:** total orders, customers, sales and quantity sold
- **Segment:** High-Performer, Mid-Range or Low-Performer
- **KPIs:** recency, lifespan, average selling price, average order revenue and average monthly revenue

---

## 📏 Business Rules

**Customer segments** (lifespan is the number of months between first and last order)

| Segment | Rule |
|---|---|
| VIP | Lifespan of 12+ months and sales above 5,000 |
| Regular | Lifespan of 12+ months and sales of 5,000 or less |
| New | Lifespan under 12 months |

**Product segments**

| Segment | Total sales |
|---|---|
| High-Performer | Above 50,000 |
| Mid-Range | 10,000 to 50,000 |
| Low-Performer | Below 10,000 |

---

## 🛠 SQL Concepts Used

- **CTEs** and subqueries to build queries step by step
- **Window functions:** `SUM() OVER`, `AVG() OVER`, `LAG()`
- **Aggregations:** `SUM`, `COUNT(DISTINCT)`, `AVG`, `MIN`, `MAX`
- **Date functions:** `YEAR`, `MONTH`, `DATETRUNC`, `DATEDIFF`, `GETDATE`
- **Conditional logic** with `CASE`
- **Joins** between fact and dimension tables
- **Views** for reusable reporting

---

## 🚀 Getting Started

### Prerequisites

- SQL Server Management Studio (SSMS)
- The `DataWarehouseAnalytics` database with the `gold` tables loaded

### Run the project

1. Clone this repository.
2. Open the scripts in your SQL editor.
3. Select the database:
   ```sql
   USE DataWarehouseAnalytics;
   ```
4. Run any analysis script.
5. Run the two report scripts once to create the views, then query them:
   ```sql
   SELECT * FROM gold.final_report;
   SELECT * FROM gold.product_report;
   ```

---

⭐ If you found this project useful, consider giving it a star.
