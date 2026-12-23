-- Q47. Delete the salesmen who produce the lowest order for each day.

DELETE FROM Salesman
WHERE SNUM IN (SELECT SNUM FROM Orders O1
               WHERE AMOUNT = (SELECT MIN(AMOUNT) FROM Orders O2
                               WHERE O2.ODATE = O1.ODATE));
