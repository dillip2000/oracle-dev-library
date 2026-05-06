/******************************************/
--Show the following Star(*) Pattern
*
**
***
****
*****
******
/******************************************/

DECLARE
	n NUMBER:=5;
BEGIN
	FOR i IN 1..n
	LOOP
		FOR j IN 1..i
		LOOP
			DBMS_OUTPUT.PUT('*');
		END LOOP;
		DBMS_OUTPUT.NEW_LINE;
	END LOOP;
END;
/

/******************************************/
--Show the following Star(*) Pattern
*****
****
***
**
*
/******************************************/

DECLARE
	n NUMBER:=5;
BEGIN
	FOR i IN REVERSE 1..n
	LOOP
		FOR j IN 1..i
		LOOP
			DBMS_OUTPUT.PUT('*');
		END LOOP;
		DBMS_OUTPUT.NEW_LINE;
	END LOOP;
END;
/

/******************************************/
--Show the following Star(*) Pattern
*
**
***
****
*****
****
***
**
*
/******************************************/

DECLARE
	n NUMBER:=5;
BEGIN
	FOR i IN 1..n
	LOOP
		FOR j IN 1..i
		LOOP
			DBMS_OUTPUT.PUT('*');
		END LOOP;
		DBMS_OUTPUT.NEW_LINE;
	END LOOP;
	
	FOR i IN REVERSE 1..n-1
	LOOP
		FOR j IN 1..i
		LOOP
			DBMS_OUTPUT.PUT('*');
		END LOOP;
		DBMS_OUTPUT.NEW_LINE;
	END LOOP;
END;
/

/******************************************/
--Show the following Star(*) Pattern
*****
****
***
**
*
**
***
****
/******************************************/


DECLARE
	n NUMBER:=5;
BEGIN
	FOR i IN REVERSE 1..n
	LOOP
		FOR j IN 1..i
		LOOP
			DBMS_OUTPUT.PUT('*');
		END LOOP;
		DBMS_OUTPUT.NEW_LINE;
	END LOOP;
	
	FOR i IN 1..n-1
	LOOP
		FOR j IN 2..i
		LOOP
			DBMS_OUTPUT.PUT('*');
		END LOOP;
		DBMS_OUTPUT.NEW_LINE;
	END LOOP;
END;
/

/******************************************/
--Procedure to pass number to show star pattern
/******************************************/

CREATE OR REPLACE PROCEDURE string_pattern
							(
							p_num number
							)
IS
BEGIN							
	FOR i IN 1..p_num
	LOOP
		FOR j IN 1..i
		LOOP
			DBMS_OUTPUT.PUT('*');
		END LOOP;
	DBMS_OUTPUT.NEW_LINE;
	END LOOP;
END;
/

EXECUTE string_pattern (4);

OUTPUT:
-------
*
**
***
****


CREATE OR REPLACE PROCEDURE length_string_pattern
				(
				p_string VARCHAR2
				)
IS
BEGIN
	FOR i in 1..LENGTH(p_string)
	LOOP
		DBMS_OUTPUT.PUT_LINE(SUBSTR (p_string,i,1));
	END LOOP;
END;
/

EXECUTE length_string_pattern ('ADU');
-------------------------------
create or replace PROCEDURE sp_string_pattern1
   (
   pi_string varchar2
   )   
as
begin
for i in 1..length(pi_string)loop
dbms_output.put_line(substr(pi_string,1,i));
end loop;
end;
/

EXECUTE sp_string_pattern1 ('Lopa');
------------------------------
--STAR PATTERN USING LPAD
--------------------------------
DECLARE
	p_num  NUMBER :=10;
BEGIN
	FOR i IN 1..p_num LOOP 
		DBMS_OUTPUT.PUT_LINE(LPAD('*',i,'*'));
	END LOOP;
END;
/
