-- Q45. Increase the rating of all customers in Rome by 100.

UPDATE Customer SET RATING = RATING + 100
WHERE CITY = 'ROME';
