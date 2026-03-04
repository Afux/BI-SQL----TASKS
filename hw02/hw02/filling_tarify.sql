CREATE OR REPLACE PROCEDURE fill_tarify AUTHID CURRENT_USER AS
    currID INTEGER;
    V_POM INTEGER;

BEGIN
    SELECT COUNT(*) INTO V_POM FROM TARIFY;
        IF V_POM = 0 THEN
            currID := 1;
        ELSE
         SELECT MAX(ID) INTO currID FROM TARIFY;
         currID := currID + 1;
        END IF;

    INSERT INTO TARIFY VALUES (currID,'STUDENT',30);
    currID := currID + 1;
    INSERT INTO TARIFY VALUES (currID,'DITE',50);
    currID := currID + 1;
    INSERT INTO TARIFY VALUES (currID,'DOSPELY',0);
    currID := currID + 1;
    INSERT INTO TARIFY VALUES (currID,'ZTP/P',30);
    currID := currID + 1;
    INSERT INTO TARIFY VALUES (currID,'SENIOR',60);

END fill_tarify;
/