CREATE OR REPLACE PROCEDURE fill_people(rowCnt INTEGER) AUTHID CURRENT_USER AS
    
    currID INTEGER;
    rowRecord PEOPLE%ROWTYPE;
    rowInserted INTEGER;
    v_count INTEGER;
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
    SELECT COUNT(*) INTO v_count FROM PEOPLE;
        IF v_count = 0 THEN
            currID := 1;
        ELSE
         SELECT MAX(ID) INTO currID FROM PEOPLE;
         currID := currID + 1;
        END IF;

    DBMS_OUTPUT.PUT_LINE('Inserting into table "PEOPLE" starting from id #' || currID);
    
    rowInserted := 0;

    FOR ind IN 1..rowCnt LOOP
        rowRecord.ID := currID;
        currID := currID + 1;
        rowRecord.FIRST_NAME :=  names(FLOOR(DBMS_RANDOM.value(1,20)));
        rowRecord.LAST_NAME := surNames(FLOOR(DBMS_RANDOM.value(1,20)));
        INSERT INTO PEOPLE VALUES rowRecord;
        rowInserted := rowInserted + sql%Rowcount;
        COMMIT;
    END LOOP;

    DBMS_OUTPUT.PUT_LINE('Inserted ' || rowInserted || ' rows into "PEOPLE"');

END fill_people;
/