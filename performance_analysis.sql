-- =============================================
-- W6.4 Performance Analysis - Performance Script
-- Author: David Obot
-- Description: Demonstrates execution plans, missing index recommendations,
--              and performance improvements on SalesOrderHeader_Sample and Product_Sample
-- =============================================

-- =================================================
-- Query 1: SalesOrderHeader_Sample
-- =================================================
-- Step 1: Query on the unindexed column [Comment]
SELECT [SalesOrderID], [OrderDate], [CustomerID], [TotalDue], [Comment]
FROM [dbo].[SalesOrderHeader_Sample]
WHERE [Comment] = 'Quick order';

-- Step 2: Include Actual Execution Plan in SSMS
-- Step 3: Review execution plan for missing index recommendations

-- Step 4: Create missing index (example recommendation)
CREATE NONCLUSTERED INDEX [IX_SalesOrderHeader_Comment]
ON [dbo].[SalesOrderHeader_Sample]([Comment]);

-- Step 5: Re-run the query to see performance improvement
SELECT [SalesOrderID], [OrderDate], [CustomerID], [TotalDue], [Comment]
FROM [dbo].[SalesOrderHeader_Sample]
WHERE [Comment] = 'Quick order';

-- =================================================
-- Query 2: Product_Sample
-- =================================================
-- Step 1: Query on the unindexed column [Color]
SELECT [ProductID], [Name], [ProductNumber], [ListPrice], [Color]
FROM [dbo].[Product_Sample]
WHERE [Color] = 'Black';

-- Step 2: Include Actual Execution Plan in SSMS
-- Step 3: Review execution plan for missing index recommendations

-- Step 4: Create missing index (example recommendation)
CREATE NONCLUSTERED INDEX [IX_Product_Color]
ON [dbo].[Product_Sample]([Color]);

-- Step 5: Re-run the query to see performance improvement
SELECT [ProductID], [Name], [ProductNumber], [ListPrice], [Color]
FROM [dbo].[Product_Sample]
WHERE [Color] = 'Black';

-- =================================================
-- Notes:
-- - Observe Estimated Subtree Cost before and after creating indexes
-- - Use SQL Server Profiler to monitor query performance
-- - Always use brackets for column/table names to avoid invalid name errors
-- =================================================
