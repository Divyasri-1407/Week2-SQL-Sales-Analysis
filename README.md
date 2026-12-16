# Week 2 – SQL for Data Analysis

## Project overview
This project analyzes a sample sales dataset using MySQL. The dataset contains **200 sales records** in a single table named `sales`.

The work covers the Week 2 topics: `SELECT`, `WHERE`, `GROUP BY`, `ORDER BY`, aggregate functions (`SUM`, `AVG`, `COUNT`), subqueries, and `CASE` statements. The assignment asks for top-customer and average-order-value analysis.

## Dataset columns
`order_id`, `customer_name`, `order_date`, `category`, `sub_category`, `product_name`, `quantity`, `unit_price`, `total_price`, `region`.

## Files
- `01_create_and_load_sales_table.sql` – creates the database and empty sales table.
- `02_sales_analysis_queries.sql` – analysis queries.

## How to run
1. Run `01_create_sales_table.sql` in MySQL Workbench.
2. Import the supplied `SQL_Sales_Dataset_200_Rows.xlsx` into the `sales` table using MySQL Workbench's **Table Data Import Wizard**. Match each spreadsheet column to the corresponding table column.
3. Confirm the row count is 200.
4. Run `02_sales_analysis_queries.sql`.

**Note:** The setup script drops and recreates the `sales` table. Run it before importing the data, not after, or the imported rows will be removed.

## Analysis results

### Dataset validation
- Total records: **200**
- Total sales revenue: **2,420,107**
- Overall average order value: **12,100.535** (approximately **12,100.54**)

### Top customers by average order value
| Customer | Average order value |
|---|---:|
| Lynn Garrison | 47,940 |
| Debbie Turner | 44,990 |
| Megan Charles | 44,620 |
| Michelle Beltran | 42,471 |
| Rick Sanford | 41,211 |

### Category-wise performance
| Category | Orders | Revenue | Average order value |
|---|---:|---:|---:|
| Furniture | 59 | 714,399 | 12,108.46 |
| Grocery | 49 | 672,147 | 13,717.29 |
| Electronics | 52 | 549,302 | 10,563.50 |
| Clothing | 40 | 484,259 | 12,106.48 |

Furniture generated the highest revenue; Grocery had the highest average order value.

### Region-wise performance
| Region | Orders | Revenue | Average order value |
|---|---:|---:|---:|
| South | 66 | 808,651 | 12,252.29 |
| East | 51 | 619,250 | 12,142.16 |
| West | 43 | 599,367 | 13,938.77 |
| North | 40 | 392,839 | 9,820.98 |

South recorded the highest revenue and order count. West had the highest average order value.

### CASE classification
| Order category | Orders | Revenue | Average order value |
|---|---:|---:|---:|
| High Value | 48 | 1,361,268 | 28,359.75 |
| Medium Value | 39 | 590,263 | 15,134.95 |
| Low Value | 113 | 468,576 | 4,146.69 |

High-value orders contributed the largest revenue.

### Category revenue contribution
| Category | Revenue | Share |
|---|---:|---:|
| Furniture | 714,399 | 29.52% |
| Grocery | 672,147 | 27.77% |
| Electronics | 549,302 | 22.70% |
| Clothing | 484,259 | 20.01% |

Furniture and Grocery together contributed **57.29%** of total revenue.

## JOIN limitation
The supplied dataset contains only one table (`sales`). A meaningful JOIN requires at least two related tables. No second table was supplied, so JOIN analysis was not fabricated or demonstrated.

## Conclusion
The analysis identified Furniture as the highest-revenue category, Grocery as the category with the highest average order value, and South as the highest-revenue region. The project demonstrates aggregation, grouping, sorting, `CASE` classification, and subqueries.
