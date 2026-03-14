CREATE OR REPLACE PROCEDURE fill_screenings(rowCnt INTEGER) AUTHID CURRENT_USER AS
    currID INTEGER;
    rowRecord SCREENINGS%ROWTYPE;
    rowInserted INTEGER;
    v_count INTEGER;
    
    TYPE T_NUMBERS IS TABLE OF INTEGER;
    m_hallIDs T_NUMBERS;

    
BEGIN

    SELECT ID BULK COLLECT INTO m_hallIDs FROM HALLS;

    SELECT COUNT(*) INTO v_count FROM SCREENINGS;
        IF v_count = 0 THEN
            currID := 1;
        ELSE
         SELECT MAX(ID) INTO currID FROM SCREENINGS;
         currID := currID + 1;
        END IF;

    DBMS_OUTPUT.PUT_LINE('Inserting into table "SCREENINGS" starting from id #' || currID);


   
    rowInserted := 0;
    FOR ind IN 1..rowCnt LOOP
        rowRecord.id := currID;
        currID := currID + 1;
        rowRecord.screening_date := TRUNC (SYSDATE, 'MM');
        rowRecord.screening_date :=  rowRecord.screening_date + FLOOR(DBMS_RANDOM.value(1,1000));
        rowRecord.HALL_ID :=  ROUND(DBMS_RANDOM.value(1,m_hallIDs.COUNT));
        INSERT INTO SCREENINGS VALUES rowRecord;
        rowInserted := rowInserted + sql%Rowcount;
        COMMIT;

    END LOOP;

    DBMS_OUTPUT.PUT_LINE('Inserted ' || rowInserted || ' rows into "SCREENINGS"');

END fill_screenings;
/