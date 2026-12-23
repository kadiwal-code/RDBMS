-- Q30. Extract all orders of Miti.

SELECT O.* FROM Orders O, Salesman S
WHERE O.SNUM = S.SNUM AND S.SNAME = 'MITI';
