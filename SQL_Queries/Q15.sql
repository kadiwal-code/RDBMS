-- Q15. Count the no. of salesmen currently having orders.

SELECT COUNT(DISTINCT SNUM) AS SALESMEN_WITH_ORDERS FROM Orders;
