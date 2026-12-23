-- Q24. List all orders by the customers not located in the same city as their salesman.

SELECT O.*
FROM Orders O, Customer C, Salesman S
WHERE O.CNUM = C.CNUM AND C.SNUM = S.SNUM
  AND C.CITY <> S.CITY;
