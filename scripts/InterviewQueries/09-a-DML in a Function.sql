CREATE OR REPLACE FUNCTION test_fun 
RETURN number 
AS
BEGIN
UPDATE emp 
       SET
	   sal = sal;
RETURN 1;
END;
/
--RESULT--
--ORA-14551: cannot perform a DML operation inside a query 
--ORA-06512: at "HR.TEST_FUN", line 4
--14551. 00000 -  "cannot perform a DML operation inside a query "
--*Cause:    DML operation like insert, update, delete or select-for-update
           cannot be performed inside a query or under a PDML slave.
--*Action:   Ensure that the offending DML operation is not performed or
 --          use an autonomous transaction to perform the DML operation within
--           the query or PDML slave.
