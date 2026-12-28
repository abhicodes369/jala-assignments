-- SQL queries assignment (SQL Server)
-- Creates its own practice database, loads the sample data and runs all 89 queries.
IF DB_ID('SQLAssignment') IS NULL CREATE DATABASE SQLAssignment;
GO
USE SQLAssignment;
GO
IF DB_NAME() = 'SQLAssignment' AND OBJECT_ID('orders') IS NOT NULL DROP TABLE orders;
IF DB_NAME() = 'SQLAssignment' AND OBJECT_ID('cust') IS NOT NULL DROP TABLE cust;
IF DB_NAME() = 'SQLAssignment' AND OBJECT_ID('salespeople') IS NOT NULL DROP TABLE salespeople;
GO
CREATE TABLE salespeople (
    snum  int PRIMARY KEY,
    sname varchar(20) NOT NULL,
    city  varchar(20),
    comm  decimal(4,2)
);
CREATE TABLE cust (
    cnum   int PRIMARY KEY,
    cname  varchar(20) NOT NULL,
    city   varchar(20),
    rating int,
    snum   int REFERENCES salespeople(snum)
);
-- No foreign key on cnum: orders 3001 and 3006 use customer 2008, who is not in the CUST data
CREATE TABLE orders (
    onum  int PRIMARY KEY,
    amt   decimal(10,2),
    odate date,
    cnum  int,
    snum  int REFERENCES salespeople(snum)
);
GO
INSERT INTO salespeople (snum, sname, city, comm) VALUES
(1001, 'Peel', 'London', 0.12),
(1002, 'Serres', 'San Jose', 0.13),
(1004, 'Motika', 'London', 0.11),
(1007, 'Rafkin', 'Barcelona', 0.15),
(1003, 'Axelrod', 'New york', 0.10);
INSERT INTO cust (cnum, cname, city, rating, snum) VALUES
(2001, 'Hoffman', 'London', 100, 1001),
(2002, 'Giovanne', 'Rome', 200, 1003),
(2003, 'Liu', 'San Jose', 300, 1002),
(2004, 'Grass', 'Brelin', 100, 1002),
(2006, 'Clemens', 'London', 300, 1007),
(2007, 'Pereira', 'Rome', 100, 1004);
INSERT INTO orders (onum, amt, odate, cnum, snum) VALUES
(3001, 18.69, '1994-10-03', 2008, 1007),
(3003, 767.19, '1994-10-03', 2001, 1001),
(3002, 1900.10, '1994-10-03', 2007, 1004),
(3005, 5160.45, '1994-10-03', 2003, 1002),
(3006, 1098.16, '1994-10-04', 2008, 1007),
(3009, 1713.23, '1994-10-04', 2002, 1003),
(3007, 75.75, '1994-10-05', 2004, 1002),
(3008, 4723.00, '1994-10-05', 2006, 1001),
(3010, 1309.95, '1994-10-06', 2004, 1002),
(3011, 9891.88, '1994-10-06', 2006, 1001);
GO

-- 1. Display snum,sname,city and comm of all salespeople.
PRINT 'Query 1';
SELECT snum, sname, city, comm
FROM salespeople;
GO

-- 2. Display all snum without duplicates from all orders.
PRINT 'Query 2';
SELECT DISTINCT snum
FROM orders;
GO

-- 3. Display names and commissions of all salespeople in london.
PRINT 'Query 3';
SELECT sname, comm
FROM salespeople
WHERE city = 'London';
GO

-- 4. All customers with rating of 100.
PRINT 'Query 4';
SELECT *
FROM cust
WHERE rating = 100;
GO

-- 5. Produce orderno, amount and date form all rows in the order table.
PRINT 'Query 5';
SELECT onum, amt, odate
FROM orders;
GO

-- 6. All customers in San Jose, who have rating more than 200.
PRINT 'Query 6';
SELECT *
FROM cust
WHERE city = 'San Jose' AND rating > 200;
GO

-- 7. All customers who were either located in San Jose or had a rating above 200.
PRINT 'Query 7';
SELECT *
FROM cust
WHERE city = 'San Jose' OR rating > 200;
GO

