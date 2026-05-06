--Display Employee Details with a column showing 
--MAX salary of the department that employee belongs to

--**************************************************
--Method 1
--The subquery in the select will run as many time the number of records returned
--**************************************************
SELECT 
    EMPNO,
    ENAME,
    SAL,
    DEPTNO,
    (SELECT MAX(SAL) FROM EMP e1 WHERE e1.deptno=e.deptno) max_dept_sal  
FROM
 EMP e;
 
--************************************************** 
--Method 2 : Using Group BY Clause
--Using subquery in the FROM clause
--This is better than Method-1
--**************************************************
 SELECT 
    EMPNO,
    ENAME,
    SAL,
    e.DEPTNO,
    e1.max_dept_sal 
FROM
 EMP e,
 (SELECT deptno, max(sal) max_dept_sal FROM emp GROUP BY deptno) e1
  WHERE e1.deptno=e.deptno;

--**************************************************
--Method 3 : Using With Clause
--This is similar to Method 2 
--**************************************************
WITH e1 AS 
 (SELECT deptno, max(sal) max_dept_sal FROM emp GROUP BY deptno)
 SELECT 
    EMPNO,
    ENAME,
    SAL,
    e.DEPTNO,
   e1.max_dept_sal 
FROM
 EMP e,
 e1
  WHERE e1.deptno=e.deptno;

--**************************************************  
--Method 4 : Using Analytical Function
--This is better one from Performance Perspective
--We are avoiding subquery here
--**************************************************
SELECT 
    EMPNO,
    ENAME,
    SAL,
    DEPTNO,
    MAX(sal) OVER (PARTITION BY deptno) AS max_dept_sal  
FROM
 EMP e;
    