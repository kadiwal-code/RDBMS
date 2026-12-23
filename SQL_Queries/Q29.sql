-- Q29. Produce the name and city of all the customers with the same rating as Hardik.

SELECT CNAME, CITY FROM Customer
WHERE RATING = (SELECT RATING FROM Customer WHERE CNAME = 'HARDIK');
