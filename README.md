# AdventureWorks Inventory Analytics

An end-to-end inventory analytics project built on **AdventureWorks** inventory and product data using **SQL** (`gold_inventory` views and audit checks) and **Tableau** (a two-page `1200 × 900` executive and operational dashboard)[cite: 2, 11, 12].

🔗 [View Live Interactive Dashboard on Tableau Public](https://public.tableau.com/app/profile/meenakshi.singh1303/viz/AdventureWorks_Inventory_Analytics/InventoryValuationStockHealth)

---

## Project Overview

This project analyzes inventory valuation, stock health, unit movement, stagnation, and safety-stock deficit risk across AdventureWorks product categories, subcategories, and individual SKUs:

* **Page 1 — Inventory Valuation & Stock Health:** Tracks total inventory valuation, units on hand, average unit cost, active/tracked products, year-over-year valuation change, valuation trends over time, category/subcategory mix, top products by inventory value, and a consolidated product valuation table.
* **Page 2 — Stock Movement, Stagnation & Deficit Risk:** Monitors inbound/outbound unit movement, zero-movement days, negative/deficit exposure, net unit flow, movement trends, category deficit comparisons, negative balance/stagnation breakdowns, and an exception & anomaly log table.

---

## Dashboard Previews

### 1. Inventory Valuation & Stock Health

<details>
<summary><strong>Page 1: Inventory Valuation & Stock Health (Click to expand)</strong></summary>

<br>

![Inventory Valuation & Stock Health](images/01-inventory-valuation-stock-health.png)

</details>

<details>
<summary><strong>Page 1: Stock Movement, Stagnation & Deficit Risk (Click to expand)</strong></summary>

<br>

### 2. Stock Movement, Stagnation & Deficit Risk
![Stock Movement, Stagnation & Deficit Risk](images/02-stock-movement-stagnation-deficit-risk.png)

</details>

---

## Repository Structure

* `data/` — Source/reference data files for the project.
* `images/` — Dashboard preview screenshots (`01-inventory-valuation-stock-health.png` and `02-stock-movement-stagnation-deficit-risk.png`).
* `sql/` — SQL scripts for creating Gold-layer inventory views (`02_gold_inventory_views.sql`) and running view/data quality checks (`01_audit_inventory_views.sql`).
* `tableau/` — Tableau workbook (`AdventureWorks_Inventory_Analytics`)[cite: 11, 12].

---

## SQL Layer (`sql/`)

* **`02_gold_inventory_views.sql`** — Creates or updates the `gold_inventory` views:
  * `gold_inventory.fact_product_inventory`: Inventory keys, movement date, standardized `decimal(18, 4)` unit cost, `UnitsIn`, `UnitsOut`, `UnitsBalance`, and derived cost/valuation measures (`inventory_value`, `inbound_cost_value`, `outbound_cost_value`).
  * `gold_inventory.dim_products`: Product attributes, pricing/cost fields, reorder and safety stock levels, status, lifecycle dates, and category/subcategory names (`COALESCE` to `'Uncategorized'` when unmapped).
  * `gold_inventory.dim_date`: Calendar and fiscal date attributes (`CalendarYear`, `CalendarQuarter`, `CalendarSemester`, `FiscalYear`, `FiscalQuarter`, `FiscalSemester`, month, day, and week fields).
* **`01_audit_inventory_views.sql`** — Validation and audit queries to verify row counts, null/key integrity, and view outputs across `gold_inventory`.

---

## Dashboard Design & Filter Logic

* **Canvas & Layout:** Fixed `1200 × 900` two-page layout with cross-page navigation buttons (`Inventory & Stock` and `Stock Movement`), consistent number formatting (`$`, compact `K`/`M`, percentages, and whole units), consolidated table rows, and per-cell reference line totals where needed to prevent overlapping labels[cite: 2].
* **Context Filters:** `Calendar Year`, `Category Name`, and `Status` are applied in **Context** so `Top N` / `Bottom N` rankings and `FIXED` calculations evaluate accurately within the selected scope.
* **Page & Sheet Scoping:** Global filters synchronize across views via **Selected Worksheets**, while `Stock Health Label` is scoped to stock movement and risk views on Page 2.

---

## How to Use

1. Run `sql/02_gold_inventory_views.sql` in your SQL environment to build or refresh the `gold_inventory` views.
2. Run `sql/01_audit_inventory_views.sql` to verify row counts and data quality across the views.
3. Open the workbook in `tableau/` (or click the **View Live Interactive Dashboard on Tableau Public** link above) and use the top navigation buttons and filter controls to explore valuation and movement risk[cite: 11].
