-- RDBMS Practical (BCA Semester 3)
-- Three sample tables: Salesman, Customer, Orders
-- Note: table name is Orders (ORDER is a reserved word in SQL).

CREATE TABLE Salesman (
    SNUM       INT PRIMARY KEY,
    SNAME      VARCHAR(15) NOT NULL UNIQUE,
    CITY       VARCHAR(15),
    COMMISSION INT NOT NULL
);

CREATE TABLE Customer (
    CNUM   INT PRIMARY KEY,
    CNAME  VARCHAR(15) NOT NULL,
    CITY   VARCHAR(15) NOT NULL,
    RATING INT,
    SNUM   INT,
    FOREIGN KEY (SNUM) REFERENCES Salesman (SNUM)
);

CREATE TABLE Orders (
    ONUM   INT PRIMARY KEY,
    AMOUNT DECIMAL(10,2) NOT NULL,
    ODATE  DATE NOT NULL,
    CNUM   INT,
    SNUM   INT,
    FOREIGN KEY (CNUM) REFERENCES Customer (CNUM),
    FOREIGN KEY (SNUM) REFERENCES Salesman (SNUM)
);

INSERT INTO Salesman VALUES (1001, 'PIYUSH',  'LONDON',    12);
INSERT INTO Salesman VALUES (1002, 'NIRAJ',   'SURAT',     13);
INSERT INTO Salesman VALUES (1003, 'MITI',    'LONDON',    11);
INSERT INTO Salesman VALUES (1004, 'RAJESH',  'BARODA',    15);
INSERT INTO Salesman VALUES (1005, 'ANAND',   'NEW DELHI', 10);
INSERT INTO Salesman VALUES (1006, 'RAM',     'PATAN',     10);
INSERT INTO Salesman VALUES (1007, 'LAXMAN',  'BOMBAY',     9);

INSERT INTO Customer VALUES (2001, 'HARDIK',  'LONDON', 100, 1001);
INSERT INTO Customer VALUES (2002, 'GITA',    'ROME',   200, 1003);
INSERT INTO Customer VALUES (2003, 'LAXIT',   'SURAT',  200, 1002);
INSERT INTO Customer VALUES (2004, 'GOVIND',  'BOMBAY', 300, 1002);
INSERT INTO Customer VALUES (2005, 'CHANDU',  'LONDON', 100, 1001);
INSERT INTO Customer VALUES (2006, 'CHAMPAK', 'SURAT',  300, 1007);
INSERT INTO Customer VALUES (2007, 'PRATIK',  'ROME',   100, 1004);

INSERT INTO Orders VALUES (3001,  18.69, '1999-03-10', 2006, 1007);
INSERT INTO Orders VALUES (3002, 767.19, '1999-03-10', 2001, 1001);
INSERT INTO Orders VALUES (3003, 1900.10, '1999-03-10', 2007, 1004);
INSERT INTO Orders VALUES (3004, 5160.45, '1999-03-10', 2003, 1002);
INSERT INTO Orders VALUES (3005, 1098.25, '1999-04-10', 2006, 1007);
INSERT INTO Orders VALUES (3006, 1713.12, '1999-04-10', 2002, 1003);
INSERT INTO Orders VALUES (3007,   75.75, '1999-05-10', 2004, 1002);
INSERT INTO Orders VALUES (3008, 4723.00, '1999-05-10', 2005, 1001);
INSERT INTO Orders VALUES (3009, 1309.95, '1999-05-10', 2004, 1002);
INSERT INTO Orders VALUES (3010, 9898.87, '1999-06-10', 2001, 1001);

COMMIT;

-- Q1. Produce the order no, amount and date of all orders.

SELECT ONUM, AMOUNT, ODATE FROM Orders;

-- Q2. Give all the information about all the customers with salesman number 1001.

SELECT * FROM Customer WHERE SNUM = 1001;

-- Q3. Display the information in the sequence of city, sname, snum, and Commission.

SELECT CITY, SNAME, SNUM, COMMISSION FROM Salesman;

-- Q4. List of snum of all salesmen with orders in order table without duplicates.

SELECT DISTINCT SNUM FROM Orders;

-- Q5. List of all orders for more than Rs. 1000.

