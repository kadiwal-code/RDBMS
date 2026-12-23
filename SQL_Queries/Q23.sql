-- Q23. List all orders with the names of their customer and salesman.

SELECT O.ONUM, O.AMOUNT, O.ODATE, C.CNAME, S.SNAME
FROM Orders O, Customer C, Salesman S
WHERE O.CNUM = C.CNUM AND O.SNUM = S.SNUM;