-- 8. All orders for more than $1000.
PRINT 'Query 8';
SELECT *
FROM orders
WHERE amt > 1000;
GO

-- 9. Names and citires of all salespeople in london with commission above 0.10.
PRINT 'Query 9';
SELECT sname, city
FROM salespeople
WHERE city = 'London' AND comm > 0.10;
GO

-- 10. All customers excluding those with rating <= 100 unless they are located in Rome.
PRINT 'Query 10';
SELECT *
FROM cust
WHERE rating > 100 OR city = 'Rome';
GO

-- 11. All salespeople either in Barcelona or in london.
PRINT 'Query 11';
SELECT sname, city
FROM salespeople
WHERE city IN ('Barcelona', 'London');
GO

-- 12. All salespeople with commission between 0.10 and 0.12. (Boundary values should be excluded)
PRINT 'Query 12';
SELECT sname, comm
FROM salespeople
WHERE comm > 0.10 AND comm < 0.12;
GO

-- 13. All customers with NULL values in city column.
PRINT 'Query 13';
SELECT *
FROM cust
WHERE city IS NULL;
GO

-- 14. All orders taken on Oct 3Rd and Oct 4th 1994.
PRINT 'Query 14';
SELECT *
FROM orders
WHERE odate IN ('1994-10-03', '1994-10-04');
GO

-- 15. All customers serviced by peel or Motika.
PRINT 'Query 15';
SELECT cname
FROM cust
WHERE snum IN (SELECT snum
               FROM salespeople
               WHERE sname IN ('Peel', 'Motika'));
GO

-- 16. All customers whose names begin with a letter from A to B.
PRINT 'Query 16';
SELECT cname
FROM cust
WHERE cname LIKE 'A%' OR cname LIKE 'B%';
GO

-- 17. All orders except those with 0 or NULL value in amt field.
PRINT 'Query 17';
SELECT *
FROM orders
WHERE amt <> 0 AND amt IS NOT NULL;
GO

-- 18. Count the number of salespeople currently listing orders in the order table.
PRINT 'Query 18';
SELECT COUNT(DISTINCT snum) AS salespeople_with_orders
FROM orders;
GO

-- 19. Largest order taken by each salesperson, datewise.
PRINT 'Query 19';
SELECT odate, snum, MAX(amt) AS largest_order
FROM orders
GROUP BY odate, snum
ORDER BY odate, snum;
GO

-- 20. Largest order taken by each salesperson with order value more than $3000.
PRINT 'Query 20';
SELECT snum, MAX(amt) AS largest_order
FROM orders
GROUP BY snum
HAVING MAX(amt) > 3000;
GO

-- 21. Which day had the hightest total amount ordered.
PRINT 'Query 21';
SELECT TOP 1 WITH TIES odate, SUM(amt) AS total_amount
FROM orders
GROUP BY odate
ORDER BY SUM(amt) DESC;
GO

-- 22. Count all orders for Oct 3rd.
PRINT 'Query 22';
SELECT COUNT(*) AS orders_on_oct_3
FROM orders
WHERE odate = '1994-10-03';
GO

-- 23. Count the number of different non NULL city values in customers table.
PRINT 'Query 23';
SELECT COUNT(DISTINCT city) AS cities
FROM cust;
GO

-- 24. Select each customer’s smallest order.
PRINT 'Query 24';
SELECT cnum, MIN(amt) AS smallest_order
FROM orders
GROUP BY cnum;
GO

-- 25. First customer in alphabetical order whose name begins with G.
PRINT 'Query 25';
SELECT MIN(cname) AS first_customer
FROM cust
WHERE cname LIKE 'G%';
GO

-- 26. Get the output like “ For dd/mm/yy there are ___ orders.
PRINT 'Query 26';
SELECT 'For ' + CONVERT(varchar(8), odate, 3) + ' there are '
       + CAST(COUNT(*) AS varchar(10)) + ' orders.' AS result
FROM orders
GROUP BY odate;
GO

-- 27. Assume that each salesperson has a 12% commission. Produce order no., salesperson no., and amount of salesperson’s commission for that order.
PRINT 'Query 27';
SELECT onum, snum, CAST(amt * 0.12 AS decimal(10,2)) AS commission
FROM orders
ORDER BY snum;
GO