SELECT * FROM Orders WHERE AMOUNT > 1000;

-- Q6. List out names and cities of all salesmen in London with commission above 10%.

SELECT SNAME, CITY FROM Salesman
WHERE CITY = 'LONDON' AND COMMISSION > 10;

-- Q7. List all customers excluding those with rating <= 100 or they are located in Rome.

SELECT * FROM Customer
WHERE NOT (RATING <= 100 OR CITY = 'ROME');

-- Q8. List all order for more than Rs. 1000 except the orders of snum 1006 of 10/03/99.

SELECT * FROM Orders
WHERE AMOUNT > 1000
  AND NOT (SNUM = 1006 AND ODATE = '1999-03-10');

-- Q9. List all orders taken on 10th March, April and June 1999.

SELECT * FROM Orders
WHERE ODATE IN ('1999-03-10', '1999-04-10', '1999-06-10');

-- Q10. List all customers whose names begin with a letter 'C'.

SELECT * FROM Customer WHERE CNAME LIKE 'C%';

-- Q11. List all customers whose names begins with letter 'A' to 'G'.

SELECT * FROM Customer
WHERE SUBSTR(CNAME, 1, 1) BETWEEN 'A' AND 'G';

-- Q12. List all orders with zero or NULL amount.

SELECT * FROM Orders WHERE AMOUNT = 0 OR AMOUNT IS NULL;

-- Q13. Find out the largest orders of salesman 1002 and 1007.

SELECT SNUM, MAX(AMOUNT) AS LARGEST_ORDER FROM Orders
WHERE SNUM IN (1002, 1007)
GROUP BY SNUM;

-- Q14. Calculate the Average and Sum of amount ordered.

SELECT AVG(AMOUNT) AS AVERAGE_AMOUNT, SUM(AMOUNT) AS TOTAL_AMOUNT
FROM Orders;

-- Q15. Count the no. of salesmen currently having orders.

SELECT COUNT(DISTINCT SNUM) AS SALESMEN_WITH_ORDERS FROM Orders;

-- Q16. Find the largest order taken by each salesman on each date.

SELECT SNUM, ODATE, MAX(AMOUNT) AS LARGEST_ORDER FROM Orders
GROUP BY SNUM, ODATE;

-- Q17. Find out each customer's smallest order.

SELECT CNUM, MIN(AMOUNT) AS SMALLEST_ORDER FROM Orders
GROUP BY CNUM;

-- Q18. Find out the customer in alphabetical order whose name begins with 'G'.

SELECT * FROM Customer WHERE CNAME LIKE 'G%'
ORDER BY CNAME;

-- Q19. Display the no. of order for each day in the following format. There are "X" (No. of Orders) Orders on "Y" (Date in dd-mon-yy).

SELECT CONCAT('There are ', COUNT(ONUM), ' orders on ',
       DATE_FORMAT(ODATE, '%d-%b-%y')) AS ORDER_COUNT
FROM Orders
GROUP BY ODATE;

-- Q20. Assume each salesperson has a 12% commission. Write a query on the order table that will produce the Order number, salesman no and amount of commission for that order.

SELECT ONUM, SNUM, AMOUNT * 12 / 100 AS COMMISSION_AMOUNT
FROM Orders;

-- Q21. List all customers in descending order of rating.

SELECT * FROM Customer ORDER BY RATING DESC;

-- Q22. Show the name of all customers with their salesman's name.

SELECT C.CNAME, S.SNAME
FROM Customer C, Salesman S
WHERE C.SNUM = S.SNUM;

-- Q23. List all orders with the names of their customer and salesman.

SELECT O.ONUM, O.AMOUNT, O.ODATE, C.CNAME, S.SNAME
FROM Orders O, Customer C, Salesman S
WHERE O.CNUM = C.CNUM AND O.SNUM = S.SNUM;

-- Q24. List all orders by the customers not located in the same city as their salesman.

SELECT O.*
FROM Orders O, Customer C, Salesman S
WHERE O.CNUM = C.CNUM AND C.SNUM = S.SNUM
  AND C.CITY <> S.CITY;

-- Q25. List all customers serviced by salesman with commission above 12%.

