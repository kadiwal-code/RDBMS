-- Q11. List all customers whose names begins with letter 'A' to 'G'.

SELECT * FROM Customer
WHERE SUBSTR(CNAME, 1, 1) BETWEEN 'A' AND 'G';
