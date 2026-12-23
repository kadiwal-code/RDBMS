-- Q51. Create a view called big orders which stores all orders larger than Rs. 4000.

CREATE VIEW BigOrders AS
SELECT * FROM Orders WHERE AMOUNT > 4000;
