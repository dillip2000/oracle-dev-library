
DECLARE
	p_string VARCHAR2(50) := 'DILLIP';
BEGIN
	FOR i in 1..LENGTH(p_string)
	LOOP
		DBMS_OUTPUT.PUT_LINE(SUBSTR (p_string,i,1));
	END LOOP;
END;
/

OUTPUT:
---------
D
I
L
L
I
P

--Do This
--Show Pattern Like this
OUTPUT:
---------
D
DI
DIL
DILL
DILLI
DILLIP
