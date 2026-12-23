-- Q17. Find out each customer's smallest order.

SELECT CNUM, MIN(AMOUNT) AS SMALLEST_ORDER FROM Orders
GROUP BY CNUM;
