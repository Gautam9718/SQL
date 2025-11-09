
#1. Create a table called employees with the following structure:
use practicejoinsql;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY NOT NULL,
    emp_name VARCHAR(100) NOT NULL,
    age INT CHECK (age >= 18),
    email VARCHAR(100) UNIQUE,
    salary DECIMAL(10,2) DEFAULT 30000
);

##2. Explain the purpose of constraints and how they help maintain data integrity in a database. Provide examples of common types of constraints.

##Constraints are rules applied to table columns to maintain data integrity and ensure valid data is entered into the database
##Constraint	Purpose	Example
#PRIMARY KEY	Uniquely identifies each record	emp_id
#NOT NULL	Prevents empty (NULL) values	emp_name
#UNIQUE	No duplicate values allowed	email

#3. Why would you apply the NOT NULL constraint to a column? Can a primary key contain NULL values? Justify your answer.
# You use NOT NULL to ensure a column always has a value.
# A Primary Key cannot be NULL because it must uniquely identify every record — NULL means "unknown", which would break that rule.
emp_id INT PRIMARY KEY NOT NULL

#4 Explain the steps and SQL commands used to add or remove constraints on an existing table. Provide an example for both adding and removing a constraint.

ALTER TABLE employees
ADD CONSTRAINT chk_age CHECK (age >= 18);

ALTER TABLE employees
DROP CONSTRAINT chk_age;

##5. Explain the consequences of attempting to insert, update, or delete data in a way that violates constraints. Provide an example of an error message that might occur when violating a constraint.
# When a constraint is violated, the database rejects the operation and shows an error message.
#ERROR: new row for relation "employees" violates check constraint "chk_age"


#6. You created a products table without constraints as follows:

CREATE TABLE products (
    product_id INT,
    product_name VARCHAR(50),
    price DECIMAL(10,2)
);

ALTER TABLE products
ADD CONSTRAINT pk_product PRIMARY KEY (product_id);

ALTER TABLE products
ALTER COLUMN price SET DEFAULT 50.00;

#7
SELECT s.student_name, c.class_name
FROM Students s
JOIN Classes c
ON s.class_id = c.class_id;

#8
SELECT o.order_id, c.customer_name, p.product_name
FROM Products p
LEFT JOIN Orders o ON p.product_id = o.product_id
LEFT JOIN Customers c ON o.customer_id = c.customer_id;

#9
SELECT o.order_id, p.product_name
FROM Orders o
RIGHT JOIN Products p
ON o.product_id = p.product_id;

#10
SELECT o.order_id, c.customer_name, od.quantity
FROM Orders o
INNER JOIN Customers c ON o.customer_id = c.customer_id
INNER JOIN Order_Details od ON o.order_id = od.order_id;


###SQL COMMANDS##

USE mavenmovies;

#1
#Primary Key: A unique identifier for a record in a table (e.g., customer_id in customer table).
#Foreign Key: A field in a table linking to the primary key in another table, ensuring referential integrity (e.g., store_id in customer table references store table).

#2

SELECT * FROM rental;

#3
SELECT * FROM customer;

#4
SELECT DISTINCT country FROM country;

#5

SELECT customer_id, SUM(amount) AS total_spent
FROM payment
GROUP BY customer_id
ORDER BY total_spent DESC;

#6
SELECT rental.*, customer.first_name, customer.last_name
FROM rental
JOIN customer ON rental.customer_id = customer.customer_id
ORDER BY customer.first_name, customer.last_name;


#7
SELECT * FROM film
WHERE rental_duration > 5;

#8
SELECT * FROM film
WHERE replacement_cost > 19.99
ORDER BY replacement_cost DESC
LIMIT 5;


#9
SELECT COUNT(DISTINCT first_name) AS unique_staff_first_names FROM staff;



#10
SELECT * FROM customer;


#11
SELECT * FROM customer
WHERE first_name LIKE 'A%'
LIMIT 5;


