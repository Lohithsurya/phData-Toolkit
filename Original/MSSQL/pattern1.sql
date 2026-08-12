CREATE TABLE dbo.SalesOrder (
  OrderID      INT IDENTITY(1,1) PRIMARY KEY,
  CustomerID   INT NOT NULL,
  OrderDate    DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),
  TotalAmount  DECIMAL(18,2) NOT NULL CHECK (TotalAmount >= 0),
  Notes        NVARCHAR(4000) NULL
);

CREATE NONCLUSTERED INDEX IX_SalesOrder_Customer
  ON dbo.SalesOrder(CustomerID)
  INCLUDE (OrderDate);