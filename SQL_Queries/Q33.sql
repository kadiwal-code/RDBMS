-- Q33. Count the no. of customers with the rating above than the average rating of 'Surat'.

SELECT COUNT(*) AS CUSTOMER_COUNT FROM Customer
WHERE RATING > (SELECT AVG(RATING) FROM Customer WHERE CITY = 'SURAT');
