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

WITH MesecniSum AS (
    SELECT 
        VendorID, 
        [Name], 
        [Mesec], 
        [Godina], 
        SUM(Iznos) AS SumaIznos
    FROM #JoinedData
    GROUP BY VendorID, [Name], [Mesec], [Godina]
)
SELECT 
    *, 
    AVG(SumaIznos) OVER (
        PARTITION BY VendorID, [Name] 
        ORDER BY [Godina], [Mesec] 
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS PodvizenProsek
FROM MesecniSum
ORDER BY VendorID, [Godina], [Mesec];