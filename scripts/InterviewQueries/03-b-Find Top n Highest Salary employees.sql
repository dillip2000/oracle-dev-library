--Find Top 5 Highest Salary employees from emp TABLE

SELECT *
FROM emp 
ORDER BY Sal desc
FETCH FIRST 5 ROWS ONLY;


--------------


SELECT * 
FROM
	(
	SELECT 
		ename, 
		sal, 
		DENSE_RANK() OVER(ORDER BY sal DESC) r 
	FROM 
		emp
	) 
where r <6;

/****************************/
--With ROW_NUMBER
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
	) 
WHERE r < 6;

--Using ROWNUM
SELECT * 
FROM
	(
	SELECT 
		ename, 
		sal
	FROM 
		emp
    ORDER BY SAL DESC
	) 
WHERE ROWNUM < 6;

--Using FETCH FIRST
SELECT 
	ename, 
	sal
FROM 
	emp
ORDER BY SAL DESC
FETCH FIRST 5 ROWS ONLY;