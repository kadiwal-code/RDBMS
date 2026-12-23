-- Q26. Find all pairs of customers having the same rating without duplication.

SELECT C1.CNAME, C2.CNAME, C1.RATING
FROM Customer C1, Customer C2
WHERE C1.RATING = C2.RATING AND C1.CNUM < C2.CNUM;
