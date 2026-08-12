MERGE dbo.Customers AS target
USING @Upserts AS source
ON target.CustomerID = source.CustomerID
WHEN MATCHED THEN
  UPDATE SET target.Email = source.Email
WHEN NOT MATCHED BY TARGET THEN
  INSERT (CustomerID, Email)
  VALUES (source.CustomerID, source.Email)
WHEN NOT MATCHED BY SOURCE THEN
  DELETE;