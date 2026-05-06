
--Table created with data
CREATE TABLE emp_dummy 
AS 
SELECT * FROM emp;

--Table created without data
CREATE TABLE emp_dummy 
AS 
SELECT * FROM emp WHERE 1=2;