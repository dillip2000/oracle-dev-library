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

SELECT * FROM dup_demo;

--Check Duplicate Records with ROWID and MAX function
--Select duplicate records based on empno, fname, lname
SELECT * FROM dup_demo WHERE ROWID NOT IN
	(SELECT MAX(ROWID) FROM DUP_DEMO GROUP BY empno,fname,lname);

--Check Duplicate Records with ROWID and MIN function
--Delete duplicate records based on empno, fname, lname
DELETE FROM dup_demo WHERE ROWID NOT IN
	(SELECT MIN(ROWID) FROM DUP_DEMO GROUP BY empno,fname,lname);


--Check Duplicate Records without ROWID
--Using GROUP BY
SELECT
  empno,fname,lname
FROM
	dup_demo 
GROUP BY 
	empno,fname,lname
HAVING COUNT(*) > 1;

----Delete Rows without row id

DELETE from dup_demo
GROUP BY 
	empno,fname,lname
HAVING COUNT(*) > 1;