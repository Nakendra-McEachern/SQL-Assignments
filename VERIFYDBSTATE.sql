-- Nakendra McEachern
-- Question 1

SELECT USER_ID,
       USERNAME,
       CREATED,
       PASSWORD_CHANGE_DATE
FROM USER_USERS;

-- Nakendra McEachern
-- Question 2

SELECT *
FROM USER_TABLES;

-- Nakendra McEachern
-- Question 3A

DESCRIBE ORDERS;

-- Nakendra McEachern
-- Question 3A

DESCRIBE ORDERS;

-- Nakendra McEachern
-- Question 3B

DESCRIBE PRODUCTLIST;

-- Nakendra McEachern
-- Question 3C

DESCRIBE REVIEWS;

-- Nakendra McEachern
-- Question 3D

DESCRIBE STOREFRONT;

-- Nakendra McEachern
-- Question 3E

DESCRIBE USERBASE;

-- Nakendra McEachern
-- Question 3F

DESCRIBE USERLIBRARY;

-- Nakendra McEachern
-- Question 4A

SELECT *
FROM ORDERS;

-- Nakendra McEachern
-- Question 4B

SELECT *
FROM PRODUCTLIST;

-- Nakendra McEachern
-- Question 4C

SELECT *
FROM REVIEWS;

-- Nakendra McEachern
-- Question 4D

SELECT *
FROM STOREFRONT;

-- Nakendra McEachern
-- Question 4E

SELECT *
FROM USERBASE;

-- Nakendra McEachern
-- Question 4F

SELECT *
FROM USERLIBRARY;

-- Nakendra McEachern
-- Question 5

SELECT TABLE_NAME,
       CONSTRAINT_NAME,
       CONSTRAINT_TYPE,
       STATUS
FROM USER_CONSTRAINTS;

-- Nakendra McEachern
-- Question 6

SELECT VIEW_NAME,
       TEXT
FROM USER_VIEWS;

-- Nakendra McEachern
-- Question 7

SELECT USERNAME
FROM USERBASE
ORDER BY USERNAME ASC;

-- Nakendra McEachern
-- Question 8

SELECT FIRSTNAME,
       LASTNAME,
       USERNAME,
       PASSWORD,
       EMAIL
FROM USERBASE
WHERE EMAIL LIKE '%yahoo%';

-- Nakendra McEachern
-- Question 9

SELECT USERNAME,
       BIRTHDAY,
       WALLETFUNDS
FROM USERBASE
WHERE WALLETFUNDS < 25;

-- Nakendra McEachern
-- Question 10

SELECT USERID,
       PRODUCTCODE
FROM USERLIBRARY
WHERE HOURSPLAYED > 100;

-- Nakendra McEachern
-- Question 11

SELECT PRODUCTCODE
FROM USERLIBRARY
WHERE HOURSPLAYED < 10;

-- Nakendra McEachern
-- Question 12

SELECT DISTINCT PUBLISHER
FROM PRODUCTLIST;

-- Nakendra McEachern
-- Question 13

SELECT PRODUCTNAME,
       RELEASEDATE,
       PUBLISHER,
       GENRE
FROM PRODUCTLIST
ORDER BY GENRE ASC;

-- Nakendra McEachern
-- Question 14

SELECT PRODUCTCODE,
       PUBLISHER
FROM PRODUCTLIST
WHERE GENRE = 'Strategy';

-- Nakendra McEachern
-- Question 15

SELECT PRODUCTCODE,
       DESCRIPTION,
       PRICE
FROM STOREFRONT
WHERE PRICE > 25
ORDER BY PRICE DESC;

-- Nakendra McEachern
-- Question 16

SELECT INVENTORYID,
       PRICE
FROM STOREFRONT
ORDER BY PRICE ASC;

-- Nakendra McEachern
-- Question 17

SELECT PRODUCTCODE,
       REVIEW
FROM REVIEWS
WHERE RATING = 1;

-- Nakendra McEachern
-- Question 18

SELECT PRODUCTCODE,
       REVIEW
FROM REVIEWS
WHERE RATING >= 4;

-- Nakendra McEachern
-- Question 19

SELECT DISTINCT USERID
FROM ORDERS;

-- Nakendra McEachern
-- Question 20

SELECT *
FROM ORDERS
ORDER BY PURCHASEDATE ASC;
