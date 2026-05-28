-- Question 1
-- Nakendra McEachern

ALTER TABLE PRODUCTLIST
ADD PRICE NUMBER(6,2)

ALTER TABLE PRODUCTLIST
ADD DESCRIPTION VARCHAR2(250)

-- Question 1
-- Nakendra McEachern

--update price data
UPDATE PRODUCTLIST p
SET PRICE =
(
    SELECT s.PRICE
    FROM STOREFRONT s
    WHERE s.PRODUCTCODE = p.PRODUCTCODE
)

--update description data
UPDATE PRODUCTLIST p
SET DESCRIPTION =
(
    SELECT s.DESCRIPTION
    FROM STOREFRONT s
    WHERE s.PRODUCTCODE = p.PRODUCTCODE
)

--check work
SELECT *
FROM PRODUCTLIST

--drop storefront table
DROP TABLE STOREFRONT

-- Question 2
-- Nakendra McEachern

--create chatlog table
CREATE TABLE CHATLOG
(
    CHATID NUMBER(3),
    RECEIVERID NUMBER(3),
    SENDERID NUMBER(3),
    DATESENT DATE,
    CONTENT VARCHAR2(250),

    CONSTRAINT CHATLOG_PK
        PRIMARY KEY (CHATID),

    CONSTRAINT CHATLOG_RECEIVER_FK
        FOREIGN KEY (RECEIVERID)
        REFERENCES USERBASE(USERID),

    CONSTRAINT CHATLOG_SENDER_FK
        FOREIGN KEY (SENDERID)
        REFERENCES USERBASE(USERID)
)
--insert sample data
INSERT INTO CHATLOG
VALUES (1, 101, 102, SYSDATE, 'Hey, want to play tonight?')

INSERT INTO CHATLOG
VALUES (2, 102, 101, SYSDATE, 'Sure, I will be online at 8.')

INSERT INTO CHATLOG
VALUES (4, 104, 105, SYSDATE, 'Good game yesterday!')

INSERT INTO CHATLOG
VALUES (5, 105, 104, SYSDATE, 'Thanks! Let’s play again.')

--check work
SELECT *
FROM CHATLOG

-- Question 3
-- Nakendra McEachern

--create friendslist table
CREATE TABLE FRIENDSLIST
(
    USERID NUMBER(3),
    FRIENDID NUMBER(3),

    CONSTRAINT FRIENDSLIST_PK
        PRIMARY KEY (USERID, FRIENDID),

    CONSTRAINT FRIENDSLIST_USER_FK
        FOREIGN KEY (USERID)
        REFERENCES USERBASE(USERID),

    CONSTRAINT FRIENDSLIST_FRIEND_FK
        FOREIGN KEY (FRIENDID)
        REFERENCES USERBASE(USERID)
)

--insert sample data into friendslist table
INSERT INTO FRIENDSLIST
VALUES (101, 102)

INSERT INTO FRIENDSLIST
VALUES (101, 103)

INSERT INTO FRIENDSLIST
VALUES (102, 104)

INSERT INTO FRIENDSLIST
VALUES (103, 105)

INSERT INTO FRIENDSLIST
VALUES (104, 101)

--check work
SELECT *
FROM FRIENDSLIST

-- Question 4
-- Nakendra McEachern

--create wishlist table
CREATE TABLE WISHLIST
(
    USERID NUMBER(3),
    PRODUCTCODE VARCHAR2(5),
    POSITION NUMBER(3),

    CONSTRAINT WISHLIST_PK
        PRIMARY KEY (USERID, PRODUCTCODE),

    CONSTRAINT WISHLIST_USER_FK
        FOREIGN KEY (USERID)
        REFERENCES USERBASE(USERID),

    CONSTRAINT WISHLIST_PRODUCT_FK
        FOREIGN KEY (PRODUCTCODE)
        REFERENCES PRODUCTLIST(PRODUCTCODE)
)

--insert sample data into wishlist table
INSERT INTO WISHLIST
VALUES (101, 'GAME1', 1)

INSERT INTO WISHLIST
VALUES (101, 'GAME2', 2)

INSERT INTO WISHLIST
VALUES (102, 'GAME3', 1)

INSERT INTO WISHLIST
VALUES (103, 'GAME4', 1)

INSERT INTO WISHLIST
VALUES (104, 'RPG10', 1)

--Question 5
--Nakendra McEachern

--create userprofile table

CREATE TABLE USERPROFILE (
    USERID NUMBER(3),
    IMAGEFILE VARCHAR2(250),
    DESCRIPTION VARCHAR2(250),
    CONSTRAINT USERPROFILE_PK PRIMARY KEY (USERID),
    CONSTRAINT USERPROFILE_FK FOREIGN KEY (USERID)
        REFERENCES USERBASE(USERID)
);

