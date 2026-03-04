CREATE OR REPLACE PROCEDURE fill_osoby(rowCnt INTEGER) AUTHID CURRENT_USER AS
    
    currID INTEGER;
    rowRecord OSOBA%ROWTYPE;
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
    SELECT COUNT(*) INTO V_POM FROM OSOBA;
        IF V_POM = 0 THEN
            currID := 1;
        ELSE
         SELECT MAX(id) INTO currID FROM OSOBA;
         currID := currID + 1;
        END IF;

    DBMS_OUTPUT.PUT_LINE('Vkladani do tabulky "OSOBA" zacina od id #' || currID);
    
    rowInserted := 0;

    FOR ind IN 1..rowCnt LOOP
        rowRecord.id := currID;
        currID := currID + 1;
        rowRecord.jmeno :=  names(FLOOR(DBMS_RANDOM.value(1,20)));
        rowRecord.prijmeni := surNames(FLOOR(DBMS_RANDOM.value(1,20)));
        INSERT INTO OSOBA VALUES rowRecord;
        rowInserted := rowInserted + sql%Rowcount;
        COMMIT;
    END LOOP;

    DBMS_OUTPUT.PUT_LINE('Do tabulky "OSOBA" vlozeno ' || rowInserted || ' radek');

END fill_osoby;
/