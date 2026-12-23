-- Q55. Create a view Show name that shows for each order the order no, amount, salesman name and the customer name.

CREATE VIEW ShowName AS
SELECT O.ONUM, O.AMOUNT, S.SNAME, C.CNAME
FROM Orders O, Salesman S, Customer C
WHERE O.SNUM = S.SNUM AND O.CNUM = C.CNUM;