#12
SELECT * FROM customer
WHERE first_name LIKE 'A%' AND last_name LIKE 'S%';

#13
SELECT * FROM customer
WHERE first_name LIKE '%V%';


#14
SELECT * FROM customer
WHERE address_id IN (
  SELECT address_id FROM address WHERE address LIKE '%a%'
);


#15
SELECT * FROM customer
WHERE SUBSTRING(first_name, 3, 1) = 'a';

#16
SELECT * FROM customer
WHERE LENGTH(first_name) = 4;

#17
SELECT * FROM film
ORDER BY length DESC
LIMIT 10;


#18
SELECT 
    *
FROM
    film
ORDER BY length DESC
LIMIT 10
;


#19
SELECT inventory.*, address.*
FROM inventory
JOIN store ON inventory.store_id = store.store_id
JOIN address ON store.address_id = address.address_id;


#20
SELECT DISTINCT film_id FROM inventory;

#21

SELECT COUNT(*) AS total_rentals FROM rental;

#22
SELECT AVG(rental_duration) AS avg_duration FROM film;


#23
SELECT store.store_id, COUNT(customer.customer_id) AS customer_count
FROM customer
JOIN store ON customer.store_id = store.store_id
GROUP BY store.store_id;

#####function


#1
SELECT COUNT(*) AS total_rentals FROM rental;

#2
SELECT AVG(rental_duration) AS avg_rental_duration FROM film;

#3
SELECT UPPER(first_name) AS first_name_up, UPPER(last_name) AS last_name_up FROM customer;

#4
SELECT rental_id, MONTH(rental_date) AS rental_month FROM rental;

#5
SELECT customer_id, COUNT(*) AS rental_count
FROM rental
GROUP BY customer_id;


#6
SELECT store.store_id, SUM(payment.amount) AS total_revenue
FROM payment
JOIN staff ON payment.staff_id = staff.staff_id
JOIN store ON staff.store_id = store.store_id
GROUP BY store.store_id;



#7
SELECT category.name, COUNT(rental.rental_id) AS total_rentals
FROM rental
JOIN inventory ON rental.inventory_id = inventory.inventory_id
JOIN film ON inventory.film_id = film.film_id
JOIN film_category ON film.film_id = film_category.film_id
JOIN category ON film_category.category_id = category.category_id
GROUP BY category.name;

#8
SELECT language.name AS language, AVG(film.rental_rate) AS avg_rental_rate
FROM film
JOIN language ON film.language_id = language.language_id
GROUP BY language.name;

#9
SELECT film.title, customer.first_name, customer.last_name
FROM rental
JOIN inventory ON rental.inventory_id = inventory.inventory_id
JOIN film ON inventory.film_id = film.film_id
JOIN customer ON rental.customer_id = customer.customer_id;

#10
SELECT actor.first_name, actor.last_name
FROM film
JOIN film_actor ON film.film_id = film_actor.film_id
JOIN actor ON film_actor.actor_id = actor.actor_id
WHERE film.title = 'Gone with the Wind';

#11
SELECT customer.customer_id, customer.first_name, customer.last_name, SUM(payment.amount) AS total_spent
FROM customer
JOIN payment ON customer.customer_id = payment.customer_id
GROUP BY customer.customer_id, customer.first_name, customer.last_name;

#12
SELECT customer.customer_id, customer.first_name, COUNT(rental.rental_id) AS rental_count
FROM customer
JOIN address ON customer.address_id = address.address_id
JOIN city ON address.city_id = city.city_id
JOIN rental ON customer.customer_id = rental.customer_id
WHERE city.city = 'London'
GROUP BY customer.customer_id, customer.first_name;


#13
SELECT film.title, COUNT(rental.rental_id) AS times_rented
FROM rental
JOIN inventory ON rental.inventory_id = inventory.inventory_id
JOIN film ON inventory.film_id = film.film_id
GROUP BY film.title
ORDER BY times_rented DESC
LIMIT 5;


