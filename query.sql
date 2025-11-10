SELECT productid, product, price, 
(SELECT COUNT(orderid) 

FROM orders)
AS totorder
 
FROM products;