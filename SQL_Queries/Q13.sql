-- Q13. Find out the largest orders of salesman 1002 and 1007.

SELECT SNUM, MAX(AMOUNT) AS LARGEST_ORDER FROM Orders
WHERE SNUM IN (1002, 1007)
GROUP BY SNUM;
