--Deleting duplicate rows
--No primary key
DROP TABLE dup_demo;

CREATE TABLE dup_demo
(
empno	NUMBER(3),
fname	VARCHAR2(10),
lname	VARCHAR2(10)
);

Insert Into dup_demo Values(100,'DINESH','PATEL');
Insert Into dup_demo Values(100,'DINESH','PATEL');
Insert Into dup_demo Values(100,'DINESH','PATEL');
Insert Into dup_demo Values(101,'DINESH','SAMAL');
Insert Into dup_demo Values(102,'MANISH','BEHERA');
Insert Into dup_demo Values(102,'MANISH','BEHERA');
Insert Into dup_demo Values(100,'MANISH','BEHERA');
COMMIT;

SELECT * FROM DUP_DEMO;

--Check Duplicate Records using ROW_NUMBER (ANALYTICAL FUNCTION)
SELECT
  *
FROM
	dup_demo 
WHERE rowid IN
(SELECT rowid FROM 
(SELECT 
	rowid rwid,
	empno,
	fname,
	lname,
	ROW_NUMBER() OVER (PARTITION BY empno,fname,lname ORDER BY empno) rn
FROM   dup_demo

 )
	  where  rn>1
);