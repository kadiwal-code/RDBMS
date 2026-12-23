-- Q53. Create a view that shows all the number of salesman in each city.

CREATE VIEW SalesmanPerCity AS
SELECT CITY, COUNT(SNUM) AS NO_OF_SALESMAN
FROM Salesman
GROUP BY CITY;
