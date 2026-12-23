-- Q8. List all order for more than Rs. 1000 except the orders of snum 1006 of 10/03/99.

SELECT * FROM Orders
WHERE AMOUNT > 1000
  AND NOT (SNUM = 1006 AND ODATE = DATE '1999-03-10');
