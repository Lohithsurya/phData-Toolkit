SELECT CustomerID, COUNT(*) AS OrderCount
INTO #recent_orders
FROM dbo.SalesOrder
WHERE OrderDate >= DATEADD(day, -30, GETDATE())
GROUP BY CustomerID;

SELECT * FROM #recent_orders;