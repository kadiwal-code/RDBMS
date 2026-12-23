-- Q16. Find the largest order taken by each salesman on each date.

SELECT SNUM, ODATE, MAX(AMOUNT) AS LARGEST_ORDER FROM Orders
GROUP BY SNUM, ODATE;
