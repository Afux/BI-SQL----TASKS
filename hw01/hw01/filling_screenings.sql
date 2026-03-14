CREATE OR REPLACE PROCEDURE fill_screenings(rowCnt INTEGER) AUTHID CURRENT_USER AS
    currID INTEGER;
    rowRecord SCREENING%ROWTYPE;
    rowInserted INTEGER;
    V_POM INTEGER;

BEGIN

    SELECT COUNT(*) INTO V_POM FROM SCREENING;
        IF V_POM = 0 THEN
            currID := 1;
        ELSE
         SELECT MAX(id) INTO currID FROM SCREENING;
         currID := currID + 1;
        END IF;

    DBMS_OUTPUT.PUT_LINE('Inserting into table "SCREENING" starting at id #' || currID);

    rowInserted := 0;
    FOR ind IN 1..rowCnt LOOP
        rowRecord.id := currID;
        currID := currID + 1;
        rowRecord.screening_date := TRUNC (SYSDATE, 'MM');
        rowRecord.screening_date :=  rowRecord.screening_date + FLOOR(DBMS_RANDOM.value(1,1000));
        INSERT INTO SCREENING VALUES rowRecord;
        rowInserted := rowInserted + sql%Rowcount;
        COMMIT;

    END LOOP;

    DBMS_OUTPUT.PUT_LINE('Inserted ' || rowInserted || ' rows into "SCREENING"');

END fill_screenings;
/