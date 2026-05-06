 
--https://www.aliencoders.org/content/convert-rows-columns-or-transpose-rows-columns-oracle-sql/
--04-Transpose Rows to Columns.sql

CREATE TABLE student_mark 
	(
	Roll_No 	NUMBER,
	Subject		VARCHAR2(20),
	Marks 		NUMBER
	);
	
insert into student_mark VALUES (1212324,'MTH',90);
insert into student_mark VALUES (1212324,'PHY',72);
insert into student_mark VALUES (1212324,'CHE',85);
insert into student_mark VALUES (1212324,'BIO',78);
insert into student_mark VALUES (1212334,'MTH',85);
insert into student_mark VALUES (1212334,'PHY',65);
insert into student_mark VALUES (1212334,'CHE',74);
insert into student_mark VALUES (1212672,'MTH',88);
insert into student_mark VALUES (1212672,'PHY',42);
insert into student_mark VALUES (1212672,'BIO',12);
COMMIT;


SELECT * FROM student_mark;

-- Method 1 ->  Using DECODE  function
SELECT 
	ROLL_NO,
	MAX( DECODE( SUBJECT , 'MTH' , MARKS ) ) AS MTH ,
	MAX( DECODE( SUBJECT , 'PHY' , MARKS ) ) AS PHY ,
	MAX( DECODE( SUBJECT , 'CHE' , MARKS ) ) AS CHE ,
	MAX( DECODE( SUBJECT , 'BIO' , MARKS ) ) AS BIO
FROM 
	student_mark
GROUP BY ROLL_NO ORDER BY 1 ;​

-- Method 2 -> Using CASE​ statement 
SELECT 
	ROLL_NO,
	MAX( CASE WHEN SUBJECT = 'MTH' THEN MARKS END) MTH ,
	MAX( CASE WHEN SUBJECT = 'PHY' THEN MARKS END) PHY ,
	MAX( CASE WHEN SUBJECT = 'CHE' THEN MARKS END) CHE ,
	MAX( CASE WHEN SUBJECT = 'BIO' THEN MARKS END) BIO
FROM 
	student_mark
GROUP BY ROLL_NO ORDER BY 1 ;​

--Method 3 -> Using PIVOT Operator​
--The PIVOT and the UNPIVOT operators were introduced in Oracle version 11g. 
--The PIVOT operator takes data in separate rows, aggregates it and converts it into columns.

SELECT * FROM student_mark
PIVOT (
MAX(MARKS) FOR (SUBJECT) IN ('MTH' AS MTH, 'PHY' AS PHY, 'CHE' AS CHE, 'BIO' AS BIO)
)
ORDER BY 1;

--Method 4 -> Using WITH clause and PIVOT Operator​   
WITH TMP AS (
SELECT ROLL_NO,SUBJECT , MARKS FROM student_mark
)
SELECT * FROM TMP
PIVOT (
MAX(MARKS) FOR (SUBJECT) IN ('MTH' AS MTH, 'PHY' AS PHY, 'CHE' AS CHE, 'BIO' AS BIO)
)
ORDER BY 1;

--Method 5 -> Using WITH clause and Sub-query
WITH TMP AS (
 SELECT ROLL_NO,SUBJECT , MARKS FROM student_mark
)
SELECT Y.ROLL_NO ,
( SELECT TMP.MARKS FROM TMP WHERE TMP.ROLL_NO = Y.ROLL_NO AND TMP.SUBJECT = 'MTH') AS MTH ,
( SELECT TMP.MARKS FROM TMP WHERE TMP.ROLL_NO = Y.ROLL_NO AND TMP.SUBJECT = 'PHY') AS PHY ,
( SELECT TMP.MARKS FROM TMP WHERE TMP.ROLL_NO = Y.ROLL_NO AND TMP.SUBJECT = 'CHE') AS CHE ,
( SELECT TMP.MARKS FROM TMP WHERE TMP.ROLL_NO = Y.ROLL_NO AND TMP.SUBJECT = 'BIO') AS BIO
FROM (SELECT DISTINCT ROLL_NO FROM student_mark ) Y
ORDER BY 1;

-- Method 6 -> Using Multiple Joins
SELECT DISTINCT
	 A.ROLL_NO ,
	 B.MARKS AS MTH ,
	 C.MARKS AS PHY ,
	 D.MARKS AS CHE ,
	 E.MARKS AS BIO
FROM student_mark A
LEFT JOIN student_mark B
ON A.ROLL_NO = B.ROLL_NO AND B.SUBJECT = 'MTH'
LEFT JOIN student_mark C
ON A.ROLL_NO = C.ROLL_NO AND C.SUBJECT = 'PHY'
LEFT JOIN student_mark D
ON A.ROLL_NO = D.ROLL_NO AND D.SUBJECT = 'CHE'
LEFT JOIN student_mark E
ON A.ROLL_NO = E.ROLL_NO AND E.SUBJECT = 'BIO'
ORDER BY 1;

------------------------------------------------



/**************/
CREATE TABLE yearly_sales
(
year number(4),
product varchar2(10),
amount number(12,2)
);

INSERT INTO yearly_sales VALUES (2000,'TV',1000);
INSERT INTO yearly_sales VALUES(2000,'TV',2000);
INSERT INTO yearly_sales VALUES(2001,'AC',5000);
INSERT INTO yearly_sales VALUES(2000,'AC',500);

SELECT * FROM yearly_sales;

SELECT 
year,
SUM(DECODE(product, 'TV', AMOUNT)) AS TV,
SUM(DECODE(product, 'AC', AMOUNT)) AS AC
FROM 
yearly_sales
GROUP BY year ORDER BY 1;

SELECT * FROM yearly_sales
PIVOT(
SUM(AMOUNT)FOR (product) in ('TV' as TV, 'AC' as AC)
) 
ORDER by 1;