-- 28. Find highest rating in each city. Put the output in this form. For the city (city), the highest rating is : (rating).
PRINT 'Query 28';
SELECT 'For the city (' + city + '), the highest rating is : ('
       + CAST(MAX(rating) AS varchar(10)) + ')' AS result
FROM cust
GROUP BY city;
GO

-- 29. Display the totals of orders for each day and place the results in descending order.
PRINT 'Query 29';
SELECT odate, SUM(amt) AS total_amount
FROM orders
GROUP BY odate
ORDER BY total_amount DESC;
GO

-- 30. All combinations of salespeople and customers who shared a city. (ie same city).
PRINT 'Query 30';
SELECT s.sname, c.cname, s.city
FROM salespeople s
JOIN cust c ON s.city = c.city;
GO

-- 31. Name of all customers matched with the salespeople serving them.
PRINT 'Query 31';
SELECT c.cname, s.sname
FROM cust c
JOIN salespeople s ON c.snum = s.snum;
GO

-- 32. List each order number followed by the name of the customer who made the order.
PRINT 'Query 32';
SELECT o.onum, c.cname
FROM orders o
JOIN cust c ON o.cnum = c.cnum;
GO

-- 33. Names of salesperson and customer for each order after the order number.
PRINT 'Query 33';
SELECT o.onum, s.sname, c.cname
FROM orders o
JOIN salespeople s ON o.snum = s.snum
JOIN cust c ON o.cnum = c.cnum;
GO

-- 34. Produce all customer serviced by salespeople with a commission above 12%.
PRINT 'Query 34';
SELECT c.cname, s.sname, s.comm
FROM cust c
JOIN salespeople s ON c.snum = s.snum
WHERE s.comm > 0.12;
GO

-- 35. Calculate the amount of the salesperson’s commission on each order with a rating above 100.
PRINT 'Query 35';
SELECT o.onum, s.sname, CAST(o.amt * s.comm AS decimal(10,2)) AS commission
FROM orders o
JOIN salespeople s ON o.snum = s.snum
JOIN cust c ON o.cnum = c.cnum
WHERE c.rating > 100;
GO

-- 36. Find all pairs of customers having the same rating.
PRINT 'Query 36';
SELECT a.cname AS customer_1, b.cname AS customer_2, a.rating
FROM cust a
JOIN cust b ON a.rating = b.rating
WHERE a.cnum <> b.cnum;
GO

-- 37. Find all pairs of customers having the same rating, each pair coming once only.
PRINT 'Query 37';
SELECT a.cname AS customer_1, b.cname AS customer_2, a.rating
FROM cust a
JOIN cust b ON a.rating = b.rating
WHERE a.cnum < b.cnum;
GO

-- 38. Policy is to assign three salesperson to each customers. Display all such combinations.
PRINT 'Query 38';
SELECT c.cname, s1.sname AS salesperson_1,
       s2.sname AS salesperson_2, s3.sname AS salesperson_3
FROM cust c
CROSS JOIN salespeople s1
JOIN salespeople s2 ON s1.snum < s2.snum
JOIN salespeople s3 ON s2.snum < s3.snum
ORDER BY c.cname, s1.snum, s2.snum, s3.snum;
GO

-- 39. Display all customers located in cities where salesman serres has customer.
PRINT 'Query 39';
SELECT cname, city
FROM cust
WHERE city IN (SELECT c.city
               FROM cust c
               JOIN salespeople s ON c.snum = s.snum
               WHERE s.sname = 'Serres');
GO

-- 40. Find all pairs of customers served by single salesperson.
PRINT 'Query 40';
SELECT a.cname AS customer_1, b.cname AS customer_2, a.snum
FROM cust a
JOIN cust b ON a.snum = b.snum
WHERE a.cnum < b.cnum;
GO

-- 41. Produce all pairs of salespeople which are living in the same city. Exclude combinations of salespeople with themselves as well as duplicates with the order reversed.
PRINT 'Query 41';
SELECT a.sname AS salesperson_1, b.sname AS salesperson_2, a.city
FROM salespeople a
JOIN salespeople b ON a.city = b.city
WHERE a.snum < b.snum;
GO

