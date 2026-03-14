CREATE OR REPLACE PROCEDURE fill_reservations(rowCnt INTEGER) AUTHID CURRENT_USER AS
    currID INTEGER;
    
    personID INTEGER;
    screeningID INTEGER;
    isPaid INTEGER;
    numPeople INTEGER;
    currInserted INTEGER;
    
    TYPE T_NUMBERS IS TABLE OF INTEGER;
    persons T_NUMBERS;
    screenings T_NUMBERS;

    relCountRemain INTEGER;
    rowInserted INTEGER;
    coll INTEGER;
    V_POM INTEGER;

BEGIN


    rowInserted := 0;
    currInserted := 0;
    SELECT id BULK COLLECT INTO persons FROM PERSON;
    SELECT id BULK COLLECT INTO screenings FROM SCREENING;


    SELECT COUNT(*) INTO V_POM FROM RESERVATION;
        IF V_POM = 0 THEN
            currID := 1;
        ELSE
         SELECT MAX(reservation_id) INTO currID FROM RESERVATION;
         currID := currID + 1;
        END IF;

    LOOP
        
        personID := persons(FLOOR(DBMS_RANDOM.value(1, persons.COUNT)));
        screeningID := screenings(FLOOR(DBMS_RANDOM.value(1, screenings.COUNT)));
        isPaid := ROUND(DBMS_RANDOM.value(0, 1));
        numPeople := FLOOR(DBMS_RANDOM.value(1, 10));
       
        SELECT COUNT(*) INTO coll FROM RESERVATION
        WHERE person_id = personID AND screening_id = screeningID;

        IF (coll = 0) THEN
            INSERT INTO RESERVATION VALUES (currID, personID, screeningID, numPeople, isPaid);
            currID := currID+1;
            rowInserted := rowInserted + sql%Rowcount;
            COMMIT;
            currInserted:=currInserted+1;
        END IF;
        EXIT WHEN currInserted = rowCnt ;

    END LOOP;


    DBMS_OUTPUT.PUT_LINE('Inserted ' || rowInserted || ' rows into "RESERVATION"');

END fill_reservations;
/
