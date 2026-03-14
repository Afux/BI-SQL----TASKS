CREATE OR REPLACE PROCEDURE fill_tariffs AUTHID CURRENT_USER AS
    currID INTEGER;
    v_count INTEGER;

BEGIN
    SELECT COUNT(*) INTO v_count FROM TARIFFS;
        IF v_count = 0 THEN
            currID := 1;
        ELSE
         SELECT MAX(ID) INTO currID FROM TARIFFS;
         currID := currID + 1;
        END IF;

    INSERT INTO TARIFFS VALUES (currID,'STUDENT',30);
    currID := currID + 1;
    INSERT INTO TARIFFS VALUES (currID,'CHILD',50);
    currID := currID + 1;
    INSERT INTO TARIFFS VALUES (currID,'ADULT',0);
    currID := currID + 1;
    INSERT INTO TARIFFS VALUES (currID,'DISABLED',30);
    currID := currID + 1;
    INSERT INTO TARIFFS VALUES (currID,'SENIOR',60);

END fill_tariffs;
/