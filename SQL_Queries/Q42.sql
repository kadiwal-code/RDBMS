-- Q42. Insert all the rows of salesmen table with city London in the London staff table.

INSERT INTO Londonstaff
SELECT * FROM Salesman WHERE CITY = 'LONDON';
