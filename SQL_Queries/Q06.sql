-- Q6. List out names and cities of all salesmen in London with commission above 10%.

SELECT SNAME, CITY FROM Salesman
WHERE CITY = 'LONDON' AND COMMISSION > 10;
