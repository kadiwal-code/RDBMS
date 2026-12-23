-- Q27. List all customers located in cities where salesman Niraj has customers.

SELECT * FROM Customer
WHERE CITY IN (SELECT CITY FROM Customer
               WHERE SNUM = (SELECT SNUM FROM Salesman
                             WHERE SNAME = 'NIRAJ'));