#14
SELECT customer.customer_id, customer.first_name, customer.last_name
FROM customer
JOIN rental ON customer.customer_id = rental.customer_id
JOIN inventory ON rental.inventory_id = inventory.inventory_id
WHERE inventory.store_id IN (1, 2)
GROUP BY customer.customer_id, customer.first_name, customer.last_name
HAVING COUNT(DISTINCT inventory.store_id) = 2;

##### WINDOWS function
#1
SELECT
  customer_id,
  first_name,
  last_name,
  SUM(amount) AS total_spent,
  RANK() OVER (ORDER BY SUM(amount) DESC) AS customer_rank
FROM payment
JOIN customer USING (customer_id)
GROUP BY customer_id, first_name, last_name;


#2
SELECT
  film.film_id,
  film.title,
  payment.payment_date,
  SUM(payment.amount) OVER (
    PARTITION BY film.film_id
    ORDER BY payment.payment_date
    ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
  ) AS cumulative_revenue
FROM payment
JOIN rental ON payment.rental_id = rental.rental_id
JOIN inventory ON rental.inventory_id = inventory.inventory_id
JOIN film ON inventory.film_id = film.film_id;

#3
SELECT
  film_id,
  title,
  length,
  rental_duration,
  AVG(rental_duration) OVER (PARTITION BY length) AS avg_duration_by_length
FROM film;

#4
SELECT *
FROM (
  SELECT
    category.name AS category,
    film.title,
    COUNT(rental.rental_id) AS rental_count,
    ROW_NUMBER() OVER (PARTITION BY category.name ORDER BY COUNT(rental.rental_id) DESC) AS rank
  FROM film
  JOIN film_category ON film.film_id = film_category.film_id
  JOIN category ON film_category.category_id = category.category_id
  JOIN inventory ON film.film_id = inventory.film_id
  JOIN rental ON inventory.inventory_id = rental.inventory_id
  GROUP BY category.name, film.title
) ranked
WHERE rank <= 3;


#5
WITH customer_rentals AS (
  SELECT customer_id, COUNT(*) AS total_rentals
  FROM rental
  GROUP BY customer_id
)
SELECT
  customer_id,
  total_rentals,
  total_rentals - AVG(total_rentals) OVER() AS diff_from_avg
FROM customer_rentals;

#6
SELECT
  YEAR(payment_date) AS year,
  MONTH(payment_date) AS month,
  SUM(amount) AS monthly_revenue
FROM payment
GROUP BY YEAR(payment_date), MONTH(payment_date)
ORDER BY year, month;

#7
WITH spending AS (
  SELECT customer_id, SUM(amount) AS total_spent
  FROM payment
  GROUP BY customer_id
)
SELECT *
FROM (
  SELECT
    customer_id,
    total_spent,
    NTILE(5) OVER (ORDER BY total_spent DESC) AS quintile
  FROM spending
) t
WHERE quintile = 1;

#8
SELECT
  category.name AS category,
  COUNT(rental.rental_id) AS rental_count,
  SUM(COUNT(rental.rental_id)) OVER (ORDER BY COUNT(rental.rental_id)) AS running_total
FROM rental
JOIN inventory ON rental.inventory_id = inventory.inventory_id
JOIN film ON inventory.film_id = film.film_id
JOIN film_category ON film.film_id = film_category.film_id
JOIN category ON film_category.category_id = category.category_id
GROUP BY category.name
ORDER BY rental_count;


#9
WITH film_rentals AS (
  SELECT category.name AS category, film.title, COUNT(rental.rental_id) AS rental_count
  FROM film
  JOIN film_category ON film.film_id = film_category.film_id
  JOIN category ON film_category.category_id = category.category_id
  JOIN inventory ON film.film_id = inventory.film_id
  JOIN rental ON inventory.inventory_id = rental.inventory_id
  GROUP BY category.name, film.title
)
SELECT *
FROM (
  SELECT *,
    AVG(rental_count) OVER (PARTITION BY category) AS avg_rentals
  FROM film_rentals
) t
WHERE rental_count < avg_rentals;

