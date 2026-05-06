--display the employees manager

SELECT e.ename, e.empno, e.deptno, m.ename from emp e, emp m
where e.mgr=m.empno;