-- 42. Produce all pairs of orders by given customer, names that customers and eliminates duplicates.
PRINT 'Query 42';
SELECT c.cname, a.onum AS order_1, b.onum AS order_2
FROM orders a
JOIN orders b ON a.cnum = b.cnum AND a.onum < b.onum
JOIN cust c ON c.cnum = a.cnum;
GO

-- 43. Produce names and cities of all customers with the same rating as Hoffman.
PRINT 'Query 43';
SELECT cname, city
FROM cust
WHERE rating = (SELECT rating
                FROM cust
                WHERE cname = 'Hoffman')
  AND cname <> 'Hoffman';
GO

-- 44. Extract all the orders of Motika.
PRINT 'Query 44';
SELECT *
FROM orders
WHERE snum = (SELECT snum
              FROM salespeople
              WHERE sname = 'Motika');
GO

-- 45. All orders credited to the same salesperson who services Hoffman.
PRINT 'Query 45';
SELECT *
FROM orders
WHERE snum = (SELECT snum
              FROM cust
              WHERE cname = 'Hoffman');
GO

-- 46. All orders that are greater than the average for Oct 4.
PRINT 'Query 46';
SELECT *
FROM orders
WHERE amt > (SELECT AVG(amt)
             FROM orders
             WHERE odate = '1994-10-04');
GO

-- 47. Find average commission of salespeople in london.
PRINT 'Query 47';
SELECT CAST(AVG(comm) AS decimal(4,3)) AS average_commission
FROM salespeople
WHERE city = 'London';
GO

-- 48. Find all orders attributed to salespeople servicing customers in london.
PRINT 'Query 48';
SELECT *
FROM orders
WHERE snum IN (SELECT snum
               FROM cust
               WHERE city = 'London');
GO

-- 49. Extract commissions of all salespeople servicing customers in London.
PRINT 'Query 49';
SELECT sname, comm
FROM salespeople
WHERE snum IN (SELECT snum
               FROM cust
               WHERE city = 'London');
GO

-- 50. Find all customers whose cnum is 1000 above the snum of serres.
PRINT 'Query 50';
SELECT cnum, cname
FROM cust
WHERE cnum = (SELECT snum + 1000
              FROM salespeople
              WHERE sname = 'Serres');
GO

-- 51. Count the customers with rating above San Jose’s average.
PRINT 'Query 51';
SELECT COUNT(*) AS customers
FROM cust
WHERE rating > (SELECT AVG(rating)
                FROM cust
                WHERE city = 'San Jose');
GO

-- 52. Obtain all orders for the customer named Cisnerous. (Assume you don’t know his customer no. (cnum)).
PRINT 'Query 52';
SELECT *
FROM orders
WHERE cnum IN (SELECT cnum
               FROM cust
               WHERE cname = 'Cisnerous');
GO

-- 53. Produce the names and rating of all customers who have above average orders.
PRINT 'Query 53';
SELECT cname, rating
FROM cust
WHERE cnum IN (SELECT cnum
               FROM orders
               WHERE amt > (SELECT AVG(amt) FROM orders));
GO

-- 54. Find total amount in orders for each salesperson for whom this total is greater than the amount of the largest order in the table.
PRINT 'Query 54';
SELECT snum, SUM(amt) AS total_amount
FROM orders
GROUP BY snum
HAVING SUM(amt) > (SELECT MAX(amt) FROM orders);
GO

-- 55. Find all customers with order on 3rd Oct.
PRINT 'Query 55';
SELECT *
FROM cust
WHERE cnum IN (SELECT cnum
               FROM orders
               WHERE odate = '1994-10-03');
GO

-- 56. Find names and numbers of all salesperson who have more than one customer.
PRINT 'Query 56';
SELECT s.snum, s.sname
FROM salespeople s
JOIN cust c ON s.snum = c.snum
GROUP BY s.snum, s.sname
HAVING COUNT(*) > 1;
GO

