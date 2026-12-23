-- Q31. Find all orders of the salesman who services 'Hardik'.

SELECT * FROM Orders
WHERE SNUM = (SELECT SNUM FROM Customer WHERE CNAME = 'HARDIK');
