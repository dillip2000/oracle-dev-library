/******************************************/
--Function to print Prime Number
/******************************************/

CREATE OR REPLACE FUNCTION prime_num
			(
			p_num NUMBER
			)
			RETURN NUMBER
IS 
	v_flag CHAR(1);
BEGIN
	v_flag:='Y';
	FOR i IN 2..p_num-1 LOOP
		IF mod(p_num,i)= 0 THEN
			v_flag := 'N';
		EXIT;
		END IF;
	END LOOP;
	
	IF v_flag = 'Y' THEN
	RETURN p_num;
	ELSE
	RETURN NULL;
	END IF;
END;
/

/******************************************/
--Function for Prime Number Check
/******************************************/

CREATE OR REPLACE FUNCTION prime_num
			(
			p_num NUMBER
			)
			RETURN CHAR
IS 
	v_flag CHAR(1);
BEGIN
	v_flag:='Y';
	FOR i IN 2..p_num-1 LOOP
		IF mod(p_num,i)= 0 THEN
			v_flag := 'N';
		EXIT;
		END IF;
	END LOOP;	

	RETURN v_flag;	
END;
/
--select prime_num (4) from dual;


/******************************************/
--Print Prime Numbers in between 1 and n
/******************************************/

DECLARE 
	v_num number:=100;
BEGIN
	FOR i IN 1..v_num LOOP
		IF prime_num(i)= 'Y' THEN
			dbms_output.put_line (i);
		END IF;
	END LOOP;
END;

/***********************************/
--Print n number of Prime Numbers
/***********************************/
DECLARE 
	v_num number:=10000;
	v_prime_nos NUMBER :=15;
	v_count NUMBER:=0;
BEGIN
	FOR i IN 1..v_num LOOP
		IF prime_num(i)= 'Y' THEN
			v_count:=v_count+1;
			dbms_output.put_line (i);
			IF v_count = v_prime_nos THEN
				EXIT;
			END IF;
		END IF;
	END LOOP;
END;
/

/******************************************/
--Procedure to Prnt Prime Numbers
/******************************************/

CREATE OR REPLACE PROCEDURE sp_prime
        (
        p_num  NUMBER
        )
AS
v_reminder 	 NUMBER;
v_flag		 CHAR(1):= 'Y';
BEGIN
FOR i IN 2..(p_num-1) LOOP
	v_reminder:= MOD(p_num,i);
	IF v_reminder = 0 THEN 
		v_flag:='N';
		EXIT;
	END IF;
END LOOP;
IF v_flag = 'Y' THEN 
DBMS_OUTPUT.PUT_LINE('PRIME');
ELSE
DBMS_OUTPUT.PUT_LINE('NOT PRIME');
END IF;
END;
/

EXECUTE  SP_PRIME (5);