-- 57. Check if the correct salesperson was credited with each sale.
PRINT 'Query 57';
-- Orders credited to someone other than the customer's assigned salesperson
SELECT o.onum, c.cname, o.snum AS credited_snum, c.snum AS assigned_snum
FROM orders o
JOIN cust c ON o.cnum = c.cnum
WHERE o.snum <> c.snum;
GO

-- 58. Find all orders with above average amounts for their customers.
PRINT 'Query 58';
SELECT *
FROM orders o
WHERE amt > (SELECT AVG(amt)
             FROM orders
             WHERE cnum = o.cnum);
GO

-- 59. Find the sums of the amounts from order table grouped by date, eliminating all those dates where the sum was not at least 2000 above the maximum amount.
PRINT 'Query 59';
SELECT odate, SUM(amt) AS total_amount
FROM orders
GROUP BY odate
HAVING SUM(amt) >= MAX(amt) + 2000;
GO

-- 60. Find names and numbers of all customers with ratings equal to the maximum for their city.
PRINT 'Query 60';
SELECT cnum, cname, city, rating
FROM cust c
WHERE rating = (SELECT MAX(rating)
                FROM cust
                WHERE city = c.city);
GO

-- 61. Find all salespeople who have customers in their cities who they don’t service. ( Both way using Join and Correlated subquery.)
PRINT 'Query 61';
-- Using a join
SELECT DISTINCT s.snum, s.sname, s.city
FROM salespeople s
JOIN cust c ON s.city = c.city
WHERE s.snum <> c.snum;
-- Using a correlated subquery
SELECT snum, sname, city
FROM salespeople s
WHERE city IN (SELECT city
               FROM cust
               WHERE snum <> s.snum);
GO

-- 62. Extract cnum,cname and city from customer table if and only if one or more of the customers in the table are located in San Jose.
PRINT 'Query 62';
SELECT cnum, cname, city
FROM cust
WHERE EXISTS (SELECT *
              FROM cust
              WHERE city = 'San Jose');
GO

-- 63. Find salespeople no. who have multiple customers.
PRINT 'Query 63';
SELECT snum
FROM cust
GROUP BY snum
HAVING COUNT(*) > 1;
GO

-- 64. Find salespeople number, name and city who have multiple customers.
PRINT 'Query 64';
SELECT snum, sname, city
FROM salespeople
WHERE snum IN (SELECT snum
               FROM cust
               GROUP BY snum
               HAVING COUNT(*) > 1);
GO

-- 65. Find salespeople who serve only one customer.
PRINT 'Query 65';
SELECT snum, sname, city
FROM salespeople
WHERE snum IN (SELECT snum
               FROM cust
               GROUP BY snum
               HAVING COUNT(*) = 1);
GO

-- 66. Extract rows of all salespeople with more than one current order.
PRINT 'Query 66';
SELECT *
FROM salespeople s
WHERE 1 < (SELECT COUNT(*)
           FROM orders
           WHERE snum = s.snum);
GO

-- 67. Find all salespeople who have customers with a rating of 300. (use EXISTS)
PRINT 'Query 67';
SELECT *
FROM salespeople s
WHERE EXISTS (SELECT *
              FROM cust
              WHERE snum = s.snum AND rating = 300);
GO

-- 68. Find all salespeople who have customers with a rating of 300. (use Join).
PRINT 'Query 68';
SELECT DISTINCT s.*
FROM salespeople s
JOIN cust c ON s.snum = c.snum
WHERE c.rating = 300;
GO

-- 69. Select all salespeople with customers located in their cities who are not assigned to them. (use EXISTS).
PRINT 'Query 69';
SELECT *
FROM salespeople s
WHERE EXISTS (SELECT *
              FROM cust
              WHERE city = s.city AND snum <> s.snum);
GO

-- 70. Extract from customers table every customer assigned the a salesperson who currently has at least one other customer ( besides the customer being selected) with orders in order table.
PRINT 'Query 70';
SELECT *
FROM cust c
WHERE EXISTS (SELECT *
              FROM cust c2
              JOIN orders o ON o.cnum = c2.cnum
              WHERE c2.snum = c.snum AND c2.cnum <> c.cnum);
GO

