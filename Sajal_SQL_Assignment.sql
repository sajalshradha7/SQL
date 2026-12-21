show databases;
use sakila;
show tables;
USE sakila;

SELECT 
    c.first_name,
    c.last_name,
    r.rental_date
FROM customer c
INNER JOIN rental r
    ON c.customer_id = r.customer_id;
SELECT
    c.first_name,
    c.last_name,
    a.address
FROM customer c
INNER JOIN address a
    ON c.address_id = a.address_id
WHERE a.district IN ('Alberta', 'Texas');
SELECT
    f.title,
    c.name AS category_name
FROM film f
LEFT JOIN film_category fc
    ON f.film_id = fc.film_id
LEFT JOIN category c
    ON fc.category_id = c.category_id
ORDER BY c.name;
SELECT
    s.store_id,
    COUNT(r.rental_id) AS total_rentals
FROM store s
INNER JOIN inventory i
    ON s.store_id = i.store_id
INNER JOIN rental r
    ON i.inventory_id = r.inventory_id
GROUP BY s.store_id;
SELECT
    c.name AS category_name,
    COUNT(fc.film_id) AS total_films
FROM category c
INNER JOIN film_category fc
    ON c.category_id = fc.category_id
GROUP BY c.category_id, c.name
HAVING COUNT(fc.film_id) > 50;

SELECT DISTINCT
    c.customer_id,
    c.first_name,
    c.last_name,
    f.title
FROM customer c
INNER JOIN rental r
    ON c.customer_id = r.customer_id
INNER JOIN inventory i
    ON r.inventory_id = i.inventory_id
INNER JOIN film f
    ON i.film_id = f.film_id
WHERE c.customer_id = (
    SELECT customer_id
    FROM customer
    WHERE first_name = 'Mary'
    AND last_name = 'Smith'
);

USE sakila;

SELECT
    f.title,
    SUM(p.amount) AS total_rental_income
FROM film f
INNER JOIN inventory i
    ON f.film_id = i.film_id
INNER JOIN rental r
    ON i.inventory_id = r.inventory_id
INNER JOIN payment p
    ON r.rental_id = p.rental_id
GROUP BY f.film_id, f.title
ORDER BY total_rental_income DESC;

USE sakila;

SELECT
    a.first_name,
    a.last_name,
    COUNT(fa.film_id) AS total_films
FROM actor a
INNER JOIN film_actor fa
    ON a.actor_id = fa.actor_id
GROUP BY a.actor_id, a.first_name, a.last_name
ORDER BY total_films DESC;

USE sakila;

SELECT
    rental_id,
    customer_id,
    rental_date,
    CASE
        WHEN customer_id > 300 THEN 'New Customer'
        ELSE 'Regular Customer'
    END AS customer_type
FROM rental;



SELECT DISTINCT
    f.title,
    f.release_year
FROM film f
INNER JOIN inventory i
    ON f.film_id = i.film_id
WHERE f.title LIKE 'A%';


CREATE DATABASE StudentDB001;
USE StudentDB001;
CREATE TABLE Student (
    Student_ID INT,
    Marks INT
);
INSERT INTO Student (Student_ID, Marks)
VALUES
(101, 85),
(102, 90);
SELECT * FROM Student;
ALTER TABLE Student
RENAME COLUMN Marks TO Score;
SELECT * FROM Student;
DROP TABLE Student;
Show TABLES;
DROP DATABASE StudentDB001;

SHOW DATABASES;
