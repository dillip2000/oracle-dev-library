--CONNECT BY clause 
--If a table contains hierarchical data, then you can select rows in a 
--hierarchical order using the hierarchical query clause (START WITH condition1) 
--CONNECT BY condition2 
--The START WITH clause is optional and specifies the rows that are the root(s) of the 
--hierarchical query. If you omit this clause, then Oracle uses all rows in the
-- table as root rows. The START WITH condition can contain a subquery, but it
-- cannot contain a scalar subquery expression. 
--The CONNECT BY clause specifies the relationship between parent rows and 
--child rows of the hierarchy. The connect_by_condition can be any condition,
-- however, it must use the PRIOR operator to refer to the parent row. 
--Restriction on the CONNECT BY clause: The connect_by_condition cannot 
--ontain a regular subquery or a scalar subquery expression. 
--The PRIOR operator to refer to the parent row can be used as following: 
--LEVEL refers to a pseudocolumn in Oracle which is used in a hierarchical 
--query to identify the hierarchy level in numeric format. For each row 
--returned by a hierarchical query, the LEVEL pseudocolumn returns 1 for 
--a root row, 2 for a child of a root, and so on.

select e.empno, e.ename, e.mgr, level from emp e
   start with e.mgr is null  
   connect by prior e.empno = e.mgr;

EMPNO ENAME        MGR      LEVEL
-----  ----------      -----      ----------
 7839 KING                          1
 7566 JONES       7839          2
 7788 SCOTT       7566          3
 7876 ADAMS      7788          4
 7902 FORD        7566          3
 7369 SMITH       7902          4
 7698 BLAKE       7839          2
 7499 ALLEN       7698          3
 7521 WARD       7698          3
 7654 MARTIN     7698          3
 7844 TURNER     7698          3
 7900 JAMES       7698          3
 7782 CLARK       7839          2
 7934 MILLER      7782          3 

--Print 1 t0 9
select level from dual connect by level < 10;

--Print 20 date from today 
select level, sysdate+level-1 from dual connect by level < 21;

--Print back ward 20 date from today
select level, sysdate-level+1 from dual connect by level < 21;

--Multiplication of 5
select ' 5 * ' || level || ' = ' || 5*level from dual connect by level<11;
