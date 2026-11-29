-- There some command in sql with mysql

CREATE DATABASE instagram;
USE instagram;

CREATE TABLE user(
id INT,
name VARCHAR(30) NOT NULL,
email VARCHAR(50) UNIQUE,
following INT,
followers INT,
PRIMARY KEY (id)
);

CREATE TABLE post(
id INT PRIMARY KEY,
content VARCHAR (100),
user_id INT,
FOREIGN KEY (user_id)  REFERENCES user(id)
);

INSERT INTO user
(id,name,email,following,followers)
VALUES
(1,"Raghav","raghav@yahoo.in",123,501),
(2,"Garv","garv@gmail.com",342,432),
(3,"Rohan","rohan@gmail.com",343,474),
(4,"Dev","dev@gmail.com",234,356);

SELECT * FROM user;


INSERT INTO post
(id,content,user_id)
VALUES
(01,"Hello world",1),
(02,"World is greate",2),
(03,"Hello programers",3),
(04,"This is my fisrt post",4);

UPDATE * FROM user
SET followers=600
WHERE id=1;
  
SELECT * FROM post; 

SELECT content, user_id FROM post;

USE instagram;

SELECT * 
FROM user
WHERE followers >=450;

SELECT name, followers
FROM user   -- Starting clause
WHERE followers >=400; -- This WHERE is condition

SELECT max(followers) -- max,count,sum,mini and etc. is pri define function in MySql
FROM user;

SELECT count(following)
FROM user
WHERE following >=200;

SELECT sum(followers)
FROM user;

SET SQL_SAFE_UPDATES = 0; -- Before the updata table run this line

DELETE FROM user
WHERE followers >=500;

-- Alter (to change the schema) Add Colum, DROP Colum, RENAME Table 

ALTER TABLE user
ADD COLUMN city VARCHAR(30) DEFAULT "Indore";	

SELECT * FROM user;

ALTER TABLE user
DROP COLUMN city;

ALTER TABLE instaUser
RENAME TO user;

ALTER TABLE user
CHANGE COLUMN followers subs INT;

SELECT * FROM student
WHERE name="Mona" OR name="Pihu";









