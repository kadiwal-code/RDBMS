-- Q7. List all customers excluding those with rating <= 100 or they are located in Rome.

SELECT * FROM Customer
WHERE NOT (RATING <= 100 OR CITY = 'ROME');