--insert userprofile sample data-create script

INSERT INTO USERPROFILE VALUES (101, 'images/user101.jpg', 'Casual gamer who enjoys RPGs.');
INSERT INTO USERPROFILE VALUES (102, 'images/user102.jpg', 'Loves puzzle and strategy games.');
INSERT INTO USERPROFILE VALUES (103, 'images/user103.jpg', 'Competitive multiplayer player.');
INSERT INTO USERPROFILE VALUES (104, 'images/user104.jpg', 'Fan of adventure games.');
INSERT INTO USERPROFILE VALUES (105, 'images/user105.jpg', 'Enjoys retro and indie games.');
INSERT INTO USERPROFILE VALUES (106, 'images/user106.jpg', 'New player exploring VaporGames.');
INSERT INTO USERPROFILE VALUES (107, 'images/user107.jpg', 'Likes sports and racing games.');
INSERT INTO USERPROFILE VALUES (108, 'images/user108.jpg', 'Achievement hunter.');
INSERT INTO USERPROFILE VALUES (109, 'images/user109.jpg', 'Enjoys co-op games.');
INSERT INTO USERPROFILE VALUES (110, 'images/user110.jpg', 'Game collector and reviewer.');

--Question 6
--Nakendra McEachern

--create securityquestion table
CREATE TABLE SECURITYQUESTION (
    QUESTIONID NUMBER,
    USERID NUMBER(3),
    QUESTION VARCHAR2(250),
    ANSWER VARCHAR2(250),
    CONSTRAINT SECURITYQUESTION_PK PRIMARY KEY (QUESTIONID),
    CONSTRAINT SECURITYQUESTION_FK FOREIGN KEY (USERID)
        REFERENCES USERBASE(USERID)
);

--insert sample data for securityquestion table
INSERT INTO SECURITYQUESTION VALUES (1, 101, 'What was your first pet name?', 'Buddy');
INSERT INTO SECURITYQUESTION VALUES (2, 102, 'What city were you born in?', 'Richmond');
INSERT INTO SECURITYQUESTION VALUES (3, 103, 'What is your favorite game?', 'VaporQuest');
INSERT INTO SECURITYQUESTION VALUES (4, 104, 'What was your school mascot?', 'Tigers');
INSERT INTO SECURITYQUESTION VALUES (5, 105, 'What is your favorite color?', 'Blue');
INSERT INTO SECURITYQUESTION VALUES (6, 106, 'What was your first car?', 'Honda');
INSERT INTO SECURITYQUESTION VALUES (7, 107, 'What is your mother’s maiden name?', 'Smith');
INSERT INTO SECURITYQUESTION VALUES (8, 108, 'What street did you grow up on?', 'Oak Street');
INSERT INTO SECURITYQUESTION VALUES (9, 109, 'What is your favorite food?', 'Pizza');
INSERT INTO SECURITYQUESTION VALUES (10, 110, 'What was your childhood nickname?', 'Ace');

--Question 7
--Nakendra McEachern

--create communityrules table
CREATE TABLE COMMUNITYRULES (
    RULENUM NUMBER(3),
    TITLE VARCHAR2(250),
    DESCRIPTION VARCHAR2(250),
    SEVERITYPOINT NUMBER(4),
    CONSTRAINT COMMUNITYRULES_PK PRIMARY KEY (RULENUM)
);


--insert sample data into communityrules table, script 

INSERT INTO COMMUNITYRULES VALUES (1, 'Respect Others', 'Users must treat others respectfully.', 100);
INSERT INTO COMMUNITYRULES VALUES (2, 'No Harassment', 'Harassment or bullying is not allowed.', 200);
INSERT INTO COMMUNITYRULES VALUES (3, 'No Hate Speech', 'Hateful language is prohibited.', 300);
INSERT INTO COMMUNITYRULES VALUES (4, 'No Spamming', 'Users may not flood chats or forums.', 75);
INSERT INTO COMMUNITYRULES VALUES (5, 'No Cheating', 'Cheating or exploiting games is not allowed.', 250);
INSERT INTO COMMUNITYRULES VALUES (6, 'No Impersonation', 'Users may not pretend to be someone else.', 150);
INSERT INTO COMMUNITYRULES VALUES (7, 'Safe Content', 'Users may not post unsafe or harmful content.', 275);
INSERT INTO COMMUNITYRULES VALUES (8, 'No Scamming', 'Fraud or scam attempts are prohibited.', 300);
INSERT INTO COMMUNITYRULES VALUES (9, 'Appropriate Names', 'Usernames must follow community standards.', 80);
INSERT INTO COMMUNITYRULES VALUES (10, 'Report Abuse', 'Users should report harmful behavior.', 50);

