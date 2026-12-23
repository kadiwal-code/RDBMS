-- Q20. Assume each salesperson has a 12% commission. Write a query on the order table that will produce the Order number, salesman no and amount of commission for that order.

SELECT ONUM, SNUM, AMOUNT * 12 / 100 AS COMMISSION_AMOUNT
FROM Orders;
