-- Q54. Create a view that shows the average and total orders for each salesmen after his name and number.

CREATE VIEW SalesmanOrderSummary AS
SELECT S.SNUM, S.SNAME, AVG(O.AMOUNT) AS AVG_ORDER,
       SUM(O.AMOUNT) AS TOTAL_ORDERS
FROM Salesman S, Orders O
WHERE S.SNUM = O.SNUM
GROUP BY S.SNUM, S.SNAME;
