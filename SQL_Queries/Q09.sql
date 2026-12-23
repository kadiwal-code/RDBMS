-- Q9. List all orders taken on 10th March, April and June 1999.

SELECT * FROM Orders
WHERE ODATE IN (DATE '1999-03-10', DATE '1999-04-10', DATE '1999-06-10');
