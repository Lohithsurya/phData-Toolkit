SELECT TOP 10
  so.OrderID,
  c.Name,
  DATEADD(day, -7, GETDATE()) AS SevenDaysAgo
FROM dbo.SalesOrder AS so WITH (NOLOCK)
JOIN dbo.Customers AS c
  ON c.CustomerID = so.CustomerID
WHERE so.OrderDate >= DATEADD(day, -7, GETDATE())
ORDER BY so.OrderDate DESC;