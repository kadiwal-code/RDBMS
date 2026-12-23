-- Q19. Display the no. of order for each day in the following format. There are "X" (No. of Orders) Orders on "Y" (Date in dd-mon-yy).

SELECT CONCAT('There are ', COUNT(ONUM), ' orders on ',
       DATE_FORMAT(ODATE, '%d-%b-%y')) AS ORDER_COUNT
FROM Orders
GROUP BY ODATE;
