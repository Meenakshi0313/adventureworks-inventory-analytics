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


<details>
<summary><strong>Page 1: Inventory Valuation & Stock Health (Click to expand)</strong></summary>

<br>

![Inventory Valuation & Stock Health](images/01-inventory-valuation-stock-health.png)

</details>

<details>
<summary><strong>Page 1: Stock Movement, Stagnation & Deficit Risk (Click to expand)</strong></summary>

<br>

![Stock Movement, Stagnation & Deficit Risk](images/02-stock-movement-stagnation-deficit-risk.png)

</details>


---

## Repository Structure

* `data/` — Source/reference data files for the project[cite: 10, 11].
* `images/` — Dashboard preview screenshots (`01-inventory-valuation-stock-health.png` and `02-stock-movement-stagnation-deficit-risk.png`)[cite: 11].
* `sql/` — SQL scripts for auditing source tables first (`01_audit_inventory_views.sql`) and creating Gold-layer inventory views after validation (`02_gold_inventory_views.sql`)[cite: 10].
* `tableau/` — Tableau workbook (`AdventureWorks_Inventory_Analytics`)[cite: 10, 11].

---

## SQL Layer (`sql/`)

The SQL workflow follows a two-step order so source tables are verified for data quality before building analytical views[cite: 10]:

1. **`01_audit_inventory_views.sql`** — Runs pre-build data quality and integrity checks on the source tables before creating views, verifying row counts, null/key relationships, and clean underlying data[cite: 10].
2. **`02_gold_inventory_views.sql`** — Creates or updates the `gold_inventory` views once source table checks pass:
   * `gold_inventory.fact_product_inventory`: Inventory keys, movement date, standardized `decimal(18, 4)` unit cost, `UnitsIn`, `UnitsOut`, `UnitsBalance`, and derived cost/valuation measures (`inventory_value`, `inbound_cost_value`, `outbound_cost_value`).
   * `gold_inventory.dim_products`: Product attributes, pricing/cost fields, reorder and safety stock levels, status, lifecycle dates, and category/subcategory names (`COALESCE` to `'Uncategorized'` when unmapped).
   * `gold_inventory.dim_date`: Calendar and fiscal date attributes (`CalendarYear`, `CalendarQuarter`, `CalendarSemester`, `FiscalYear`, `FiscalQuarter`, `FiscalSemester`, month, day, and week fields).

---

## Dashboard Design & Filter Logic

* **Canvas & Layout:** Fixed `1200 × 900` two-page layout with cross-page navigation buttons (`Inventory & Stock` and `Stock Movement`), consistent number formatting (`$`, compact `K`/`M`, percentages, and whole units), consolidated table rows, and per-cell reference line totals where needed to prevent overlapping labels[cite: 2, 5, 8, 9].
* **Context Filters:** `Calendar Year`, `Category Name`, and `Status` are applied in **Context** so `Top N` / `Bottom N` rankings and `FIXED` calculations evaluate accurately within the selected scope[cite: 7].
* **Page & Sheet Scoping:** Global filters synchronize across views via **Selected Worksheets**, while `Stock Health Label` is scoped to stock movement and risk views on Page 2[cite: 7].

---

## How to Use

1. Run `sql/01_audit_inventory_views.sql` first to audit the source tables and confirm everything is clean before building views[cite: 10].
2. Run `sql/02_gold_inventory_views.sql` to create or refresh the `gold_inventory` views[cite: 10].
3. Open the workbook in `tableau/` (or click the **View Live Interactive Dashboard on Tableau Public** link above) and use the top navigation buttons and filter controls to explore valuation and movement risk[cite: 2, 10, 11, 12].
