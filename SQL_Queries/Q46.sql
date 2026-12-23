-- Q46. Double the commission of all salesmen of London.

UPDATE Salesman SET COMMISSION = COMMISSION * 2
WHERE CITY = 'LONDON';
