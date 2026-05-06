/*
DROP TABLE LP_INCIDENT_TYPE;

CREATE TABLE LP_INCIDENT_TYPE
		(
		incident_type_id    NUMBER(10),
		incident_type		VARCHAR2(50),
		CONSTRAINT pk_lp_incident_type 
			PRIMARY KEY(incident_type_id)
		);	
		
CREATE UNIQUE INDEX ui_lp_incident_type_01 
	ON lp_incident_type(incident_type);	

INSERT INTO	LP_INCIDENT_TYPE (incident_type_id, incident_type ) VALUES (1, 'App Server');
INSERT INTO	LP_INCIDENT_TYPE (incident_type_id, incident_type ) VALUES(2, 'Infrastructure');
INSERT INTO	LP_INCIDENT_TYPE (incident_type_id, incident_type ) VALUES (3, 'Code');
INSERT INTO	LP_INCIDENT_TYPE (incident_type_id, incident_type ) VALUES(4, 'Agency');
INSERT INTO	LP_INCIDENT_TYPE (incident_type_id, incident_type ) VALUES(5, 'All');
COMMIT;

SELECT * FROM LP_INCIDENT_TYPE ORDER BY incident_type;
*/

SELECT 
    incident_type_id, 
    incident_type 
FROM 
    LP_INCIDENT_TYPE 
ORDER BY 
	CASE WHEN incident_type='All' THEN 1
	ELSE 2
	END,
	incident_type;