-- 71. Find salespeople with customers located in their cities ( using both ANY and IN).
PRINT 'Query 71';
-- Using ANY
SELECT *
FROM salespeople
WHERE city = ANY (SELECT city FROM cust);
-- Using IN
SELECT *
FROM salespeople
WHERE city IN (SELECT city FROM cust);
GO

-- 72. Find all salespeople for whom there are customers that follow them in alphabetical order. (Using ANY and EXISTS)
PRINT 'Query 72';
-- Using ANY
SELECT *
FROM salespeople
WHERE sname < ANY (SELECT cname FROM cust);
-- Using EXISTS
SELECT *
FROM salespeople s
WHERE EXISTS (SELECT *
              FROM cust
              WHERE cname > s.sname);
GO

-- 73. Select customers who have a greater rating than any customer in rome.
PRINT 'Query 73';
SELECT *
FROM cust
WHERE rating > ANY (SELECT rating
                    FROM cust
                    WHERE city = 'Rome');
GO

-- 74. Select all orders that had amounts that were greater that atleast one of the orders from Oct 6th.
PRINT 'Query 74';
SELECT *
FROM orders
WHERE amt > ANY (SELECT amt
                 FROM orders
                 WHERE odate = '1994-10-06');
GO

-- 75. Find all orders with amounts smaller than any amount for a customer in San Jose. (Both using ANY and without ANY)
PRINT 'Query 75';
-- Using ANY
SELECT *
FROM orders
WHERE amt < ANY (SELECT o.amt
                 FROM orders o
                 JOIN cust c ON o.cnum = c.cnum
                 WHERE c.city = 'San Jose');
-- Without ANY
SELECT *
FROM orders
WHERE amt < (SELECT MAX(o.amt)
             FROM orders o
             JOIN cust c ON o.cnum = c.cnum
             WHERE c.city = 'San Jose');
GO

-- 76. Select those customers whose ratings are higher than every customer in Paris. ( Using both ALL and NOT EXISTS).
PRINT 'Query 76';
-- Using ALL
SELECT *
FROM cust
WHERE rating > ALL (SELECT rating
                    FROM cust
                    WHERE city = 'Paris');
-- Using NOT EXISTS
SELECT *
FROM cust c
WHERE NOT EXISTS (SELECT *
                  FROM cust
                  WHERE city = 'Paris' AND rating >= c.rating);
GO

-- 77. Select all customers whose ratings are equal to or greater than ANY of the Seeres.
PRINT 'Query 77';
SELECT *
FROM cust
WHERE rating >= ANY (SELECT c.rating
                     FROM cust c
                     JOIN salespeople s ON c.snum = s.snum
                     WHERE s.sname = 'Serres');
GO

-- 78. Find all salespeople who have no customers located in their city. ( Both using ANY and ALL)
PRINT 'Query 78';
-- Using ANY
SELECT *
FROM salespeople
WHERE NOT city = ANY (SELECT city FROM cust);
-- Using ALL
SELECT *
FROM salespeople
WHERE city <> ALL (SELECT city FROM cust);
GO

-- 79. Find all orders for amounts greater than any for the customers in London.
PRINT 'Query 79';
SELECT *
FROM orders
WHERE amt > ANY (SELECT o.amt
                 FROM orders o
                 JOIN cust c ON o.cnum = c.cnum
                 WHERE c.city = 'London');
GO

-- 80. Find all salespeople and customers located in london.
PRINT 'Query 80';
SELECT snum AS number, sname AS name, 'Salesperson' AS type
FROM salespeople
WHERE city = 'London'
UNION
SELECT cnum, cname, 'Customer'
FROM cust
WHERE city = 'London';
GO

-- 81. For every salesperson, dates on which highest and lowest orders were brought.
PRINT 'Query 81';
SELECT s.snum, s.sname, o.onum, o.odate, o.amt, 'Highest' AS order_type
FROM salespeople s
JOIN orders o ON s.snum = o.snum
WHERE o.amt = (SELECT MAX(amt) FROM orders WHERE snum = s.snum)
UNION
SELECT s.snum, s.sname, o.onum, o.odate, o.amt, 'Lowest'
FROM salespeople s
JOIN orders o ON s.snum = o.snum
WHERE o.amt = (SELECT MIN(amt) FROM orders WHERE snum = s.snum)
ORDER BY snum, order_type;
GO

