USE AdventureWorksDW2025;
GO

-- Check 1: Inspect exact column names, data types, and nullability for Product Inventory star-schema tables
SELECT 
    s.name AS schema_name,
    t.name AS table_name,
    c.column_id,
    c.name AS column_name,
    ty.name AS data_type,
    c.is_nullable
FROM sys.tables t
INNER JOIN sys.schemas s ON t.schema_id = s.schema_id
INNER JOIN sys.columns c ON t.object_id = c.object_id
INNER JOIN sys.types ty ON c.user_type_id = ty.user_type_id
WHERE s.name = 'dbo'
  AND t.name IN (
      'FactProductInventory',
      'DimProduct',
      'DimProductCategory',
      'DimProductSubcategory',
      'DimDate'
  )
ORDER BY t.name, c.column_id;
GO

-- Check 2: Preview sample rows from FactProductInventory to verify structure and values
SELECT TOP 10 *
FROM dbo.FactProductInventory;
GO

-- Check 3: Audit row counts, products, date range, unit balances, and zero/null/negative values
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT ProductKey) AS distinct_products,
    COUNT(DISTINCT DateKey) AS distinct_dates,
    MIN(DateKey) AS min_date_key,
    MAX(DateKey) AS max_date_key,
    SUM(CASE WHEN UnitsBalance IS NULL THEN 1 ELSE 0 END) AS null_balance_rows,
    SUM(CASE WHEN UnitsBalance < 0 THEN 1 ELSE 0 END) AS negative_balance_rows,
    MIN(UnitsBalance) AS min_units_balance,
    MAX(UnitsBalance) AS max_units_balance,
    SUM(CASE WHEN UnitCost IS NULL OR UnitCost <= 0 THEN 1 ELSE 0 END) AS zero_or_null_cost_rows
FROM dbo.FactProductInventory;
GO

-- Check 4: Check for orphan foreign keys in FactProductInventory with no matching product or date record
SELECT
    (SELECT COUNT(*)
     FROM dbo.FactProductInventory f
     LEFT JOIN dbo.DimProduct d ON f.ProductKey = d.ProductKey
     WHERE d.ProductKey IS NULL) AS orphan_inventory_products,
    (SELECT COUNT(*)
     FROM dbo.FactProductInventory f
     LEFT JOIN dbo.DimDate d ON f.DateKey = d.DateKey
     WHERE d.DateKey IS NULL) AS orphan_inventory_dates;
GO
