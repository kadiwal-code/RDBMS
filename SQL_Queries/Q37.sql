-- Q37. Select all customers whose rating doesn't match with any rating customer of 'Surat'.

SELECT * FROM Customer
WHERE RATING NOT IN (SELECT RATING FROM Customer
                     WHERE CITY = 'SURAT' AND RATING IS NOT NULL);