SELECT * FROM Customer
WHERE SNUM IN (SELECT SNUM FROM Salesman WHERE COMMISSION > 12);

-- Q26. Find all pairs of customers having the same rating without duplication.

SELECT C1.CNAME, C2.CNAME, C1.RATING
FROM Customer C1, Customer C2
WHERE C1.RATING = C2.RATING AND C1.CNUM < C2.CNUM;

-- Q27. List all customers located in cities where salesman Niraj has customers.

SELECT * FROM Customer
WHERE CITY IN (SELECT CITY FROM Customer
               WHERE SNUM = (SELECT SNUM FROM Salesman
                             WHERE SNAME = 'NIRAJ'));

-- Q28. List all salesmen who are living in the same city without duplicate rows.

SELECT S1.SNAME, S2.SNAME, S1.CITY
FROM Salesman S1, Salesman S2
WHERE S1.CITY = S2.CITY AND S1.SNUM < S2.SNUM;

-- Q29. Produce the name and city of all the customers with the same rating as Hardik.

SELECT CNAME, CITY FROM Customer
WHERE RATING = (SELECT RATING FROM Customer WHERE CNAME = 'HARDIK');

-- Q30. Extract all orders of Miti.

SELECT O.* FROM Orders O, Salesman S
WHERE O.SNUM = S.SNUM AND S.SNAME = 'MITI';

-- Q31. Find all orders of the salesman who services 'Hardik'.

SELECT * FROM Orders
WHERE SNUM = (SELECT SNUM FROM Customer WHERE CNAME = 'HARDIK');

-- Q32. List all orders that are greater than the average of April 10, 1999.

SELECT * FROM Orders
WHERE AMOUNT > (SELECT AVG(AMOUNT) FROM Orders
                WHERE ODATE = '1999-04-10');

-- Q33. Count the no. of customers with the rating above than the average rating of 'Surat'.

SELECT COUNT(*) AS CUSTOMER_COUNT FROM Customer
WHERE RATING > (SELECT AVG(RATING) FROM Customer WHERE CITY = 'SURAT');

-- Q34. Using correlated sub query find the name and number of all customers with rating equal to Maximum for their city.

SELECT CNAME, CNUM, CITY FROM Customer C1
WHERE RATING = (SELECT MAX(RATING) FROM Customer C2
                WHERE C2.CITY = C1.CITY);

-- Q35. Find all customers having rating greater than any customer in 'Rome'.

SELECT * FROM Customer
WHERE RATING > ANY (SELECT RATING FROM Customer WHERE CITY = 'ROME');

-- Q36. Find all the customers who have greater rating than every customer in 'Rome'.

SELECT * FROM Customer
WHERE RATING > ALL (SELECT RATING FROM Customer WHERE CITY = 'ROME');

-- Q37. Select all customers whose rating doesn't match with any rating customer of 'Surat'.

SELECT * FROM Customer
WHERE RATING NOT IN (SELECT RATING FROM Customer
                     WHERE CITY = 'SURAT' AND RATING IS NOT NULL);

-- Q38. Create a union of two queries that shows the names, cities and ratings of all customers. Those with rating of >= 200 should display 'HIGH RATING' and those with < 200 should display 'LOW RATING'.

SELECT CNAME, CITY, RATING, 'HIGH RATING' AS RATING_TYPE
FROM Customer WHERE RATING >= 200
UNION
SELECT CNAME, CITY, RATING, 'LOW RATING' AS RATING_TYPE
FROM Customer WHERE RATING < 200;

-- Q39. Insert a row into salesmen table with the values snum is 1008, salesman name is Rakesh, City is unknown and commission is 14%.

INSERT INTO Salesman (SNUM, SNAME, CITY, COMMISSION)
VALUES (1008, 'RAKESH', NULL, 14);

-- Q40. Insert a row into customer table with values London, Pratik and 2008 for the columns city, Name and number.

INSERT INTO Customer (CITY, CNAME, CNUM)
VALUES ('LONDON', 'PRATIK', 2008);

-- Q41. Create another table Londonstaff having same structure as salesman table.

CREATE TABLE Londonstaff AS
SELECT * FROM Salesman WHERE 1 = 2;

