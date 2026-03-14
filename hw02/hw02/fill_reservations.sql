CREATE OR REPLACE PROCEDURE fill_reservations(rowCnt INTEGER) AUTHID CURRENT_USER AS
    currID INTEGER;
    
    personID INTEGER;
    screeningID INTEGER;
    isPaid INTEGER;
    personCount INTEGER;
    currInserted INTEGER;
    
    TYPE T_NUMBERS IS TABLE OF INTEGER;
    peopleIds T_NUMBERS;
    screeningIds T_NUMBERS;

    relCountRemain INTEGER;
    rowInserted INTEGER;
    coll INTEGER;
    v_count INTEGER;

BEGIN


    rowInserted := 0;
    currInserted := 0;
    SELECT ID BULK COLLECT INTO peopleIds FROM PEOPLE;
    SELECT ID BULK COLLECT INTO screeningIds FROM SCREENINGS;


    SELECT COUNT(*) INTO v_count FROM RESERVATIONS;
        IF v_count = 0 THEN
            currID := 1;
        ELSE
         SELECT MAX(RESERVATION_ID) INTO currID FROM RESERVATIONS;
         currID := currID + 1;
        END IF;

    LOOP
        
        personID := peopleIds(FLOOR(DBMS_RANDOM.value(1, peopleIds.COUNT)));
        screeningID := screeningIds(FLOOR(DBMS_RANDOM.value(1, screeningIds.COUNT)));
        isPaid := ROUND(DBMS_RANDOM.value(0, 1));
        personCount := FLOOR(DBMS_RANDOM.value(1, 10));
       
        SELECT COUNT(*) INTO coll FROM RESERVATIONS
        WHERE PERSON_ID = personID AND SCREENING_ID = screeningID;

        IF (coll = 0) THEN
            INSERT INTO RESERVATIONS VALUES (currID, personID, screeningID, personCount, isPaid);
            currID := currID+1;
            rowInserted := rowInserted + sql%Rowcount;
            COMMIT;
            currInserted:=currInserted+1;
        END IF;
        EXIT WHEN currInserted = rowCnt ;

    END LOOP;


    DBMS_OUTPUT.PUT_LINE('Inserted ' || rowInserted || ' rows into "RESERVATIONS"');

END fill_reservations;
/
