CREATE OR REPLACE PROCEDURE fill_persons(rowCnt INTEGER) AUTHID CURRENT_USER AS
    
    currID INTEGER;
    rowRecord PERSON%ROWTYPE;
    rowInserted INTEGER;
    V_POM INTEGER;
    TYPE T_NAME IS VARRAY(20) OF VARCHAR2(64);
    surNames T_NAME := T_NAME(
        'Groombridge',
        'Mizzen',
        'Girogetti',
        'Massie',
        'Burniston',
        'Baughn',
        'Southers',
        'Mogie',
        'Callaghan',
        'York',
        'Feeley',
        'Gainseford',
        'Etuck',
        'Lepick',
        'Guilayn',
        'Ezzle',
        'De Carolis',
        'Orta',
        'Peery',
        'Ragbourn'
    );
    names T_NAME := T_NAME(
        'Leandra',
        'Wyatt',
        'Ancell',
        'Cozmo',
        'Justinian',
        'Dinnie',
        'Elianore',
        'Rivkah',
        'Goldi',
        'Wynn',
        'Morris',
        'Ezequiel',
        'Alvie',
        'Trenna',
        'Marleen',
        'Wakefield',
        'Isabella',
        'Manfred',
        'Travis',
        'Darci'
    );

BEGIN
    SELECT COUNT(*) INTO V_POM FROM PERSON;
        IF V_POM = 0 THEN
            currID := 1;
        ELSE
         SELECT MAX(id) INTO currID FROM PERSON;
         currID := currID + 1;
        END IF;

    DBMS_OUTPUT.PUT_LINE('Inserting into table "PERSON" starting at id #' || currID);
    
    rowInserted := 0;

    FOR ind IN 1..rowCnt LOOP
        rowRecord.id := currID;
        currID := currID + 1;
        rowRecord.first_name :=  names(FLOOR(DBMS_RANDOM.value(1,20)));
        rowRecord.last_name := surNames(FLOOR(DBMS_RANDOM.value(1,20)));
        INSERT INTO PERSON VALUES rowRecord;
        rowInserted := rowInserted + sql%Rowcount;
        COMMIT;
    END LOOP;

    DBMS_OUTPUT.PUT_LINE('Inserted ' || rowInserted || ' rows into "PERSON"');

END fill_persons;
/