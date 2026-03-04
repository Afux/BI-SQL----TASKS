CREATE OR REPLACE PROCEDURE fill_promitani(rowCnt INTEGER) AUTHID CURRENT_USER AS
    currID INTEGER;
    rowRecord PROMITANI%ROWTYPE;
    rowInserted INTEGER;
    V_POM INTEGER;
    
    TYPE T_NUMBERS IS TABLE OF INTEGER;
    m_salyIDs T_NUMBERS;

    
BEGIN

    SELECT ID BULK COLLECT INTO m_salyIDs FROM SAL;

    SELECT COUNT(*) INTO V_POM FROM PROMITANI;
        IF V_POM = 0 THEN
            currID := 1;
        ELSE
         SELECT MAX(id) INTO currID FROM PROMITANI;
         currID := currID + 1;
        END IF;

    DBMS_OUTPUT.PUT_LINE('Vkladani do tabulky "PROMITANI" zacina od id #' || currID);


   
    rowInserted := 0;
    FOR ind IN 1..rowCnt LOOP
        rowRecord.id := currID;
        currID := currID + 1;
        rowRecord.datum_promitani := TRUNC (SYSDATE, 'MM');
        rowRecord.datum_promitani :=  rowRecord.datum_promitani + FLOOR(DBMS_RANDOM.value(1,1000));
        rowRecord.ID_SALU :=  ROUND(DBMS_RANDOM.value(1,m_salyIDs.COUNT));
        INSERT INTO PROMITANI VALUES rowRecord;
        rowInserted := rowInserted + sql%Rowcount;
        COMMIT;

    END LOOP;

    DBMS_OUTPUT.PUT_LINE('Do tabulky "PROMITANI" vlozeno ' || rowInserted || ' radek');

END fill_promitani;
/