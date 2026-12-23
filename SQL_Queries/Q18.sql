-- Q18. Find out the customer in alphabetical order whose name begins with 'G'.

SELECT * FROM Customer WHERE CNAME LIKE 'G%'
ORDER BY CNAME;
