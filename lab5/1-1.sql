USE AdventureWorks2025
SELECT 
    PurchaseOrderID, 
    PurchaseOrderDetailID, 
    ProductID,
    SUM(OrderQty * UnitPrice) OVER (PARTITION BY PurchaseOrderID) AS VkupenIznosNaNaracka,
    ROUND(100.0 * (OrderQty * UnitPrice) / SUM(OrderQty * UnitPrice) OVER (PARTITION BY PurchaseOrderID), 2) 
        AS ProcentOdNaracka
FROM Purchasing.PurchaseOrderDetail;