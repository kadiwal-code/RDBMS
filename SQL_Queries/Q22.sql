-- Q22. Show the name of all customers with their salesman's name.

SELECT C.CNAME, S.SNAME
FROM Customer C, Salesman S
WHERE C.SNUM = S.SNUM;
