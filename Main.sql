CREATE DATABASE college; -- creating database
DROP DATABASE college; -- dropping database
USE college; -- setting databse as default

CREATE TABLE tab -- Creating a Table with fields, first is field name, next is datatype, then constarint like not null, unique etc
(
	id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    gender ENUM('Male', 'Female', 'Other'), -- case sensitive characters
    dob DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

SELECT * FROM tab; -- display table
SELECT name, email FROM tab; -- display only req columns from table
RENAME TABLE tab to coders; -- rename table
SELECT * FROM coders;
RENAME TABLE coders TO nonusers;
 
-- ALTERING TABLE
 
ALTER TABLE nonusers ADD  COLUMN is_active BOOLEAN DEFAULT TRUE; -- adding column
SELECT * FROM nonusers;
ALTER TABLE nonusers DROP COLUMN is_active; -- dropping column
ALTER TABLE nonusers MODIFY COLUMN name varchar(50);-- modifying column, modify only datatyp
-- ALTER TABLE nonusers CHANGE COLUMN name username varchar(50); -- change column name and datatype 
ALTER TABLE nonusers MODIFY COLUMN gender ENUM('Male', 'Female', 'Other') AFTER name;  -- reaaranging column
ALTER TABLE nonusers MODIFY COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP FIRST; -- putting column at first

-- INSERTING

INSERT INTO nonusers VALUES (DEFAULT, 1, 'Utkarsh', 'Male', 'utag8925@gmail.com', '2005-09-08'); -- input values in table
ALTER TABLE nonusers AUTO_INCREMENT = 2; -- resettting/assigning value of auto_increment
INSERT INTO nonusers VALUES (DEFAULT,DEFAULT, 'Harshit', 'Male' , 'harshit9429@gmail.com', '2009-04-09'); -- both timestamp and id as default
INSERT INTO nonusers (id, name, gender, email, dob) -- specifying for what columns and order, we want value
	VALUES (DEFAULT, 'Kashish', 'Female', 'kash0102@gmail.com', '2007-02-01');
INSERT INTO nonusers (id, name, gender, email, dob)
	VALUES (DEFAULT, 'Vanshika', 'Female', 'vanshika.varshney@gmail.com', '2005-07-04');
INSERT INTO nonusers (id, name, gender, email, dob) -- multiple rows at a time along with specifying
	VALUES
    (DEFAULT, 'Aditya', 'Male',  'adi1206@gmail.com', '2005-06-12'),
    (DEFAULT, 'Vivek','Male' , 'naivete07@hotmail.com', '2005-12-07'),
    (DEFAULT, 'Satyam', 'Male' , 'g.satyam@yahoo.com', '2006-07-24');

SELECT * FROM nonusers; 
-- SHOW CREATE TABLE nonusers; -- show table details
-- DELETE FROM nonusers WHERE id>=1; -- to reset table

USE startersql; -- use external database
SELECT * FROM users; -- select table of ext database
SELECT DATABASE(); -- know which databse is currently set as default

-- QUERYING/READING DATA

SELECT * FROM users; -- display all columns
SELECT salary, name FROM users; -- display selected columns only
SELECT id, name, salary FROM users WHERE gender='Female' AND salary < 50000; 
		-- select rows based on condition from selected column -- used =, and, <
SELECT id, name FROM users WHERE gender!='Female' OR dob BETWEEN '2000-01-01' AND '2005-01-01';
		-- used !=, or, between
SELECT id,name FROM users WHERE gender IN ('Female' , 'Other') AND( name LIKE 'A%' OR name LIKE 'a%' OR name LIKE '%sh%') ;
		-- used in, and, or, like(regex)
SELECT * FROM users WHERE name LIKE '_a%' OR name LIKE '%a_'; -- used _ (used like %, matches a sngle char)
SELECT id, name FROM users WHERE dob is null ORDER BY id DESC;
		-- used is null, order by(used to order in asc/desc)
SELECT * FROM users LIMIT 10, 5; -- SELECT * FROM USERS LIMIT 5 OFFSET 10;
		-- used limit (give 5 rows after 10 i.e. 11-15);
SELECT DISTINCT gender FROM users; -- used to select distinct values from a  column
SELECT * FROM users;

-- UPDATION

UPDATE users SET salary = 40000 WHERE name='Utag'; -- update salry of utag
UPDATE users SET gender ='Female' WHERE dob is null; -- update gender of those, whose dob is null
-- SELECT * FROM users WHERE salary <= 50000 OR dob is null ORDER BY name DESC ;
UPDATE users SET gender='Male', salary=50000 WHERE gender ='FeMale' AND dob is null;
	-- Update multiple columns
UPDATE users SET salary = salary+15001 WHERE salary<=45000; 
	-- update by adding
-- UPDATE users SET salary=50000; -- Change salary of each to 50000
-- SELECT id, name, salary FROM users WHERE salary %2=1; ODD NUMBER CHECK

-- DELETION

DELETE FROM users WHERE id=5; -- delete by row
-- DELETE FROM users WHERE gender='Male';  - delete by column
-- DELETE FROM users; -- delete all rows, column remains
-- DROP TABLE users; -- delete entire table

-- CONSTRAINTS

-- CREATE TABLE users (
--     id INT AUTO_INCREMENT PRIMARY KEY, 
		-- primary key = unique+ not null -- autoincrement updates primary key -- Table has only 1 primary key
--     name VARCHAR(100) NOT NULL, -- ensures name is not null
--     email VARCHAR(100) UNIQUE NOT NULL, 
		-- ensures email is unique(does not guranteee for not null), not null;
--     gender ENUM('Male', 'Female', 'Other'),
--     dob DATE,
--     salary DECIMAL(10,2),
--     created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP -- set default value to column if nothing is inserted
-- );
SELECT * FROM users; 

ALTER TABLE users ADD CONSTRAINT const_name UNIQUE(name); -- unique constarint is added with name as constarint_name
		-- unique, check, primary key can be added later using add constaint
ALTER TABLE users DROP INDEX const_name; -- drop constraint variable / index from table
SHOW INDEXES FROM users; -- show constraint variable / index in table
ALTER TABLE users MODIFY COLUMN name VARCHAR(50) NOT NULL; -- change a column to null/not null
ALTER TABLE users ADD CONSTRAINT ch_sal CHECK (salary>=25000); -- check for a partivular condition for each value
ALTER TABLE users ADD CONSTRAINT pr_key PRIMARY KEY(id);  -- update id as primary key(only 1 column can be primary key)
-- ALTER TABLE users MODIFY COLUMN is_active BOOLEAN DEFAULT TRUE; -- add deafult value to a column

SELECT * FROM users; 

-- AGGREGATE FUNCTIONS

SELECT COUNT(*) FROM users; -- count total rows
SELECT COUNT(*) FROM users WHERE salary < 50000; -- count rows based on given condition
SELECT COUNT(dob) FROM users WHERE dob is NULL; 
	-- count valid/non null in particular column based on given condition
SELECT MIN(salary) as min_sal, MAX(salary) as max_sal FROM users;
	-- assign min of salaries to min_sal and max of salaries to max_sal; 
	-- Can also be used with DOB, name, gender, timestamp, email, id
SELECT SUM(salary) as sum_sal FROM users WHERE salary>60000; 
	-- calc total sum of numeric columns with/without condition, else ans=0
SELECT AVG(salary) as avg_sal FROM users WHERE dob is NULL;
	-- calc avg of numeric columns with/without conditions
SELECT gender, AVG(salary) as avg_sal_grp FROM users GROUP BY gender;
	-- group by is used to group function output based on field given eg gender;
SELECT name, LENGTH(name) as name_len FROM users;
	-- gives length of element
SELECT id, UPPER(name) as up_name FROM users WHERE dob is NULL;
	-- convert into upper/lower case;
SELECT CONCAT(id, ' - ', name, ' - ',salary) as combine FROM users;
	-- concatenate multiple strings;
SELECT NOW(); -- current date and time
SELECT name, YEAR(dob) as b_year, MONTH(dob) as b_month, DAY(dob) as b_day FROM users; 
	-- display year/month/day from dob
SELECT name, DATEDIFF(CURDATE(), dob) as days_lived FROM users;
	-- calc diff of days btw dates;
SELECT name, TIMESTAMPDIFF(YEAR, dob, CURDATE()) as age FROM users;
	-- diff bw two dates/timestamps, give ans in year, month, days, etc
SELECT salary, ROUND(salary) as round_sal, FLOOR(salary) as floor_sal, CEIL(salary) as ceil_sal FROM users;
	-- calc rounded, floor, ceil values
SELECT name, gender,salary, IF(gender= 'Female', 'Yes', 'No') as is_Female, IF(salary>55000, TRUE, FALSE) as is_rich FROM users; 
	-- conditional functions, works like ternary operator
SELECT id, MOD(id,3) as rem FROM users;
	-- giv rem when a divided b

-- COMMIT

-- SELECT * FROM users;
-- SET AUTOCOMMIT = 0; -- autocommit turns off
-- DELETE FROM users WHERE gender='Male';
-- ROLLBACK; -- bring back changes(undo)
-- COMMIT; -- commit chanegs permanently
-- DELETE FROM users WHERE salary<100000;

-- FOREIGN KEYS

SELECT * FROM users;
SELECT * FROM data;
-- ALTER TABLE data ADD CONSTRAINT fk_user FOREIGN KEY(user_id) REFERENCES users(id);
		-- Adding foreign key externally
-- ALTER TABLE data ADD CONSTRAINT fk_user FOREIGN KEY(user_id) REFERENCES users(id) ON DELETE CASCADE/SET NULL/RESTRICT;
	-- ON DELETE CASCADE :- If parent is deleted, child will be deleted
	-- ON DELETR SET NULL :- If parent is deleted, child becomes null
    -- ON DELETE RESTRICT :- If child exist, parent can't be deleted

-- JOINS 

SELECT * FROM users;
SELECT * FROM data;
SELECT users.id as users_id, users.name, data.id as data_id, data.city
FROM users INNER JOIN data ON users.id=data.user_id ORDER BY users.id ASC;
	-- Return only matching rows from both table
SELECT users.id as users_id, users.name, data.id as data_id, data.city
FROM users LEFT JOIN data ON users.id=data.user_id ORDER BY users.id ASC;
	-- return rows of left table, if not present in right, gives null
SELECT users.id as users_id, users.name, data.id as data_id, data.city
FROM users RIGHT JOIN data ON users.id=data.user_id ORDER BY users.id ASC;
	--  return rows of right table, if not present in left, gives null

-- UNION

SELECT * FROM user2;
SELECT * FROM user3;
SELECT id, name, gender, salary FROM user2 UNION SELECT id, name, gender, salary FROM user3;
	-- union both tables, both table should return same columns in same order;
    -- removes duplicates
SELECT id, name, gender, salary FROM user2 UNION  ALL SELECT id, name, gender, salary FROM user3;
	-- union all, keep duplicates
SELECT id, name, 'USER 2' as ROLE FROM user2 UNION SELECT id, name, 'USER 3' as ROLE FROM user3 ORDER BY name ASC;
	-- union done, roles also displayed for both, dupplicates are not removed bcz roles differ

-- SELF JOIN

SELECT a.id, a.name, b.id, b.name as ref_name
FROM user2 a INNER JOIN user2 b ON a.ref_id = b.id;
-- join a table with itself

-- VIEWS

-- virtual table based on result of select query / saved select query, show live updation
CREATE VIEW view_user AS
SELECT * FROM users WHERE gender ='Female' OR SALARY > 50000;
-- view is created
SELECT * FROM view_user; -- used same as a table
CREATE VIEW new_users AS
SELECT * FROM view_user WHERE name LIKE '%sh%' AND dob IS NOT NULL;
-- nested view
SELECT * from new_users;
-- DROP VIEW view_user -- Dropping a view

-- INDEXES
	-- to speed up retievals, consume extra disc space, slow down operations, order matters for efficiency
 
SELECT * FROM user3;
SHOW INDEXES FROM user3; -- view indexes
DROP INDEX gen ON user3; -- drop indexes
CREATE INDEX gen ON user3(gender, salary); -- create indexes
SELECT * FROM user3 WHERE gender='Male' OR salary>54000;

-- SUBQUERIES
 
-- QUery within a query. nested queries, can be used with select, where, from clauses
SELECT * FROM users;
SELECT id, name, gender, salary FROM users 
WHERE salary > (SELECT AVG(salary) FROM users); -- selecting salaries greater than avg salary
SELECT id, name, salary FROM users
WHERE gender IN (SELECT gender FROM users WHERE dob is NULL); -- using IN
SELECT id, name, gender,salary
FROM(
	SELECT * FROM users 
    WHERE gender='Female' 
    AND dob IS NOT NULL 
    AND salary <(SELECT AVG(salary) FROM users)
    ) AS TAB;
-- Subquery in FROM clause

-- GROUP BY, HAVING, ROLLUP
 
-- GROUP BY is used to group rows, used with count, sum, avg, et. the columns written in left like state
-- or should either be grouped by or must be performed any operation like count, avg, etc.
-- HAVING is used to filter groups
-- ROLLUP is used to get subtotal, grandtotals, averages
SELECT * FROM data;
SELECT state, COUNT(*) as total FROM data GROUP BY state; -- used group by to count total people in both geoups
SELECT * FROM users;
SELECT gender, COUNT(*) as count, AVG(salary) as avg 
FROM users GROUP BY gender
HAVING AVG(salary) > 55000; 
	-- displaying gender as group, count and avergae salry of groups, with a condition on groups
SELECT gender, COUNT(*) as count, AVG(salary) as avg 
FROM users GROUP BY gender  WITH ROLLUP
HAVING AVG(salary) > 55000; -- rollup gives total of count and average of average salaries

-- STORED PROCEDURES

-- saved SQL block, works like a function(java), can be used later, increase reusability
-- delimeter need to be changed before and after procedure
DELIMITER : -- change delimiter
CREATE PROCEDURE user_details() -- create procedure
BEGIN --tells beginning of procedure
	SELECT * FROM users WHERE gender='Male'; -- queries
END : -- end of procedure with new delimiter
DELIMITER ; -- bring back original delimiter
CALL user_details(); -- call delimiter
SHOW PROCEDURE STATUS WHERE DB='startersql'; -- check no of delimiter in database
DROP PROCEDURE user_details; -- drop/delete a delimiter

DELIMITER &
CREATE PROCEDURE add_user
(
	IN p_name VARCHAR(100), -- declared using IN
    IN p_email VARCHAR(250),
    IN p_gen ENUM ('Male', 'Female', 'Other'),
    IN p_dob VARCHAR(50),
    IN p_sal INT
) -- parameters/arguements of procedure
BEGIN
		INSERT INTO users(name, email, gender, dob, salary) VALUES
		(p_name, p_email, p_gen, p_dob, p_sal);
END &
DELIMITER ;
CALL add_user('Aarav', 'aarav.kumar@example.com', 'Other', '1998-05-12', 62000); -- insert values
CALL add_user('Ishita', 'ishita.sharma@example.com', 'Female', '2000-11-23', 58000);
CALL add_user('Nish', 'nisha.agarwal@example.com', 'Female', '1994-04-21', 80000);
CALL add_user('Arjuna', 'arjun.bhatt@example.com', 'Male', '1998-08-16', 56000);
CALL add_user('Sunny', 'sanya.chopra@example.com', 'Male', '1999-01-11', 61000);
CALL add_user('Hritik', 'hritik@example.com', 'Female', '1996-03-12', 74000);
-- TRIGGERS

-- stored program, used to automaticaaly update changes with INSERT, DELETE, UPDATE
CREATE TABLE audit_users ( -- new table creation for triggers
    audit_id INT AUTO_INCREMENT PRIMARY KEY,   -- unique ID for each audit entry
    user_id INT,                               -- references the user inserted
    name VARCHAR(100),
    email VARCHAR(250),
    gender ENUM('Male','Female','Other'),
    dob DATE,
    salary INT,
    action_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP -- when the action happened
);
DELIMITER &
CREATE TRIGGER trig -- creating a trigger
AFTER INSERT ON users -- after/before(time), insert/delete/update(action), table name(on what)
FOR EACH ROW -- NEW.column/OLD.column/FOR eACH ROW (refer to/executes for)
BEGIN
	INSERT INTO audit_users(name, email, gender, dob, salary) VALUES
    (NEW.name, NEW.email, NEW.gender, NEW.dob, NEW.salary); -- specifying values/parameters
END&
DELIMITER ;
DROP TRIGGER IF EXISTS trig; -- dropping a trigger
CALL add_user('Virat', 'kohli@king.com', 'Male', '1989-11-05', 94000);
	-- callling procedure, updates user table, after insertion, change is done in audit_users by trigger
SELECT * FROM audit_users; -- view audit_users




