USE northwind;
-- Schema imported from the course CSV dataset (Topic 3).

-- Task 1
SELECT id, `date`,
       YEAR(`date`)  AS y,
       MONTH(`date`) AS m,
       DAY(`date`)   AS d
FROM orders;

-- Task 2
SELECT id, `date`, DATE_ADD(`date`, INTERVAL 1 DAY) AS date_plus_one FROM orders;

-- Task 3
SELECT id, `date`, UNIX_TIMESTAMP(`date`) AS ts FROM orders;

-- Task 4
SELECT COUNT(*) AS rows_in_range
FROM orders
WHERE `date` BETWEEN '1996-07-10 00:00:00' AND '1996-10-08 00:00:00';

-- Task 5
SELECT id, `date`, JSON_OBJECT('id', id, 'date', `date`) AS as_json FROM orders;