--Question 8
--Nakendra McEachern

--create infractions table
CREATE TABLE INFRACTIONS (
    INFRACTIONID NUMBER,
    USERID NUMBER(3),
    RULENUM NUMBER(3),
    DATEASSIGNED DATE,
    PENALTY VARCHAR2(250),
    CONSTRAINT INFRACTIONS_PK PRIMARY KEY (INFRACTIONID),
    CONSTRAINT INFRACTIONS_USER_FK FOREIGN KEY (USERID)
        REFERENCES USERBASE(USERID),
    CONSTRAINT INFRACTIONS_RULE_FK FOREIGN KEY (RULENUM)
        REFERENCES COMMUNITYRULES(RULENUM)
);

--insert sample date into the infractions table-script

INSERT INTO INFRACTIONS VALUES (1, 101, 4, DATE '2026-05-01', 'Warning');
INSERT INTO INFRACTIONS VALUES (2, 102, 1, DATE '2026-05-02', 'Warning');
INSERT INTO INFRACTIONS VALUES (3, 103, 5, DATE '2026-05-03', 'One day suspension');
INSERT INTO INFRACTIONS VALUES (4, 104, 2, DATE '2026-05-04', 'Three day suspension');
INSERT INTO INFRACTIONS VALUES (5, 105, 9, DATE '2026-05-05', 'Username change required');
INSERT INTO INFRACTIONS VALUES (6, 106, 6, DATE '2026-05-06', 'Warning');
INSERT INTO INFRACTIONS VALUES (7, 107, 8, DATE '2026-05-07', 'Account review');
INSERT INTO INFRACTIONS VALUES (8, 108, 3, DATE '2026-05-08', 'Seven day suspension');
INSERT INTO INFRACTIONS VALUES (9, 109, 7, DATE '2026-05-09', 'Content removed');
INSERT INTO INFRACTIONS VALUES (10, 110, 4, DATE '2026-05-10', 'Warning');

--Question 9
--Nakendra McEachern

--create usersupport table

CREATE TABLE USERSUPPORT (
    TICKETID NUMBER,
    EMAIL VARCHAR2(250),
    ISSUE VARCHAR2(250),
    DATESUBMITTED DATE,
    DATEUPDATED DATE,
    STATUS VARCHAR2(250),
    CONSTRAINT USERSUPPORT_PK PRIMARY KEY (TICKETID)
);


--insert sample data into the usersupport table, script

INSERT INTO USERSUPPORT VALUES (1, 'user101@email.com', 'Cannot reset password.', DATE '2026-05-01', DATE '2026-05-02', 'NEW');
INSERT INTO USERSUPPORT VALUES (2, 'user102@email.com', 'Game purchase not showing.', DATE '2026-05-02', DATE '2026-05-03', 'IN PROGRESS');
INSERT INTO USERSUPPORT VALUES (3, 'user103@email.com', 'Profile picture will not upload.', DATE '2026-05-03', DATE '2026-05-04', 'CLOSED');
INSERT INTO USERSUPPORT VALUES (4, 'user104@email.com', 'Account locked.', DATE '2026-05-04', DATE '2026-05-05', 'NEW');
INSERT INTO USERSUPPORT VALUES (5, 'user105@email.com', 'Need refund help.', DATE '2026-05-05', DATE '2026-05-06', 'IN PROGRESS');
INSERT INTO USERSUPPORT VALUES (6, 'user106@email.com', 'Cannot change email.', DATE '2026-05-06', DATE '2026-05-07', 'CLOSED');
INSERT INTO USERSUPPORT VALUES (7, 'user107@email.com', 'Missing achievement.', DATE '2026-05-07', DATE '2026-05-08', 'NEW');
INSERT INTO USERSUPPORT VALUES (8, 'user108@email.com', 'Report player issue.', DATE '2026-05-08', DATE '2026-05-09', 'IN PROGRESS');
INSERT INTO USERSUPPORT VALUES (9, 'user109@email.com', 'Download error.', DATE '2026-05-09', DATE '2026-05-10', 'NEW');
INSERT INTO USERSUPPORT VALUES (10, 'user110@email.com', 'Billing question.', DATE '2026-05-10', DATE '2026-05-11', 'CLOSED');

--Question10
--Nakendra McEachern

--unique questions from securityquestion table
CREATE VIEW UNIQUE_SECURITY_QUESTIONS AS
SELECT DISTINCT QUESTION
FROM SECURITYQUESTION;

--create open_support_tickets view
CREATE VIEW OPEN_SUPPORT_TICKETS AS
SELECT TICKETID, EMAIL, ISSUE, DATEUPDATED
FROM USERSUPPORT
WHERE STATUS IN ('NEW', 'IN PROGRESS')
ORDER BY DATEUPDATED;






