-- Q52. Create a view that shows all the customers who have the highest ratings.

CREATE VIEW HighestRatings AS
SELECT * FROM Customer
WHERE RATING = (SELECT MAX(RATING) FROM Customer);
