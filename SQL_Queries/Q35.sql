-- Q35. Find all customers having rating greater than any customer in 'Rome'.

SELECT * FROM Customer
WHERE RATING > ANY (SELECT RATING FROM Customer WHERE CITY = 'ROME');
