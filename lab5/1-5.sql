USE AdventureWorks2025

SELECT 
    poh.PurchaseOrderID AS PurchaseOrderHeaderID, 
    v.BusinessEntityID AS VendorID, 
    v.[Name], 
    MONTH(poh.OrderDate) AS [Mesec], 
    YEAR(poh.OrderDate) AS [Godina], 
    (pod.OrderQty * pod.UnitPrice) AS Iznos
INTO #JoinedData
FROM Purchasing.PurchaseOrderDetail pod 
JOIN Purchasing.PurchaseOrderHeader poh ON pod.PurchaseOrderID = poh.PurchaseOrderID
JOIN Purchasing.Vendor v ON poh.VendorID = v.BusinessEntityID;

SELECT 
    CASE WHEN GROUPING(VendorID) = 1 THEN 'Site proizvediteli' ELSE CAST(VendorID AS VARCHAR) END AS VendorID,
    CASE WHEN GROUPING([Name]) = 1 THEN 'Site iminja' ELSE [Name] END AS [Name],
    CASE WHEN GROUPING([Mesec]) = 1 THEN 'Site meseci' ELSE CAST([Mesec] AS VARCHAR) END AS [Mesec],
    CASE WHEN GROUPING([Godina]) = 1 THEN 'Site godini' ELSE CAST([Godina] AS VARCHAR) END AS [Godina],
    SUM(Iznos) AS VkupenIznos
FROM #JoinedData
GROUP BY CUBE(VendorID, [Name], [Mesec], [Godina])
ORDER BY GROUPING(VendorID), GROUPING([Name]), GROUPING([Godina]), GROUPING([Mesec]);