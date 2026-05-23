USE AdventureWorks2025

SELECT 
    *,
    ROW_NUMBER() OVER(PARTITION BY EmployeeID, ShipMethodID ORDER BY OrderDate ASC) AS rn,
    RANK() OVER(PARTITION BY EmployeeID, ShipMethodID ORDER BY OrderDate ASC) AS rnk,
    DENSE_RANK() OVER(PARTITION BY EmployeeID, ShipMethodID ORDER BY OrderDate ASC) AS dense_rnk
INTO #SortedOrders
FROM Purchasing.PurchaseOrderHeader;

SELECT 
    EmployeeID, 
    ShipMethodID, 
    VendorID
INTO #LookupOrders
FROM #SortedOrders
WHERE rn = 1;

SELECT 
    poh.PurchaseOrderID,
    poh.RevisionNumber,
    poh.Status,
    poh.EmployeeID,
    lo.VendorID AS PrvVendorID,
    poh.ShipMethodID,
    poh.OrderDate,
    poh.ShipDate,
    poh.SubTotal,
    poh.TaxAmt,
    poh.Freight,
    poh.TotalDue
FROM Purchasing.PurchaseOrderHeader poh
JOIN #LookupOrders lo 
  ON poh.EmployeeID = lo.EmployeeID AND poh.ShipMethodID = lo.ShipMethodID;