# Disaster-Management-System-DB-Design

Database design and implementation for a **Disaster Management System** built for **CMPE343-DBMS** by a group of 5 using **PostgreSQL (Supabase)**.

## Team Members & Contributions

| Student Name | Student ID | Key Contributions |
| :--- | :--- | :--- |
| Burcu Bahçe | 22315570 | Chen ER Diagram, Relational Model |
| Beyzanur Dinler | 22315531 | DDL / DML Scripts & Screenshots |
| Iliya Ahmadi Poorzadeh | 22407195 | Presentation, Queries 01–05 + Bonus (`JOIN`, `UNION`, `DISTINCT`), GitHub/Supabase Setup |
| Parsa Roustaei | 22401842 | Queries 06–10 (`GROUP BY`, `HAVING`, Numeric & Aggregate Functions) |
| Diyar Ağacanoğlu | 22315044 | Queries 11–15 (Subqueries, Date/String Functions, `CASE`) |

## Database Part (DDL and DML)

Database: **PostgreSQL (Supabase)**

This section covers table creation (DDL), data insertion, update, and delete operations across 8 normalized tables.

### Files & Folders
```text
├── 01_create_tables.sql          # DDL for the 8 tables
├── 02_insert_data.sql            # INSERT statements for all tables
├── 03_update_delete.sql          # DELETE and UPDATE examples
├── 04_corrections_and_alter.sql  # Corrections and schema change (population_affected moved from Location to Disaster_Location)
├── 05_management_queries.sql     # 15 management SQL queries + 1 bonus query
├── screenshots_ddl_dml/          # Screenshots of CREATE, INSERT, SELECT, UPDATE, and DELETE steps
└── Queries_screenshots/
    ├── iliya queries/            # Queries 01–05 + Bonus Query
    ├── parsa queries/            # Queries 06–10
    └── diyar queries/            # Queries 11–15
```

### Run Order
```text
01 -> 02 -> 03 -> 04 -> 05
```

### Tables & Verified Row Counts (Post-DML)
| Table | Rows |
| :--- | :---: |
| `Disaster` | 10 |
| `Location` | 10 |
| `Disaster_Location` | 11 |
| `Shelter` | 8 |
| `Response_Team` | 13 |
| `Victim` | 21 |
| `Resource` | 20 |
| `Resource_Allocation` | 32 |
| **Total** | **125** |

### Notes
- Screenshots `01`–`08` show the initial schema (`Location` still contains `population_affected`).
- Screenshots named `final_*` show the current data after the corrections in `04_corrections_and_alter.sql`.

---

## Management SQL Queries (15 + Bonus)

All query definitions are stored in `05_management_queries.sql`, and execution screenshots are organized by team member under `Queries_screenshots/`.

### Iliya Ahmadi Poorzadeh (`Queries_screenshots/iliya queries/`)
| # | Query Title | Key SQL Features | Rows | Screenshot |
| :---: | :--- | :--- | :---: | :--- |
| 01 | Unsheltered Adult Female Victims | `IS NULL`, `UPPER`, `CONCAT_WS`, `INTERVAL` | 2 | `image_2026-12-13_14-55-18.png` |
| 02 | Disaster Impact & Duration | `INNER JOIN` (`ON` / `USING`), date subtraction | 11 | `image_2026-12-13_14-39-51.png` |
| 03 | Recent Sheltered Victim Check-Ins | 3-table `INNER JOIN`, `INTERVAL`, `LOWER`, `NOT IN`, `NULLS LAST` | 9 | `image_2026-12-13_15-08-21.png` |
| 04 | Aggregated Disaster Summary | `GROUP BY`, `STRING_AGG`, `COUNT`, `SUM`, `ROUND(AVG)` | 10 | `image_2026-12-13_14-32-13.png` |
| 05 | Low-Allocation Open Shelters | Double `RIGHT JOIN`, `COALESCE`, `HAVING`, `INITCAP`, `CONCAT_WS` | 11 | `image_2026-12-13_15-40-22.png` |
| Bonus | High-Risk or Sheltered Cities | `DISTINCT`, `UNION`, `IN` subquery, `ORDER BY` | 7 | `image_8adce4.png` |

### Parsa Roustaei (`Queries_screenshots/parsa queries/`)
| # | Query Title | Key SQL Features | Rows | Screenshot |
| :---: | :--- | :--- | :---: | :--- |
| 06 | Open Shelter Occupancy Rates | `JOIN`, `::numeric` cast, `ROUND` | 5 | `Screenshot 2026-12-14 215459.png` |
| 07 | High-Severity Disaster Locations | 3-table `JOIN`, `WHERE >= 3`, `UPPER`, `CONCAT` | 10 | `Screenshot 2026-12-14 215403.png` |
| 08 | Shelter Resource Allocations | `JOIN`, `IS NOT NULL`, `GROUP BY`, `SUM`, `EXTRACT(YEAR FROM MAX)` | 14 | `Screenshot 2026-12-14 215718.png` |
| 09 | Response Staffing by Disaster | `JOIN`, `GROUP BY`, `HAVING >= 20`, `COUNT`, `SUM`, `ROUND(AVG)` | 8 | `Screenshot 2026-12-14 215630.png` |
| 10 | Victims & Injuries per Shelter | `LEFT JOIN`, `GROUP BY`, conditional `COUNT(CASE WHEN ...)` | 8 | `Screenshot 2026-12-14 215541.png` |

### Diyar Ağacanoğlu (`Queries_screenshots/diyar queries/`)
| # | Query Title | Key SQL Features | Rows | Screenshot |
| :---: | :--- | :--- | :---: | :--- |
| 11 | Average Victim Age by Gender | `WHERE IS NOT NULL`, `AGE`, `EXTRACT`, `ROUND(AVG)` | 2 | `IMG-20261213-WA0017.jpg` |
| 12 | Disaster Impact by City | `JOIN`, `COUNT(DISTINCT ...)`, `SUM`, `GROUP BY` | 10 | `IMG-20261213-WA0018.jpg` |
| 13 | Victim Age Group Breakdown | `CASE WHEN`, `AGE`, `EXTRACT`, `GROUP BY` | 3 | `IMG-20261213-WA0016.jpg` |
| 14 | Above-Average Affected Areas | Scalar subquery (`AVG`), `WHERE >` | 4 | `IMG-20261215-WA0000.jpg` |
| 15 | Shelter Capacity Classification | `NULLIF`, `ROUND`, `LOWER(TRIM)`, multi-branch `CASE`, `NULLS LAST` | 8 | `IMG-20261215-WA0001.jpg` |

### Minor Query Notes
- **Query 03:** Filters `lower(v.last_name) NOT IN ('zeynep', 'oğuz')`, matching the submitted screenshot; change to `v.first_name` to exclude those two first names.
- **Query 05:** Column alias is spelled `"resouce_name"` to match the screenshot.
- **Query 13:** Category label `'elderly'` is lowercase to match the screenshot.
