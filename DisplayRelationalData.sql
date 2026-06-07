-- DisplayRelationalData.sql
-- Nakendra McEachern

-- Question 1
SELECT u.username,
MIN(r.rating) AS lowest_rating
FROM userbase u
JOIN reviews r
ON u.userid = r.userid
GROUP BY u.username;

-- Question 2
SELECT u.email,
s.question,
s.answer
FROM userbase u
JOIN securityquestion s
ON u.userid = s.userid;

-- Question 3
SELECT u.firstname,
u.email,
u.walletfunds
FROM userbase u
LEFT JOIN wishlist w
ON u.userid = w.userid
WHERE w.userid IS NULL;

-- Question 4
SELECT u.username,
COUNT(o.productcode) AS number_of_products_ordered
FROM userbase u
JOIN orders o
ON u.userid = o.userid
GROUP BY u.username;

-- Question 5
SELECT u.username,
FLOOR(MONTHS_BETWEEN(SYSDATE, u.birthday) / 12) AS age
FROM userbase u
JOIN orders o
ON u.userid = o.userid
WHERE o.purchasedate >= ADD_MONTHS(SYSDATE, -6);

-- Question 6
SELECT u.username,
u.birthday
FROM userbase u
JOIN friendslist f
ON u.userid = f.userid
GROUP BY u.username,
u.birthday
HAVING COUNT(f.friendid) =
(
SELECT MAX(friend_count)
FROM
(
SELECT COUNT(friendid) AS friend_count
FROM friendslist
GROUP BY userid
)
);

-- Question 7
SELECT p.productname,
p.releasedate,
p.price,
pl.description
FROM products p
JOIN productlist pl
ON p.productcode = pl.productcode
JOIN wishlist w
ON p.productcode = w.productcode;

-- Question 8
SELECT p.productname,
MAX(r.rating) AS highest_rating,
COUNT(r.rating) AS number_of_reviews
FROM products p
JOIN reviews r
ON p.productcode = r.productcode
GROUP BY p.productname
ORDER BY highest_rating DESC;

-- Question 9
CREATE OR REPLACE VIEW vw_product_ratings AS
SELECT p.productname,
p.genre,
r.rating
FROM products p
JOIN reviews r
ON p.productcode = r.productcode
WHERE r.rating IN (1, 5)
ORDER BY r.rating ASC;

-- Question 10
SELECT p.genre,
COUNT(o.productcode) AS count_of_products_ordered
FROM products p
JOIN orders o
ON p.productcode = o.productcode
GROUP BY p.genre
ORDER BY p.genre;

-- Question 11
CREATE OR REPLACE VIEW vw_publisher_stats AS
SELECT p.publisher,
AVG(p.price) AS average_price,
SUM(ul.hoursplayed) AS total_hours_played
FROM products p
JOIN userlibrary ul
ON p.productcode = ul.productcode
GROUP BY p.publisher;

-- Question 12
SELECT p.publisher,
SUM(o.price) AS total_money_spent
FROM products p
JOIN orders o
ON p.productcode = o.productcode
GROUP BY p.publisher
ORDER BY total_money_spent DESC;

-- Question 13
SELECT t.ticketid,
u.username,
t.email,
t.issue
FROM tickets t
LEFT JOIN userbase u
ON t.email = u.email
WHERE t.status IN ('NEW', 'IN PROGRESS')
ORDER BY t.dateupdated DESC;

-- Question 14
SELECT u.username,
COUNT(t.ticketid) AS ticket_count
FROM userbase u
JOIN tickets t
ON u.email = t.email
GROUP BY u.username;

-- Question 15
SELECT u.userid,
u.email
FROM userbase u
JOIN tickets t
ON u.email = t.email
WHERE UPPER(u.email) LIKE '%' || UPPER(u.firstname) || '%'
OR UPPER(u.email) LIKE '%' || UPPER(u.lastname) || '%'
OR UPPER(u.email) LIKE '%' || UPPER(u.firstname || u.lastname) || '%';

-- Question 16
SELECT t.email
FROM tickets t
LEFT JOIN userbase u
ON t.email = u.email
WHERE t.status IN ('NEW', 'IN PROGRESS')
AND u.email IS NULL;

-- Question 17
SELECT t.ticketid,
u.firstname,
u.lastname,
u.username
FROM tickets t
JOIN userbase u
ON UPPER(t.issue) LIKE '%' || UPPER(u.username) || '%';

-- Question 18
SELECT u.username,
u.password
FROM userbase u
JOIN tickets t
ON u.email = t.email;

-- Question 19
CREATE OR REPLACE VIEW vw_recent_penalties AS
SELECT u.username,
i.dateassigned,
i.penalty
FROM userbase u
JOIN infractions i
ON u.userid = i.userid
WHERE i.penalty IS NOT NULL
AND i.dateassigned >= ADD_MONTHS(SYSDATE, -1);

-- Question 20
SELECT u.username,
u.email
FROM userbase u
WHERE MONTHS_BETWEEN(SYSDATE, u.birthday) / 12 >= 18
AND NOT EXISTS
(
SELECT 1
FROM infractions i
WHERE i.userid = u.userid
AND i.dateassigned >= ADD_MONTHS(SYSDATE, -4)
);

-- Question 21
SELECT u.username,
i.dateassigned,
i.rulenum || ' ' || c.title AS full_guideline_name
FROM userbase u
JOIN infractions i
ON u.userid = i.userid
JOIN communityrules c
ON i.rulenum = c.rulenum;

-- Question 22
SELECT u.userid,
u.username,
u.email,
SUM(c.severitypoint) AS total_severity_points
FROM userbase u
JOIN infractions i
ON u.userid = i.userid
JOIN communityrules c
ON i.rulenum = c.rulenum
GROUP BY u.userid,
u.username,
u.email;

-- Question 23
SELECT c.title,
c.description,
i.penalty
FROM infractions i
JOIN communityrules c
ON i.rulenum = c.rulenum;

-- Question 24
SELECT u.username,
COUNT(i.infractionid) AS infraction_count
FROM userbase u
JOIN infractions i
ON u.userid = i.userid
GROUP BY u.username
HAVING COUNT(i.infractionid) >= 15;
