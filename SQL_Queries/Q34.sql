-- Q34. Using correlated sub query find the name and number of all customers with rating equal to Maximum for their city.

SELECT CNAME, CNUM, CITY FROM Customer C1
WHERE RATING = (SELECT MAX(RATING) FROM Customer C2
                WHERE C2.CITY = C1.CITY);
