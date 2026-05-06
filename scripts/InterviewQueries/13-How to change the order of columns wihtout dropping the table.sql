How to change the order of columns wihtout dropping the table?
--https://www.youtube.com/watch?v=xoECRn1opnc
--video no-17
--Shuffling the coloumns WITHOUT DROPING TABLE by using Invisible coloumns.

CREATE TABLE emp_table
		(
			emp_id NUMBER,
			emp_name VARCHAR2 (50),
			emp_address VARCHAR2 (50)
		);
		
ALTER TABLE emp_table ADD sal NUMBER (10);
INSERT INTO emp_table VALUES (100, 'LOPA','DOWNINGTOWN ', 10000);	
SELECT * FROM emp_table;
DESC emp_table; --(TO CHECK THE ODER OF THE COLOUMN)

--WE WILL USE THE INVISIBLE COLOUMN ON emp_address
--SO THAT THE SAL COLOUMN WILL COME TO THE 3RD POSITION
ALTER TABLE emp_table MODIFY emp_address INVISIBLE;
DESC emp_table; --(TO CHECK THE ODER OF THE COLOUMN)
SELECT * FROM emp_table;
--MAKE THE emp_address COLOUMN VIVIBLE SO THAT IT
--CAN BE BACK VISIBLE IN THE TABLE AND WILL TAKE THE 4TH POSITION
ALTER TABLE emp_table MODIFY emp_address VISIBLE;
DESC emp_table; --(TO CHECK THE ODER OF THE COLOUMN)
SELECT * FROM emp_table;


--We can check column Order in the Table
SELECT
	table_name,
	column_name,
	column_id
FROM
	USER_TAB_COLUMNS
WHERE table_name='EMP_TABLE';

