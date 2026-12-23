-- Q38. Create a union of two queries that shows the names, cities and ratings of all customers. Those with rating of >= 200 should display 'HIGH RATING' and those with < 200 should display 'LOW RATING'.

SELECT CNAME, CITY, RATING, 'HIGH RATING' AS RATING_TYPE
FROM Customer WHERE RATING >= 200
UNION
SELECT CNAME, CITY, RATING, 'LOW RATING' AS RATING_TYPE
FROM Customer WHERE RATING < 200;
