/*
IO_2: NESMÍ EXISTOVAT DVĚ PROMÍTANÍ VE STEJNÝ DATUM, VE STEJNÉM SÁLE (Předpokládejme, že se v sále promítá celý den)
*/

CREATE OR REPLACE PACKAGE IO2 AUTHID CURRENT_USER AS

   m_datumPromitani   DATE;
   m_salID            INTEGER;
   m_cnt              INTEGER;
   m_promitaniID      INTEGER;

   PROCEDURE Insert_rec(DATUM_PROMITANI DATE, ID_SALU INTEGER);
   PROCEDURE Update_rec(ID INTEGER,DATUM_PROMITANI DATE, ID_SALU INTEGER);
   PROCEDURE Delete_rec(ID INTEGER);
   PROCEDURE fill_promitani_with_valid_data(AMOUNT INTEGER);
   FUNCTION isValid(datumPromitani DATE) RETURN BOOLEAN;

END IO2;
/

CREATE OR REPLACE PACKAGE BODY IO2 AS

   
   PROCEDURE Insert_rec(DATUM_PROMITANI DATE, ID_SALU INTEGER) IS
   BEGIN
      SELECT COUNT(*) INTO m_promitaniID FROM PROMITANI;
      m_promitaniID := m_promitaniID+1;
      
      m_salID := ID_SALU;
      IF isValid(DATUM_PROMITANI) = TRUE THEN
      INSERT INTO PROMITANI VALUES(m_promitaniID, DATUM_PROMITANI, ID_SALU);
      ELSE
      DBMS_OUTPUT.PUT_LINE('ERROR-IO2:NESMÍ EXISTOVAT DVĚ PROMÍTANÍ VE STEJNÝ DATUM, VE STEJNÉM SÁLE');
      END IF;
   END Insert_rec;
 
   PROCEDURE fill_promitani_with_valid_data(AMOUNT INTEGER) IS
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
    FOR ind IN 1..AMOUNT LOOP
        rowRecord.id := currID;
        currID := currID + 1;
        rowRecord.datum_promitani := TRUNC (SYSDATE, 'MM');
        rowRecord.datum_promitani :=  rowRecord.datum_promitani + FLOOR(DBMS_RANDOM.value(1,1000));
        WHILE isValid(rowRecord.datum_promitani) = FALSE
         LOOP
            rowRecord.datum_promitani := TRUNC (SYSDATE, 'MM');
            rowRecord.datum_promitani :=  rowRecord.datum_promitani + FLOOR(DBMS_RANDOM.value(1,1000));
        END LOOP;
       
        rowRecord.ID_SALU :=  ROUND(DBMS_RANDOM.value(1,m_salyIDs.COUNT));
        
        INSERT INTO PROMITANI VALUES rowRecord;
        rowInserted := rowInserted + sql%Rowcount;
        COMMIT;

    END LOOP;

    DBMS_OUTPUT.PUT_LINE('Do tabulky "PROMITANI" vlozeno ' || rowInserted || ' radek');
   END fill_promitani_with_valid_data;

   PROCEDURE Delete_rec(ID INTEGER) IS
   BEGIN
      DELETE FROM PROMITANI WHERE ID = ID;
   END Delete_rec;

   PROCEDURE Update_rec(ID INTEGER,DATUM_PROMITANI DATE, ID_SALU INTEGER) IS
   BEGIN
      m_salID := ID_SALU;
      IF isValid(DATUM_PROMITANI) = TRUE THEN
      UPDATE PROMITANI SET DATUM_PROMITANI= DATUM_PROMITANI, ID_SALU=ID_SALU WHERE ID= ID;
      ELSE
      DBMS_OUTPUT.PUT_LINE('ERROR-IO2:NESMÍ EXISTOVAT DVĚ PROMÍTANÍ VE STEJNÝ DATUM, VE STEJNÉM SÁLE');
      END IF;
   END Update_rec;

   FUNCTION isValid(datumPromitani DATE) RETURN BOOLEAN IS
   BEGIN
    
      SELECT COUNT(*) INTO m_cnt FROM PROMITANI WHERE DATUM_PROMITANI = datumPromitani AND ID_SALU = m_salID;
      IF m_cnt >= 1 THEN
        RETURN FALSE;
      ELSE
        RETURN TRUE;
      END IF;
   END isValid;

END IO2;
/
