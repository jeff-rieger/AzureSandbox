SELECT 
p.Name AS ProductName, 
pc.Name AS ProductCategoryName,
sum(sod.OrderQty) AS sum_OrderQty,
sum(p.ListPrice * sod.OrderQty) AS ListPrice_OrderQty,
sum(p.StandardCost * sod.OrderQty) as StandardCost_OrderQty,
sum(sod.UnitPrice * sod.OrderQty) as LineTotalCheck,
sum(sod.LineTotal) as sum_LineTotal,
sum(sod.UnitPriceDiscount) as sum_UnitPriceDiscount,
sum(sod.UnitPriceDiscount * sod.OrderQty) as UnitPriceDiscountCheck
FROM
SalesLT.SalesOrderDetail AS sod 
INNER JOIN  SalesLT.Product AS p
    ON p.ProductID = sod.ProductID
LEFT JOIN SalesLT.ProductCategory AS pc 
    ON p.ProductCategoryID = pc.ProductCategoryID
GROUP BY 
    p.Name,
    pc.Name
HAVING SUM(sod.OrderQty) > 10
ORDER BY sum_LineTotal DESC 


;


select top 100 * from SalesLt.SalesOrderDetail
where ProductID = 905
;

WITH zero_order_products AS (
SELECT p.ProductID FROM SalesLT.Product AS p  
EXCEPT 
SELECT sod.ProductID FROM SalesLT.SalesOrderDetail sod 
)
SELECT 
    zop.ProductID,
    p.ProductNumber,
    p.Name,
    p.ListPrice,
    p.DiscontinuedDate,
    p.SellStartDate,
    p.SellEndDate
FROM zero_order_products AS zop
INNER JOIN SalesLT.Product AS p 
    ON p.ProductID = zop.ProductID;