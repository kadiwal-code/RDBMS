-- Q43. Create another table Day totals with two attributes date and total and insert rows into this table from order table.

CREATE TABLE DayTotals AS
SELECT ODATE AS "DATE", SUM(AMOUNT) AS TOTAL
FROM Orders
GROUP BY ODATE;
