-- Q36. Find all the customers who have greater rating than every customer in 'Rome'.

SELECT * FROM Customer
WHERE RATING > ALL (SELECT RATING FROM Customer WHERE CITY = 'ROME');
