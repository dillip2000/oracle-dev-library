SELECT * from
(select ename, empno, sal, deptno, avg(sal)over(partition by deptno) avg_dept_sal
from emp) e
where sal > avg_dept_sabl;





/*******************************/
select * from emp e1,
(select deptno, avg(sal) avg_sal from emp group by deptno)e2
where
e1.deptno=e2.deptno
and
e1.sal > e2.avg_sal;