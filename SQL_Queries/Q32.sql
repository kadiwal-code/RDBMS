-- Q32. List all orders that are greater than the average of April 10, 1999.

SELECT * FROM Orders
WHERE AMOUNT > (SELECT AVG(AMOUNT) FROM Orders
                WHERE ODATE = '1999-04-10');
