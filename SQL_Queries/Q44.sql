-- Q44. Remove all orders from customer Chandu.

DELETE FROM Orders
WHERE CNUM = (SELECT CNUM FROM Customer WHERE CNAME = 'CHANDU');
