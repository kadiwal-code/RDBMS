-- Q12. List all orders with zero or NULL amount.

SELECT * FROM Orders WHERE AMOUNT = 0 OR AMOUNT IS NULL;
