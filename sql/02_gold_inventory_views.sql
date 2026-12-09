-- =====================================================================
-- 1. PRODUCT INVENTORY VIEWS (gold_inventory)
-- =====================================================================

-- Creating fact view: gold_inventory.fact_product_inventory
CREATE OR ALTER VIEW gold_inventory.fact_product_inventory AS
SELECT
    ProductKey,
    DateKey,
    MovementDate AS movement_date,
    CAST(UnitCost AS decimal(18, 4)) AS unit_cost,
    UnitsIn AS units_in,
    UnitsOut AS units_out,
    UnitsBalance AS units_balance,
    CAST(UnitsBalance AS decimal(18, 4)) * CAST(UnitCost AS decimal(18, 4)) AS inventory_value,
    CAST(UnitsIn AS decimal(18, 4)) * CAST(UnitCost AS decimal(18, 4)) AS inbound_cost_value,
    CAST(UnitsOut AS decimal(18, 4)) * CAST(UnitCost AS decimal(18, 4)) AS outbound_cost_value
FROM dbo.FactProductInventory;
GO

-- Creating dim view: gold_inventory.dim_products
CREATE OR ALTER VIEW gold_inventory.dim_products AS
SELECT
    p.ProductKey,
    p.ProductAlternateKey,
    p.EnglishProductName AS product_name,
    p.Color,
    p.Class,
    p.Style,
    p.ProductLine,
    p.Size,
    p.SizeRange,
    p.Weight,
    p.DaysToManufacture,
    CAST(p.StandardCost AS decimal(18, 4)) AS standard_cost,
    CAST(p.ListPrice AS decimal(18, 4)) AS list_price,
    CAST(p.DealerPrice AS decimal(18, 4)) AS dealer_price,
    p.ReorderPoint,
    p.SafetyStockLevel,
    p.FinishedGoodsFlag,
    p.Status,
    p.StartDate,
    p.EndDate,
    COALESCE(pc.EnglishProductCategoryName, 'Uncategorized') AS category_name,
    COALESCE(psc.EnglishProductSubcategoryName, 'Uncategorized') AS subcategory_name
FROM dbo.DimProduct p
LEFT JOIN dbo.DimProductSubcategory psc
    ON p.ProductSubcategoryKey = psc.ProductSubcategoryKey
LEFT JOIN dbo.DimProductCategory pc
    ON psc.ProductCategoryKey = pc.ProductCategoryKey;
GO

-- Creating dim view: gold_inventory.dim_date
CREATE OR ALTER VIEW gold_inventory.dim_date AS
SELECT
    DateKey,
    FullDateAlternateKey AS movement_date,
    CalendarYear,
    CalendarQuarter,
    CalendarSemester,
    FiscalYear,
    FiscalQuarter,
    FiscalSemester,
    MonthNumberOfYear,
    EnglishMonthName AS month_name,
    EnglishDayNameOfWeek AS day_name,
    DayNumberOfWeek,
    DayNumberOfMonth,
    DayNumberOfYear,
    WeekNumberOfYear
FROM dbo.DimDate;
GO
