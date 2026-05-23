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

SELECT * FROM #JoinedData;