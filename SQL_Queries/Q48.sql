-- Q48. Delete all customers with no current orders.

DELETE FROM Customer
WHERE CNUM NOT IN (SELECT CNUM FROM Orders WHERE CNUM IS NOT NULL);