-- Q42. Insert all the rows of salesmen table with city London in the London staff table.

INSERT INTO Londonstaff
SELECT * FROM Salesman WHERE CITY = 'LONDON';

-- Q43. Create another table Day totals with two attributes date and total and insert rows into this table from order table.

CREATE TABLE DayTotals AS
SELECT ODATE AS "DATE", SUM(AMOUNT) AS TOTAL
FROM Orders
GROUP BY ODATE;

-- Q44. Remove all orders from customer Chandu.

DELETE FROM Orders
WHERE CNUM = (SELECT CNUM FROM Customer WHERE CNAME = 'CHANDU');

-- Q45. Increase the rating of all customers in Rome by 100.

UPDATE Customer SET RATING = RATING + 100
WHERE CITY = 'ROME';

-- Q46. Double the commission of all salesmen of London.

UPDATE Salesman SET COMMISSION = COMMISSION * 2
WHERE CITY = 'LONDON';

-- Q47. Delete the salesmen who produce the lowest order for each day.

DELETE FROM Salesman
WHERE SNUM IN (SELECT SNUM FROM Orders O1
               WHERE AMOUNT = (SELECT MIN(AMOUNT) FROM Orders O2
                               WHERE O2.ODATE = O1.ODATE));

-- Q48. Delete all customers with no current orders.

DELETE FROM Customer
WHERE CNUM NOT IN (SELECT CNUM FROM Orders WHERE CNUM IS NOT NULL);

-- Q49. Write a command to add the item-name column to the order table.

ALTER TABLE Orders ADD ITEM_NAME VARCHAR(15);

-- Q50. Give the commands to create our sample tables (salesmen, customer, orders) with all the necessary constraints like PRIMARY KEY, NOT NULL, UNIQUE, FOREIGN KEY.

CREATE TABLE Salesman (
    SNUM       INT PRIMARY KEY,
    SNAME      VARCHAR(15) NOT NULL UNIQUE,
    CITY       VARCHAR(15),
    COMMISSION INT NOT NULL
);

CREATE TABLE Customer (
    CNUM   INT PRIMARY KEY,
    CNAME  VARCHAR(15) NOT NULL,
    CITY   VARCHAR(15) NOT NULL,
    RATING INT,
    SNUM   INT,
    FOREIGN KEY (SNUM) REFERENCES Salesman (SNUM)
);

CREATE TABLE Orders (
    ONUM   INT PRIMARY KEY,
    AMOUNT DECIMAL(10,2) NOT NULL,
    ODATE  DATE NOT NULL,
    CNUM   INT,
    SNUM   INT,
    FOREIGN KEY (CNUM) REFERENCES Customer (CNUM),
    FOREIGN KEY (SNUM) REFERENCES Salesman (SNUM)
);

-- Q51. Create a view called big orders which stores all orders larger than Rs. 4000.

CREATE VIEW BigOrders AS
SELECT * FROM Orders WHERE AMOUNT > 4000;

-- Q52. Create a view that shows all the customers who have the highest ratings.

CREATE VIEW HighestRatings AS
SELECT * FROM Customer
WHERE RATING = (SELECT MAX(RATING) FROM Customer);

-- Q53. Create a view that shows all the number of salesman in each city.

CREATE VIEW SalesmanPerCity AS
SELECT CITY, COUNT(SNUM) AS NO_OF_SALESMAN
FROM Salesman
GROUP BY CITY;

-- Q54. Create a view that shows the average and total orders for each salesmen after his name and number.

CREATE VIEW SalesmanOrderSummary AS
SELECT S.SNUM, S.SNAME, AVG(O.AMOUNT) AS AVG_ORDER,
       SUM(O.AMOUNT) AS TOTAL_ORDERS
FROM Salesman S, Orders O
WHERE S.SNUM = O.SNUM
GROUP BY S.SNUM, S.SNAME;

-- Q55. Create a view Show name that shows for each order the order no, amount, salesman name and the customer name.

CREATE VIEW ShowName AS
SELECT O.ONUM, O.AMOUNT, S.SNAME, C.CNAME
FROM Orders O, Salesman S, Customer C
WHERE O.SNUM = S.SNUM AND O.CNUM = C.CNUM;