-- 82. List all of the salespeople and indicate those who don’t have customers in their cities as well as those who do have.
PRINT 'Query 82';
SELECT s.snum, s.sname, s.city, c.cname
FROM salespeople s
JOIN cust c ON s.city = c.city
UNION
SELECT snum, sname, city, 'NO CUSTOMER'
FROM salespeople
WHERE city NOT IN (SELECT city FROM cust WHERE city IS NOT NULL)
ORDER BY snum;
GO

-- 83. Append strings to the selected fields, indicating weather or not a given salesperson was matched to a customer in his city.
PRINT 'Query 83';
SELECT snum, sname, city, 'MATCHED' AS status
FROM salespeople
WHERE city IN (SELECT city FROM cust)
UNION
SELECT snum, sname, city, 'NOT MATCHED'
FROM salespeople
WHERE city NOT IN (SELECT city FROM cust WHERE city IS NOT NULL)
ORDER BY snum;
GO

-- 84. Create a union of two queries that shows the names, cities and ratings of all customers. Those with a rating of 200 or greater will also have the words ‘High Rating’, while the others will have the words ‘Low Rating’.
PRINT 'Query 84';
SELECT cname, city, rating, 'High Rating' AS rating_type
FROM cust
WHERE rating >= 200
UNION
SELECT cname, city, rating, 'Low Rating'
FROM cust
WHERE rating < 200;
GO

-- 85. Write command that produces the name and number of each salesperson and each customer with more than one current order. Put the result in alphabetical order.
PRINT 'Query 85';
SELECT snum AS number, sname AS name
FROM salespeople
WHERE snum IN (SELECT snum
               FROM orders
               GROUP BY snum
               HAVING COUNT(*) > 1)
UNION
SELECT cnum, cname
FROM cust
WHERE cnum IN (SELECT cnum
               FROM orders
               GROUP BY cnum
               HAVING COUNT(*) > 1)
ORDER BY name;
GO

-- 86. Form a union of three queries. Have the first select the snums of all salespeople in San Jose, then second the cnums of all customers in San Jose and the third the onums of all orders on Oct. 3. Retain duplicates between the last two queries, but eliminates and redundancies between either of them and the first.
PRINT 'Query 86';
-- UNION ALL keeps duplicates between the last two queries;
-- NOT IN removes anything already returned by the first
SELECT DISTINCT snum AS number
FROM salespeople
WHERE city = 'San Jose'
UNION ALL
SELECT cnum
FROM cust
WHERE city = 'San Jose'
  AND cnum NOT IN (SELECT snum FROM salespeople WHERE city = 'San Jose')
UNION ALL
SELECT onum
FROM orders
WHERE odate = '1994-10-03'
  AND onum NOT IN (SELECT snum FROM salespeople WHERE city = 'San Jose');
GO

-- 87. Produce all the salesperson in London who had at least one customer there.
PRINT 'Query 87';
SELECT *
FROM salespeople s
WHERE city = 'London'
  AND EXISTS (SELECT *
              FROM cust
              WHERE city = 'London' AND snum = s.snum);
GO

-- 88. Produce all the salesperson in London who did not have customers there.
PRINT 'Query 88';
SELECT *
FROM salespeople s
WHERE city = 'London'
  AND NOT EXISTS (SELECT *
                  FROM cust
                  WHERE city = 'London' AND snum = s.snum);
GO

-- 89. We want to see salespeople matched to their customers without excluding those salesperson who were not currently assigned to any customers. (User OUTER join and UNION)
PRINT 'Query 89';
-- Using OUTER JOIN
SELECT s.snum, s.sname, c.cname
FROM salespeople s
LEFT OUTER JOIN cust c ON s.snum = c.snum
ORDER BY s.snum;
-- Using UNION
SELECT s.snum, s.sname, c.cname
FROM salespeople s
JOIN cust c ON s.snum = c.snum
UNION
SELECT snum, sname, NULL
FROM salespeople s
WHERE NOT EXISTS (SELECT * FROM cust WHERE snum = s.snum)
ORDER BY snum;
GO
