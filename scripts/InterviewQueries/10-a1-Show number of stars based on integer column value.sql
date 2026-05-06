
SELECT
	LPAD('*',2,'*')
FROM DUAL;


SELECT
	RPAD('*',2,'*')
FROM DUAL;


CREATE OR REPLACE FUNCTION fun_stars
		(
		p_num NUMBER
		)
RETURN VARCHAR2
IS
v_str VARCHAR2(100) := NULL;
BEGIN
FOR i IN 1..p_num
	LOOP
		v_str := v_str || '*';
	END LOOP;
RETURN v_str;
END;
/

DECLARE
	p_num NUMBER(2) := 4;
    v_str VARCHAR2(100) := NULL;
BEGIN
	FOR i IN 1..p_num
	LOOP
		v_str := v_str || '*';
	END LOOP;
    DBMS_OUTPUT.PUT_LINE(v_str);
END;
/

SELECT fun_stars (1) FROM DUAL;