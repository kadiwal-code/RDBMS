-- Q25. List all customers serviced by salesman with commission above 12%.

SELECT * FROM Customer
WHERE SNUM IN (SELECT SNUM FROM Salesman WHERE COMMISSION > 12);
