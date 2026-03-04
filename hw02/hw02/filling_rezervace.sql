CREATE OR REPLACE PROCEDURE fill_rezervace(rowCnt INTEGER) AUTHID CURRENT_USER AS
    currID INTEGER;
    
    osobaID INTEGER;
    promitanimID INTEGER;
    jeZaplacena INTEGER;
    pocetOsob INTEGER;
    currInserted INTEGER;
    
    TYPE T_NUMBERS IS TABLE OF INTEGER;
    osoby T_NUMBERS;
    promitanim T_NUMBERS;

    relCountRemain INTEGER;
    rowInserted INTEGER;
    coll INTEGER;
    V_POM INTEGER;

BEGIN


    rowInserted := 0;
    currInserted := 0;
    SELECT id BULK COLLECT INTO osoby FROM OSOBA;
    SELECT id BULK COLLECT INTO promitanim FROM PROMITANI;


    SELECT COUNT(*) INTO V_POM FROM REZERVACE;
        IF V_POM = 0 THEN
            currID := 1;
        ELSE
         SELECT MAX(ID_REZERVACE) INTO currID FROM REZERVACE;
         currID := currID + 1;
        END IF;

    LOOP
        
        osobaID := osoby(FLOOR(DBMS_RANDOM.value(1, osoby.COUNT)));
        promitanimID := promitanim(FLOOR(DBMS_RANDOM.value(1, promitanim.COUNT)));
        jeZaplacena := ROUND(DBMS_RANDOM.value(0, 1));
        pocetOsob := FLOOR(DBMS_RANDOM.value(1, 10));
       
        SELECT COUNT(*) INTO coll FROM REZERVACE
        WHERE ID_OSOBY = osobaID AND ID_PROMITANI = promitanimID;

        IF (coll = 0) THEN
            INSERT INTO REZERVACE VALUES (currID,osobaID, promitanimID, pocetOsob,jeZaplacena);
            currID := currID+1;
            rowInserted := rowInserted + sql%Rowcount;
            COMMIT;
            currInserted:=currInserted+1;
        END IF;
        EXIT WHEN currInserted = rowCnt ;

    END LOOP;


    DBMS_OUTPUT.PUT_LINE('Do tabulky "REZERVACE" vlozeno ' || rowInserted || ' radek');

END fill_rezervace;
/
