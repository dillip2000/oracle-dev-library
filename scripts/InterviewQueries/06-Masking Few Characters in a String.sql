--Masking PII (personal indentifable information)data
--Example telephone number, Accno, ssn.
--Below example is we have to show last 4 charecters and mask the rest charecters.

WITH DATA AS 
	(
	SELECT '1111222233334444' D FROM DUAL
	)
SELECT 
LPAD('*',LENGTH(D)-4,'*') || SUBSTR(D,-4)  
FROM 
	DATA;

--Below example is if we have 4 charecters or less
WITH DATA AS 
	(
	SELECT '111111' D FROM DUAL
	)
SELECT 
	LPAD('*',LENGTH(D)-4,'*')|| SUBSTR(D, 
	CASE WHEN LENGTH(D)<= 4 THEN 1 ELSE -4 END)  
FROM 
	DATA;
	
------------------------------------------
--will mask all if it is less than 4
----------------------------------------

WITH D AS 
    (
    SELECT 'JFFK' STR FROM DUAL
    )
SELECT
LPAD(
        CASE WHEN LENGTH (D.STR) > 4 THEN
        SUBSTR(D.STR,-4) 
        ELSE '*'
        END,
        LENGTH (D.STR),
        '*'
        )
FROM D;        


