-- Q28. List all salesmen who are living in the same city without duplicate rows.

SELECT S1.SNAME, S2.SNAME, S1.CITY
FROM Salesman S1, Salesman S2
WHERE S1.CITY = S2.CITY AND S1.SNUM < S2.SNUM;