#10
SELECT *
FROM (
  SELECT
    YEAR(payment_date) AS year,
    MONTH(payment_date) AS month,
    SUM(amount) AS monthly_revenue,
    RANK() OVER (ORDER BY SUM(amount) DESC) AS revenue_rank
  FROM payment
  GROUP BY YEAR(payment_date), MONTH(payment_date)
) t
WHERE revenue_rank <= 5;

##ormalisation & CTE ##
#1
#When I checked the customer table in the Mavenmovies database, I saw that sometimes contact info or multiple values may be kept as comma-separated lists. This breaks 1NF because each cell should have just one value. To fix it, I’d make a separate table, maybe called customer_phone, and link each phone number to a customer with their customer ID. That way, no cells in the database have a list, just one value per cell

#2
#For 2NF, suppose I have a table where the primary key is made of two columns (like rental_id and customer_id). If any other field, such as customer_email, only depends on customer_id, then this isn’t 2NF. I need to move columns that only depend on part of the key into their own table. For example, I’d put customer_email in the customer table, not in the rental table.


#3
#Looking at the film table, I see foreign keys like language_id. If there was also a language_name in the same table, it would depend on language_id instead of the entire primary key, which violates 3NF. The right way is to keep language_id in film, and put language_name in the language table. Then link them using the foreign key.

#4
#Let’s say the original rental table stores customer name, address, and phone in one big table.
#First, I split these out so each field has its own column (1NF).
#Then, I move the address info to a new address table that’s referenced by address_id in the customer table (2NF).
#Finally, I spot city info inside the address, so I create a city table linked by city_id (3NF). Normalizing like this avoids repetition and keeps data easy to change in one place.

#5
WITH actor_films AS (
  SELECT actor.actor_id, actor.first_name, actor.last_name, COUNT(film_actor.film_id) AS movie_count
  FROM actor
  JOIN film_actor ON actor.actor_id = film_actor.actor_id
  GROUP BY actor.actor_id
)
SELECT * FROM actor_films;


#6
WITH film_lang_rate AS (
  SELECT film.title, language.name AS language, film.rental_rate
  FROM film
  JOIN language ON film.language_id = language.language_id
)
SELECT * FROM film_lang_rate;

#7
WITH customer_revenue AS (
  SELECT customer_id, SUM(amount) AS total_paid
  FROM payment
  GROUP BY customer_id
)
SELECT * FROM customer_revenue;

#8
WITH duration_ranked AS (
  SELECT film_id, title, rental_duration,
         RANK() OVER (ORDER BY rental_duration DESC) AS duration_rank
  FROM film
)
SELECT * FROM duration_ranked;

#9
WITH regulars AS (
  SELECT customer_id
  FROM rental
  GROUP BY customer_id
  HAVING COUNT(*) > 2
)
SELECT c.*
FROM customer c
JOIN regulars r ON c.customer_id = r.customer_id;

#10
WITH monthly_counts AS (
  SELECT YEAR(rental_date) AS year, MONTH(rental_date) AS month, COUNT(*) AS rentals
  FROM rental
  GROUP BY YEAR(rental_date), MONTH(rental_date)
)
SELECT * FROM monthly_counts;

#11
WITH fa AS (
  SELECT film_id, actor_id FROM film_actor
)
SELECT a1.actor_id AS first_actor, a2.actor_id AS second_actor, a1.film_id
FROM fa a1
JOIN fa a2 ON a1.film_id = a2.film_id AND a1.actor_id < a2.actor_id;

#12
WITH RECURSIVE staff_chain AS (
  SELECT staff_id, first_name, last_name, reports_to
  FROM staff
  WHERE staff_id = [manager_id]   -- replace with manager's staff_id
  UNION ALL
  SELECT s.staff_id, s.first_name, s.last_name, s.reports_to
  FROM staff s
  JOIN staff_chain sc ON s.reports_to = sc.staff_id
)
SELECT * FROM staff_chain;



