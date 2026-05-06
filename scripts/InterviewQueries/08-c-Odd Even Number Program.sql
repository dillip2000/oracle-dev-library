/******************************************/
--Function to print Odd or Even Number
/******************************************/

CREATE OR REPLACE FUNCTION odd_number
			(
			p_num NUMBER
			)
			RETURN CHAR
IS 
BEGIN
	IF MOD(p_num,2) = 1 THEN
		RETURN 'Y';
	ELSE
		RETURN 'N';
	END IF;
END;
/

SELECT odd_number(10) FROM DUAL;

SELECT odd_number(33) FROM DUAL;