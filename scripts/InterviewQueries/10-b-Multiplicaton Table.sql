--Multiplication Table

CREATE OR REPLACE PROCEDURE multiplication_table
							(
							p_num NUMBER
							)
IS
BEGIN
	FOR i IN 1..10 LOOP
		DBMS_OUTPUT.PUT_LINE(p_num || ' * ' || i ||' = ' || p_num * i);
	END LOOP;
END;
/

SET SERVEROUTPUT ON;

EXECUTE multiplication_table(5); 
