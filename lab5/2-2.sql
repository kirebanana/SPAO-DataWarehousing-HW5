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

SELECT * FROM #LookupOrders;