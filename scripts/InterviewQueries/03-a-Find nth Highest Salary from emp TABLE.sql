--Find nth Highest Salary employees from emp TABLE

/****************************/
Using DENSE_RANK
/****************************/
SELECT * FROM
 (SELECT EMPNO, ENAME, DEPTNO, SAL, 
 DENSE_RANK() OVER(ORDER BY SAL) R FROM EMP) WHERE R=7;

/****************************/
Using ROW_NUMBER
/****************************/

SELECT * 
FROM
	(
	SELECT 
		ename, 
		sal, 
		ROW_NUMBER() OVER(ORDER BY sal DESC) r 
	FROM 
		emp
	WHERE 
		sal IS NOT NULL
	) 
where r=&n;